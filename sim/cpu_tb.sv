`timescale 1ns/1ps

module cpu_tb;
    logic        clk = 0;
    logic        reset, enable;

    int errors = 0;
    
    cpu dut (.clk(clk), .reset(reset), .enable(enable));
    
    always #5 clk = ~clk;

    initial begin
        @(posedge clk); #1;

        reset = 1; enable = 1;
        @(posedge clk); #1;
        reset = 0;

        if (dut.pc !== 8'd0 || dut.instr !== 16'b0101_001_000_000101) begin
            $display("FAIL: slot 0: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        @(posedge clk); #1;
        if (dut.pc !== 8'd1 || dut.instr !== 16'b0101_010_000_000111) begin
            $display("FAIL: slot 1: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        @(posedge clk); #1;
        if (dut.pc !== 8'd2 || dut.instr !== 16'b0000_011_001_010_000) begin
            $display("FAIL: slot 2: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule