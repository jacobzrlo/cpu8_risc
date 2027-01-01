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

        //slot 0
        if (dut.pc !== 8'd0 || dut.instr !== 16'b0101_001_000_000101) begin
            $display("FAIL: slot 0: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        if (dut.opcode !== 4'b0101 || dut.rd !== 3'b001 || dut.rs !== 3'b000 || dut.imm !== 6'b000101) begin
            $display("FAIL: slot 0 fields: opcode = %b, rd = %b, rs = %b, imm = %b", dut.opcode, dut.rd, dut.rs, dut.imm);
            errors++;
        end

        if (dut.alu_result !== 8'd5) begin
            $display("FAIL: slot 0 result: result = %0d", dut.alu_result);
            errors++;
        end

        //slot 1
        @(posedge clk); #1;
        if (dut.pc !== 8'd1 || dut.instr !== 16'b0101_010_000_000111) begin
            $display("FAIL: slot 1: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        if (dut.alu_result !== 8'd7) begin
            $display("FAIL: slot 1 result: result = %0d", dut.alu_result);
            errors++;
        end

        if (dut.u_regfile.reg_file[1] !== 8'd5) begin
            $display("FAIL: slot 1 regfile result: regfile result: %0d", dut.u_regfile.reg_file[1]);
            errors++;
        end

        //slot 2 
        @(posedge clk); #1;
        if (dut.pc !== 8'd2 || dut.instr !== 16'b0000_011_001_010_000) begin
            $display("FAIL: slot 2: pc = %0d, instr = %b", dut.pc, dut.instr);
            errors++;
        end

        if (dut.opcode !== 4'b0000 || dut.rd !== 3'b011 || dut.rs !== 3'b001 || dut.rt !== 3'b010) begin
            $display("FAIL: slot 2 fields: opcode = %b, rd = %b, rs = %b, rt = %b", dut.opcode, dut.rd, dut.rs, dut.rt);
            errors++;
        end

        if (dut.u_regfile.reg_file[2] !== 8'd7) begin
            $display("FAIL: slot 2 regfile result: regfile result: %0d", dut.u_regfile.reg_file[2]);
            errors++;
        end

        //slot 3
        @(posedge clk); #1;
        if (dut.u_regfile.reg_file[3] !== 8'd12) begin
            $display("FAIL: slot 3 regfile result: regfile result: %0d", dut.u_regfile.reg_file[3]);
            errors++;
        end

        //slot 4
        @(posedge clk); #1;
        if (dut.u_data_mem.data_mem_array[4] !== 8'd12) begin
            $display("FAIL: slot 4 data_mem result: data_mem result: %0d", dut.u_data_mem.data_mem_array[4]);
            errors++;
        end

        @(posedge clk); #1;
        if (dut.u_regfile.reg_file[4] !== 8'd12) begin
            $display("FAIL: slot 4 regfile result: regfile result: %0d", dut.u_regfile.reg_file[4]);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule