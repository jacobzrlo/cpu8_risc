module control (
    input  logic [3:0] opcode,
    output logic       reg_write, mem_write, branch, jump, alu_src, mem_to_reg, reg2_src,
    output logic [2:0] alu_op
);

    always_comb begin
        reg_write  = 0;
        mem_write  = 0;
        branch     = 0;
        jump       = 0;
        alu_op     = 3'b000;
        alu_src    = 0;
        mem_to_reg = 0;
        reg2_src   = 0;
        
        case(opcode)
            4'b0000: reg_write = 1'b1; //add
            4'b0001: begin //sub
                reg_write = 1'b1;
                alu_op    = 3'b001;
            end
            4'b0010: begin //and
                reg_write = 1'b1;
                alu_op    = 3'b010;
            end
            4'b0011: begin //or
                reg_write = 1'b1;
                alu_op    = 3'b011;
            end
            4'b0100: begin //xor
                reg_write = 1'b1;
                alu_op    = 3'b100;
            end
            4'b0101: begin //addi
                reg_write = 1'b1;
                alu_op    = 3'b000;
                alu_src   = 1'b1; //alu second input uses number instead of register
            end
            4'b0110: begin //lw
                reg_write  = 1'b1;
                alu_op     = 3'b000;
                alu_src    = 1'b1;
                mem_to_reg = 1'b1;
            end
            4'b0111: begin //sw
                reg_write = 1'b0;
                mem_write = 1'b1;
                alu_op    = 3'b000;
                alu_src   = 1'b1;
                reg2_src  = 1'b1; //decides which second register to read, 1 is bits 11:9, 0 is bits 5:3
            end
            4'b1000: begin //beq
                mem_write = 1'b0;
                branch    = 1'b1;
                alu_op    = 3'b001;
                reg2_src  = 1'b1;
            end
            4'b1001: begin //jump
                branch = 1'b0;
                jump    = 1'b1;
                alu_op = 3'b000;
            end
            default: begin 
                reg_write = 0; mem_write = 0; branch = 0; jump = 0; alu_op = 3'b000;
            end
        endcase
    end
endmodule