`timescale 1ns/1ps

module data_mem_tb;
    logic       clk = 0;
    logic       mem_write;
    logic [7:0] addr, write_data, read_data;

    int errors = 0;

    data_mem dut(.clk(clk), .mem_write(mem_write), .addr(addr), .write_data(write_data), .read_data(read_data));

    always #5 clk = ~clk;

    initial begin
        @(posedge clk); #1;

        //test 1: write 12 to slot 10
        mem_write  = 1'd1;
        addr       = 8'd10;
        write_data = 8'd12;
        @(posedge clk); #1;

        if (read_data !== 8'd12) begin
            $display("FAIL: write 12 to slot 10, read_data = %0d", read_data);
            errors++;
        end

        //test 2: nothing is written when mem_write = 0
        mem_write  = 1'd0;
        addr       = 8'd10;
        write_data = 8'd99;
        @(posedge clk); #1;

        if (read_data !== 8'd12) begin
            $display("FAIL: wrote while mem_write = 0, read_data = %0d", read_data);
            errors++;
        end
        
        //test 3: writing slot 200 does not change slot 10
        mem_write  = 1'd1;
        addr       = 8'd200;
        write_data = 8'd55;
        @(posedge clk); #1;

        if (read_data !== 8'd55) begin
            $display("FAIL: write 55 to slot 200, read_data = %0d", read_data);
            errors++;
        end

        mem_write = 1'd0;
        addr = 8'd10;
        #1;

        if (read_data !== 8'd12) begin
            $display("FAIL: slot 10 changed after writing slot 200, read_data = %0d", read_data);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule

