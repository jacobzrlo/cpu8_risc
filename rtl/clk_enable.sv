module clk_enable #(parameter COUNT = 10_000_000) (
    input  logic clk, reset,
    output logic tick
);

    logic [23:0] counter;

    always_ff @(posedge clk) begin
        if (reset || counter == (COUNT - 1))
            counter <= 24'd0;
        else
            counter <= counter + 24'd1;
    end

    assign tick = (counter == (COUNT - 1));
endmodule