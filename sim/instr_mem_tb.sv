`timescale 1ns/1ps

module instr_mem_tb;
    logic [7:0]  addr;
    logic [15:0] instr;

    int errors = 0;

    instr_mem dut (.addr(addr), .instr(instr));

    initial begin
        addr = 8'd0;
        #1;

        if (instr !== 16'b0101_001_000_000101) begin
            $display("FAIL: slot 0, instr = %b", instr);
            errors++;
        end

        addr = 8'd1;
        #1;

        if (instr !== 16'b0101_010_000_000111) begin
            $display("FAIL: slot 1, instr = %b", instr);
            errors++;
        end

        addr = 8'd2;
        #1;

        if (instr !== 16'b0000_011_001_010_000) begin
            $display("FAIL: slot 2, instr = %b", instr);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end

endmodule