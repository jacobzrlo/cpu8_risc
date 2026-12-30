`timescale 1ns/1ps

module control_tb;
    logic [3:0] opcode;
    logic       reg_write, mem_write, branch, jump, alu_src, mem_to_reg, reg2_src;
    logic [2:0] alu_op;
    logic [9:0] actual;

    int errors = 0;

    control dut (.opcode(opcode), .reg_write(reg_write), .mem_write(mem_write),
                 .branch(branch), .jump(jump), .alu_src(alu_src), 
                 .mem_to_reg(mem_to_reg), .reg2_src(reg2_src), .alu_op(alu_op));

    assign actual = {reg_write, mem_write, branch, jump, alu_src, mem_to_reg, reg2_src, alu_op};

    task check (input string name, input logic [3:0] op, input logic [9:0] expected);
        opcode = op;
        #1;
        if (actual !== expected) begin
            $display("FAIL: %s, expected %b, got %b", name, expected, actual);
            errors++;
        end
    endtask

    initial begin
        check("ADD",  4'b0000, 10'b1_0_0_0_0_0_0_000);
        check("SUB",  4'b0001, 10'b1_0_0_0_0_0_0_001);
        check("AND",  4'b0010, 10'b1_0_0_0_0_0_0_010);
        check("OR",   4'b0011, 10'b1_0_0_0_0_0_0_011);
        check("XOR",  4'b0100, 10'b1_0_0_0_0_0_0_100);
        check("ADDI", 4'b0101, 10'b1_0_0_0_1_0_0_000);
        check("LW",   4'b0110, 10'b1_0_0_0_1_1_0_000);
        check("SW",   4'b0111, 10'b0_1_0_0_1_0_1_000);
        check("BEQ",  4'b1000, 10'b0_0_1_0_0_0_1_001);
        check("JMP",  4'b1001, 10'b0_0_0_1_0_0_0_000);
        check("Unknown opcode", 4'b1111, 10'b0_0_0_0_0_0_0_000);

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule
