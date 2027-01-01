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

        //instruction 0: 0101_001_000_000101
        if (dut.pc !== 8'd0 || dut.instr !== 16'b0101_001_000_000101) begin
            $display("FAIL: instruction 0: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        if (dut.opcode !== 4'b0101 || dut.rd !== 3'b001 || dut.rs !== 3'b000 || dut.imm !== 6'b000101) begin
            $display("FAIL: instruction 0 fields: opcode = %b, rd = %b, rs = %b, imm = %b", dut.opcode, dut.rd, dut.rs, dut.imm);
            errors++;
        end

        if (dut.alu_result !== 8'd5) begin
            $display("FAIL: instruction 0 result: result = %0d", dut.alu_result);
            errors++;
        end

        //instruction 1 0101_010_000_000111
        @(posedge clk); #1;
        if (dut.pc !== 8'd1 || dut.instr !== 16'b0101_010_000_000111) begin
            $display("FAIL: instruction 1: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        if (dut.alu_result !== 8'd7) begin
            $display("FAIL: instruction 1 result: result = %0d", dut.alu_result);
            errors++;
        end

        if (dut.u_regfile.reg_file[1] !== 8'd5) begin
            $display("FAIL: instruction 1 regfile result: regfile result: %0d", dut.u_regfile.reg_file[1]);
            errors++;
        end

        //instruction 2 0000_011_001_010_000
        @(posedge clk); #1;
        if (dut.pc !== 8'd2 || dut.instr !== 16'b0000_011_001_010_000) begin
            $display("FAIL: instruction 2: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        if (dut.opcode !== 4'b0000 || dut.rd !== 3'b011 || dut.rs !== 3'b001 || dut.rt !== 3'b010) begin
            $display("FAIL: instruction 2 fields: opcode = %b, rd = %b, rs = %b, rt = %b", dut.opcode, dut.rd, dut.rs, dut.rt);
            errors++;
        end

        if (dut.u_regfile.reg_file[2] !== 8'd7) begin
            $display("FAIL: instruction 2 regfile result: regfile result: %0d", dut.u_regfile.reg_file[2]);
            errors++;
        end

        //instruction 3 0111_011_000_000100
        @(posedge clk); #1;
        if (dut.u_regfile.reg_file[3] !== 8'd12) begin
            $display("FAIL: instruction 3 regfile result: regfile result: %0d", dut.u_regfile.reg_file[3]);
            errors++;
        end

        //instruction 4 0110_100_000_000100
        @(posedge clk); #1;
        if (dut.u_data_mem.data_mem_array[4] !== 8'd12) begin
            $display("FAIL: instruction 4 data_mem result: data_mem result: %0d", dut.u_data_mem.data_mem_array[4]);
            errors++;
        end

        @(posedge clk); #1;
        if (dut.u_regfile.reg_file[4] !== 8'd12) begin
            $display("FAIL: instruction 4 regfile result: regfile result: %0d", dut.u_regfile.reg_file[4]);
            errors++;
        end

        //instruction 5 0001_110_001_001_000
        @(posedge clk); #1;
        if (dut.pc !== 8'd6) begin
            $display("FAIL: after instruction 5: pc = %0d", dut.pc);
            errors++;
        end

        //instruction 6 1000_001_010_000101
        @(posedge clk); #1;
        if (dut.pc !== 8'd7) begin
            $display("FAIL: after instruction 6: pc = %0d", dut.pc);
            errors++;
        end

        //instruction 7 1000_011_100_000001
        @(posedge clk); #1;
        if (dut.pc !== 8'd9) begin
            $display("FAIL: after instruction 7: pc = %0d", dut.pc);
            errors++;
        end

        //instruction 9 1001_0000_00001100
        @(posedge clk); #1;
        if (dut.pc !== 8'd12) begin
            $display("FAIL: after instruction 9: pc = %0d", dut.pc);
            errors++;
        end

        //instruction 12 0101_001_001_000001
        enable = 0;
        repeat (3) @(posedge clk); #1;
        if (dut.pc !== 8'd12 || dut.u_regfile.reg_file[1] !== 8'd5) begin
            $display("FAIL: after instruction 12: pc = %0d, R1 = %0d", dut.pc, dut.u_regfile.reg_file[1]);
            errors++;
        end

        //instruction 13 1000_000_000_111111
        enable = 1;
        @(posedge clk); #1;
        if (dut.pc !== 8'd13 || dut.u_regfile.reg_file[1] !== 8'd6) begin
            $display("FAIL: after instruction 13: pc = %0d, R1 = %0d", dut.pc, dut.u_regfile.reg_file[1]);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule