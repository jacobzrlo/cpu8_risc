`timescale 1ns/1ps

module pc_tb;
    logic       clk = 0;
    logic       reset, enable;
    logic [7:0] pc, pc_next;

    int errors = 0;

    pc dut(.clk(clk), .reset(reset), .enable(enable), .pc(pc), .pc_next(pc_next));

    always #5 clk = ~clk;

    initial begin
        @(posedge clk); #1;

        //1. reset to 1, enable to 0, pc_next to 20
        reset   = 1'd1;
        enable  = 1'd0;
        pc_next = 8'd20;
        @(posedge clk); #1;

        if (pc !== 8'd0) begin
            $display("FAIL: pc does not reset and equal 0, pc = %0d", pc);
            errors++;
        end

        //2. loads with enable set to 1
        reset   = 1'd0;
        enable  = 1'd1;
        pc_next = 8'd20;
        @(posedge clk); #1;

        if (pc !== 8'd20) begin
            $display("FAIL: pc does not equal 20 data did not load, pc = %0d", pc);
            errors++;
        end

        //3. data holds when paused
        reset   = 1'd0;
        enable  = 1'd0;
        pc_next = 8'd50;
        @(posedge clk); #1;

        if (pc !== 8'd20) begin
            $display("FAIL: pc does not equal 20 data did not hold when paused, pc = %0d", pc);
            errors++;
        end

        //4. reset preceeds enable
        reset  = 1'd1;
        enable = 1'b1;
        @(posedge clk); #1;

        if (pc !== 8'd0) begin
            $display("FAIL: pc does not equal 0 reset did not preceed enable, pc = %0d", pc);
            errors++;
        end

        //check that the pc actually updates after the next clock edge and not before
        reset   = 1'd0;
        enable  = 1'd1;
        pc_next = 8'd30;
        #1;
        
        if(pc !== 8'd0) begin
            $display("FAIL: pc updates before the next clock edge, pc = %0d", pc);
            errors++;
        end

        @(posedge clk); #1;

        if(pc !== 8'd30) begin
            $display("FAIL: pc updates but does not have the right value 30, pc = %0d", pc);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule