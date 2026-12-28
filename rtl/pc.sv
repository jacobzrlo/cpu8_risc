module pc (
    input  logic       clk,
    input  logic       reset,
    input  logic       enable,
    input  logic [7:0] pc_next,    
    output logic [7:0] pc
);

    always_ff @(posedge clk) begin
        if (reset)
            pc <= 8'd0;
        else if (enable) begin
            pc <= pc_next;
        end 
    end

endmodule