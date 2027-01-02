`timescale 1ns/1ps

module fib_tb;
    logic clk = 0;
    logic reset, enable;

    int errors = 0;
    
    cpu #(.PROGRAM("programs/fib.mem")) dut (.clk(clk), .reset(reset), .enable(enable));

    always #5 clk = ~clk;

    initial begin
        reset = 1; enable = 1;
        @(posedge clk); #1;

        reset = 0;

        repeat (75) @(posedge clk);
        #1;

        if (dut.pc !== 8'd9 || dut.u_regfile.reg_file[2] !== 8'd233) begin
            $display("FAIL: after last instruction, pc = %0d, R2 = %0d", dut.pc, dut.u_regfile.reg_file[2]);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule