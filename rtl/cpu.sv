module cpu (
    input logic clk, reset, enable
);

    logic [7:0]  pc, pc_next;
    logic [15:0] instr;

    pc u_pc(.clk(clk), .reset(reset), .enable(enable), .pc(pc), .pc_next(pc_next));
    instr_mem u_instr_mem(.instr(instr), .addr(pc));

    assign pc_next = pc + 8'd1;
endmodule