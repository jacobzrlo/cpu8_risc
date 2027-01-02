module cpu #(parameter PROGRAM = "programs/add.mem") (
    input  logic       clk, reset, enable,
    output logic [7:0] display
);

    logic [7:0]  pc, pc_next, read_data1, imm_ext, alu_result, read_data2, alu_b, mem_read_data, reg_write_data, jump_addr;
    logic [15:0] instr;
    logic [3:0]  opcode;
    logic [2:0]  rd, rs, rt, alu_op, read_addr2; //rd: reg destination (reg that gets the result), rs: reg source (first reg to read), rt: reg target (second reg to read)
    logic [5:0]  imm; //immediate
    logic        reg_write, alu_src, reg2_src, mem_write, mem_to_reg, zero, branch, jump;

    pc        u_pc        (.clk(clk), .reset(reset), .enable(enable), .pc(pc), .pc_next(pc_next));
    instr_mem #(.PROGRAM(PROGRAM))
              u_instr_mem (.instr(instr), .addr(pc));
    regfile   u_regfile   (.clk(clk), .read_addr1(rs), .read_data1(read_data1), .reg_write(reg_write && enable), .write_addr(rd), .write_data(reg_write_data), .read_addr2(read_addr2), .read_data2(read_data2));
    control   u_control   (.opcode(opcode), .alu_op(alu_op), .reg_write(reg_write), .alu_src(alu_src), .reg2_src(reg2_src), .mem_write(mem_write), .mem_to_reg(mem_to_reg), .branch(branch), .jump(jump));
    alu       u_alu       (.a(read_data1), .b(alu_b), .alu_op(alu_op), .result(alu_result), .zero(zero));
    data_mem  u_data_mem  (.clk(clk), .mem_write(mem_write && enable), .addr(alu_result), .write_data(read_data2), .read_data(mem_read_data));

    assign pc_next        = jump ? jump_addr : ((zero && branch) ? pc + 8'd1 + imm_ext : pc + 8'd1);
    assign opcode         = instr[15:12];
    assign rd             = instr[11:9];
    assign rs             = instr[8:6];
    assign rt             = instr[5:3];
    assign imm            = instr[5:0];
    assign imm_ext        = {{2{imm[5]}}, imm};
    assign alu_b          = alu_src ? imm_ext : read_data2;
    assign read_addr2     = reg2_src ? rd : rt;
    assign reg_write_data = mem_to_reg ? mem_read_data : alu_result;
    assign jump_addr      = instr[7:0];

    always_ff @(posedge clk) begin
        if (reset)
            display <= 8'd0;
        else if (mem_write && enable && alu_result == 8'd255)
            display <= read_data2;
    end
endmodule