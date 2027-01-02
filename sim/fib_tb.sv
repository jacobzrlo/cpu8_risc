`timescale 1ns/1ps

module fib_tb;
    logic       clk = 0;
    logic       reset, enable;
    logic [7:0] display;

    int errors = 0;
    
    cpu #(.PROGRAM("programs/fib.mem")) dut (.clk(clk), .reset(reset), .enable(enable), .display(display));

    always #5 clk = ~clk;

    initial begin
        reset = 1; enable = 1;
        @(posedge clk); #1;

        reset = 0;

        repeat (85) @(posedge clk);
        #1;

        if (dut.pc !== 8'd10 || display !== 8'd233) begin
            $display("FAIL: after last instruction, pc = %0d, display = %0d", dut.pc, display);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule