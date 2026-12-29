module data_mem (
    input  logic       clk, mem_write,
    input  logic [7:0] addr, write_data,
    output logic [7:0] read_data
);

    logic [7:0] data_mem_array [0:255];

    always_ff @(posedge clk) begin
        if (mem_write)
            data_mem_array[addr] <= write_data;
    end

    assign read_data = data_mem_array[addr];
endmodule