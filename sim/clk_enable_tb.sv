`timescale 1ns/1ps

module clk_enable_tb;
    logic clk = 0;
    logic reset, tick;

    int errors     = 0;
    int ticks_seen = 0;

    clk_enable #(.COUNT(5)) dut (.clk(clk), .reset(reset), .tick(tick));
    
    always #5 clk = ~clk;

    initial begin
        reset = 1'd1;
        @(posedge clk); #1;

        reset = 1'd0;

        repeat (20) begin
            @(posedge clk); #1;
            if (tick)
                ticks_seen++;
        end

        if (ticks_seen !== 4) begin
            $display("FAIL: ticks_seen does not equal 4, ticks_seen = %0d", ticks_seen);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule