module instr_mem #(parameter PROGRAM = "programs/add.mem") (
    input  logic [7:0]  addr,
    output logic [15:0] instr
);

    logic [15:0] in_mem [0:255];
    initial  $readmemb(PROGRAM, in_mem);

    assign instr = in_mem[addr];
endmodule