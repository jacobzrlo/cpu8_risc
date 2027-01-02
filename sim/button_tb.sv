`timescale 1ns/1ps

module button_tb;
    logic clk = 0;
    logic reset, button_in, press;

    int errors = 0;
    int presses_seen = 0;

    button #(.COUNT(5)) dut (.clk(clk), .reset(reset), .button_in(button_in), .press(press));

    always #5 clk = ~clk;

    always @(posedge clk) begin
        if  (press)
            presses_seen++;
    end

    initial begin
        reset = 1; button_in = 0;
        @(posedge clk); #1;
        reset = 0;

        button_in = 1;
        repeat (2) @(posedge clk); #1;

        button_in = 0;
        repeat (2) @(posedge clk); #1;

        button_in = 1;
        repeat (20) @(posedge clk); #1;

        button_in = 0;
        repeat (20) @(posedge clk); #1;

        if (presses_seen !== 1) begin
            $display("FAIL: presses_seen does not equal 1, presses_seen = %0d", presses_seen);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule