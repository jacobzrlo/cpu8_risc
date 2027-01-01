module cpu (
    input logic clk, reset, enable
);

    logic [7:0]  pc, pc_next, read_data1, imm_ext, alu_result, read_data2, alu_b;
    logic [15:0] instr;
    logic [3:0]  opcode;
    logic [2:0]  rd, rs, rt, alu_op; //rd: reg destination (reg that gets the result), rs: reg source (first reg to read), rt: reg target (second reg to read)
    logic [5:0]  imm; //immediate
    logic        reg_write, alu_src;

    pc        u_pc        (.clk(clk), .reset(reset), .enable(enable), .pc(pc), .pc_next(pc_next));
    instr_mem u_instr_mem (.instr(instr), .addr(pc));
    regfile   u_regfile   (.clk(clk), .read_addr1(rs), .read_data1(read_data1), .reg_write(reg_write), .write_addr(rd), .write_data(alu_result), .read_addr2(rt), .read_data2(read_data2));
    control   u_control   (.opcode(opcode), .alu_op(alu_op), .reg_write(reg_write), .alu_src(alu_src));
    alu       u_alu       (.a(read_data1), .b(alu_b), .alu_op(alu_op), .result(alu_result));

    assign pc_next = pc + 8'd1;
    assign opcode  = instr[15:12];
    assign rd      = instr[11:9];
    assign rs      = instr[8:6];
    assign rt      = instr[5:3];
    assign imm     = instr[5:0];
    assign imm_ext = {{2{imm[5]}}, imm};
    assign alu_b   = alu_src ? imm_ext : read_data2;
endmodule