`timescale 1ns/1ps

module regfile_tb;
    logic clk = 0;
    logic reg_write;  
    logic [2:0] read_addr1, read_addr2, write_addr;
    logic [7:0] write_data;
  
    logic [7:0] read_data1, read_data2;

    int errors = 0;

    regfile dut(.clk(clk), .reg_write(reg_write), 
                .read_addr1(read_addr1), .read_addr2(read_addr2), 
                .write_addr(write_addr), .write_data(write_data), 
                .read_data1(read_data1), .read_data2(read_data2));

    always #5 clk = ~clk;

    //could have tasks here and then write tests with tasks, chose not to

    initial begin
        @(posedge clk); #1;

        //1. write 10 into R3
        reg_write = 1'd1;
        write_addr = 3'd3;
        write_data = 8'd10;
        @(posedge clk); #1;
        read_addr1 = 3'd3; 
        #1;

        if (read_data1 !== 8'd10) begin
            $display("FAIL: write 10 into R3, read_data1 = %0d", read_data1);
            errors++;
        end

        //2. two simultaneous reads, 10 in R3, 20 in R4
        //R3 shoudl still hold from previous test
        reg_write = 1'd1;
        write_addr = 3'd4;
        write_data = 8'd20;
        @(posedge clk); #1;
        read_addr1 = 3'd3;
        read_addr2 = 3'd4;
        #1;

        if (read_data1 !== 8'd10 || read_data2 !== 8'd20) begin
            $display("FAIL: two simultaneous reads, 10 in R3, 20 in R4, read_data1 = %0d, read_data2 = %0d", read_data1, read_data2);
            errors++;
        end

        //3. try to write 99 in R3 with reg_write = 0
        reg_write = 1'd0;
        write_addr = 3'd3;
        write_data = 8'd99;
        @(posedge clk); #1;
        read_addr1 = 3'd3;
        #1;

        if (read_data1 !== 8'd10) begin
            $display("FAIL: R3 changed with reg_write = 0, read_data1 = %0d", read_data1);
            errors++;
        end

        //4. R0 always reads 0
        reg_write = 1'd1;
        write_addr = 3'd0;
        write_data = 8'd55;
        @(posedge clk); #1;
        read_addr1 = 3'd0;
        read_addr2 = 3'd0;
        #1;

        if (read_data1 !== 8'd0 || read_data2 !== 8'd0) begin
            $display("FAIL: R0 does not always read 0, read_data1 = %0d, read_data2 = %0d", read_data1, read_data2);
            errors++;
        end

        //5. write waits for a clock edge
        reg_write = 1'd1;
        write_addr = 3'd3;
        write_data = 8'd77;
        read_addr1 = 3'd3;
        #1;

        if (read_data1 !== 8'd10) begin
            $display("FAIL: R3 changes without waiting for clk edge, read_data = %0d", read_data1);
            errors++;
        end

        @(posedge clk);
        read_addr1 = 3'd3;
        #1;

        if (read_data1 !== 8'd77) begin
            $display("FAIL: R3 changed waiting for clk edge, but got the wrong value, read_data = %0d", read_data1);
            errors++;
        end        

        $display("Done, errors = %0d", errors);
        $finish;
    end

endmodule