module instr_mem (
    input  logic [7:0]  addr,
    output logic [15:0] instr
);

    logic [15:0] in_mem [0:255];
    initial  $readmemb("programs/add.mem", in_mem);

    assign instr = in_mem[addr];
endmodule