module cpu (
    input logic clk, reset, enable
);

    logic [7:0]  pc, pc_next;
    logic [15:0] instr;
    logic [3:0]  opcode;
    logic [2:0]  rd, rs, rt; //rd: reg destination (reg that gets the result), rs: reg source (first reg to read), rt: reg target (second reg to read)
    logic [5:0]  imm; //immediate

    pc u_pc(.clk(clk), .reset(reset), .enable(enable), .pc(pc), .pc_next(pc_next));
    instr_mem u_instr_mem(.instr(instr), .addr(pc));

    assign pc_next = pc + 8'd1;
    assign opcode  = instr[15:12];
    assign rd      = instr[11:9];
    assign rs      = instr[8:6];
    assign rt      = instr[5:3];
    assign imm     = instr[5:0];
endmodule