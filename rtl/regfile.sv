module regfile (
    input  logic       clk,
    input  logic       reg_write,
    input  logic [2:0] read_addr1,
    input  logic [2:0] read_addr2,
    input  logic [2:0] write_addr,
    input  logic [7:0] write_data,
    output logic [7:0] read_data1,
    output logic [7:0] read_data2
);

    logic [7:0] reg_file [0:7];

    always_ff @(posedge clk) begin
        if (reg_write) begin
            reg_file[write_addr] <= write_data;
        end
    end

    assign read_data1 = (read_addr1 == 3'd0) ? 8'd0 : reg_file[read_addr1];
    assign read_data2 = (read_addr2 == 3'd0) ? 8'd0 : reg_file[read_addr2];
endmodule