module button #(parameter COUNT = 1_000_000) (
    input  logic clk, reset, button_in,
    output logic press
);

    logic        button_old, sync1, sync2, stable;
    logic [19:0] counter;

    always_ff @(posedge clk) begin
        if (reset) begin
            button_old <= 1'd0;
            sync1      <= 1'd0;
            sync2      <= 1'd0;
            stable     <= 1'd0;
            counter    <= 1'd0;
        end else begin
            button_old <= stable; 
            sync1      <= button_in;
            sync2      <= sync1;
            if (sync2 == stable)
                counter <= 1'd0;
            else if (counter == (COUNT - 1)) begin
                stable  <= sync2;
                counter <= 1'd0;
            end else
                counter <= counter + 20'd1;
        end
    end

    assign press = stable && !button_old;
endmodule