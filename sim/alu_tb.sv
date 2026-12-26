`timescale 1ns/1ps

module alu_tb;
    logic [7:0] a, b, result;
    logic [2:0] alu_op;
    logic       zero;
    int         errors = 0;

    alu dut (.a(a), .b(b), .result(result), .alu_op(alu_op), .zero(zero));

    initial begin
        //4 + 4
        a = 8'd4; b = 8'd4; alu_op = 3'b000; #10;
        if (result !== 8'd8 || zero !== 1'd0) begin
            $display("FAIL: 4 + 4, result = %0d, zero = %0d", result, zero);
            errors++;
        end

        //4 - 4
        a = 8'd4; b = 8'd4; alu_op = 3'b001; #10;
        if (result !== 8'd0 || zero !== 1'd1) begin
            $display("FAIL: 4 - 4, result = %0d, zero = %0d", result, zero);
            errors++;
        end

        //200 + 100
        a = 8'd200; b = 8'd100; alu_op = 3'b000; #10;
        if (result !== 8'd44 || zero !== 1'd0) begin
            $display("FAIL: 200 + 100, result = %0d, zero = %0d", result, zero);
            errors++;
        end

        //a AND b
        a = 8'b1100_1010; b = 8'b1010_0110; alu_op = 3'b010; #10;
        if (result !== 8'b1000_0010 || zero !== 1'b0) begin
            $display("FAIL: a AND b, result = %0d, zero = %0d", result, zero);
            errors++;
        end

        //a OR b
        a = 8'b1100_1010; b = 8'b1010_0110; alu_op = 3'b011; #10;
        if (result !== 8'b1110_1110 || zero !== 1'b0) begin
            $display("FAIL: a OR b, result = %0d, zero = %0d", result, zero);
            errors++;
        end

        //a XOR b
        a = 8'b1100_1010; b = 8'b1010_0110; alu_op = 3'b100; #10;
        if (result !== 8'b0110_1100 || zero !== 1'b0) begin
            $display("FAIL: a XOR b, result = %0d, zero = %0d", result, zero);
            errors++;
        end

        $display("Done, errors = %0d", errors);
        $finish;
    end
endmodule