`timescale 1ns / 1ps

module Control(input[6:0] opcode, input[3:0] functs,
output reg mem_read, mem_write, reg_write, alu_src_a, pc_write, pc_write_cond, alu_op, mem_to_reg, pc_source,
output reg[1:0] alu_src_b,
output reg[3:0] out_functs,
output reg[2:0] i_type
);

always@(*) begin
    alu_src_b <= 2'b00; pc_source <= 1'b0;
    mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
    reg_write <= 1'b0; alu_src_a <= 1'b0; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
    alu_op <= 1'b0; 
    out_functs <= 4'b0;
    i_type <= 3'b000;
    case(opcode)
        7'b0000011: begin 
            alu_src_b <= 2'b10; pc_source <= 1'b0;
            mem_read <= 1'b1; mem_write <= 1'b0; mem_to_reg <= 1'b1;
            reg_write <= 1'b1; alu_src_a <= 1'b1; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b1; 
            out_functs <= {functs[2:0], 1'b0}; 
            i_type <= 3'b001; end
        7'b0010011: begin
            alu_src_b <= 2'b10; pc_source <= 1'b0;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b1; alu_src_a <= 1'b1; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b0;
            out_functs <= {functs[2:0], 1'b0};
            i_type <= 3'b001; end
        7'b0010111: begin
            alu_src_b <= 2'b10; pc_source <= 1'b0;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b1; alu_src_a <= 1'b0; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b1;
            out_functs <= 4'b0;
            i_type <= 3'b100; end
        7'b0100011: begin
            alu_src_b <= 2'b10; pc_source <= 1'b0;
            mem_read <= 1'b0; mem_write <= 1'b1; mem_to_reg <= 1'b0;
            reg_write <= 1'b0; alu_src_a <= 1'b1; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b1; 
            out_functs <= {functs[2:0], 1'b0};
            i_type <= 3'b010; end
        7'b0110011: begin
            alu_src_b <= 2'b00; pc_source <= 1'b0;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b1; alu_src_a <= 1'b1; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b0;
            out_functs <= functs;
            i_type <= 3'b000; end
        7'b0110111: begin
            alu_src_b <= 2'b01; pc_source <= 1'b0;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b1; alu_src_a <= 1'b1; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b0;
            out_functs <= 4'b0;
            i_type <= 3'b100; end
        7'b1100011: begin
            alu_src_b <= 2'b00; pc_source <= 1'b1;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b0; alu_src_a <= 1'b1; pc_write <= 1'b0; pc_write_cond <= 1'b1; 
            alu_op <= 1'b0;
            out_functs <= {functs[2:0], 1'b0};
            i_type <= 3'b011; end
        7'b1100111: begin
            alu_src_b <= 2'b10; pc_source <= 1'b1;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b1; alu_src_a <= 1'b1; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b1;
            out_functs <= {functs[2:0], 1'b0}; 
            i_type <= 3'b001; end
        7'b1101111: begin
            alu_src_b <= 2'b10; pc_source <= 1'b1;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b1; alu_src_a <= 1'b0; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b1;
            out_functs <= 4'b0;
            i_type <= 3'b101; end
        default: begin
            alu_src_b <= 2'b00; pc_source <= 1'b0;
            mem_read <= 1'b0; mem_write <= 1'b0; mem_to_reg <= 1'b0;
            reg_write <= 1'b0; alu_src_a <= 1'b0; pc_write <= 1'b0; pc_write_cond <= 1'b0; 
            alu_op <= 1'b0; 
            out_functs <= 4'b0;
            i_type <= 3'b000; end
    endcase
end
endmodule