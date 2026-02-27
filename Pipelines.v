`timescale 1ns / 1ps

module IF_ID(input clk, hazard_check, input[31:0] instruction, input[10:0] pc_in, 
output reg[4:0] rs1, rs2, rd, output reg[6:0] opcode, output reg[10:0] pc_out, output reg[31:0] instruction_imm);

always@(posedge clk) begin
    if(hazard_check) begin
        opcode <= opcode;
        rs1 <= rs1;
        rs2 <= rs2;
        rd <= rd;
        pc_out <= pc_out;
        instruction_imm <= instruction_imm; 
    end else begin
        opcode <= instruction[6:0];
        rs1 <= instruction[19:15];
        rs2 <= instruction[24:20];
        rd <= instruction[11:7];
        pc_out <= pc_in;
        instruction_imm <= instruction;
    end
end

endmodule

module ID_EX(input clk, input[31:0] rd1, rd2, input[10:0] pc_in, input[31:0] immediate_num, input[4:0] wr, sec_rs1, sec_rs2, input reg_write, alu_src_a, mem_read, mem_write, mem_to_reg, pc_source, pc_write, pc_write_cond, hazard_check, input[1:0] alu_src_b, input alu_op, input[3:0] functs,
output reg[31:0] rd1_out, rd2_out, output reg[10:0] pc_out, output reg[31:0] sec_immediate_num, output reg[4:0] out_wr, out_sec_rs1, out_sec_rs2, output reg out_reg_write, out_alu_src_a, out_mem_read, out_mem_write, out_mem_to_reg, out_pc_source, out_pc_write, out_pc_write_cond, output reg[1:0] out_alu_src_b, output reg out_alu_op, output reg[3:0] out_functs);

always@(posedge clk) begin
    if(hazard_check) begin
        rd1_out <= 32'b0;
        sec_immediate_num <= 32'b0;
        out_reg_write <= 1'b0; 
        out_alu_src_a <= 1'b1;
        out_alu_src_b <= 2'b10;
        out_alu_op <= 1'b1;
        out_mem_write <= 1'b0;
        out_mem_read <= 1'b0;
        out_wr <= 5'b0;
    end else begin
        rd1_out <= rd1;
        sec_immediate_num <= immediate_num;
        out_reg_write <= reg_write;
        out_alu_src_a <= alu_src_a;
        out_alu_src_b <= alu_src_b;
        out_alu_op <= alu_op;
        out_mem_write <= mem_write;
        out_mem_read <= mem_read;
        out_wr <= wr;
    end
    rd2_out <= rd2;
    pc_out <= pc_in;
    out_mem_to_reg <= mem_to_reg;
    out_pc_source <= pc_source;
    out_pc_write <= pc_write;
    out_pc_write_cond <= pc_write_cond;
    out_functs <= functs;
    out_sec_rs1 <= sec_rs1;
    out_sec_rs2 <= sec_rs2;
end

endmodule

module EX_MEM(input clk, Zero, input[31:0] alu_result, input[31:0] sec_rd2, input[4:0] sec_wr, input sec_reg_write, sec_mem_read, sec_mem_write, sec_mem_to_reg, sec_pc_source, sec_pc_write, sec_pc_write_cond, input[3:0] sec_functs,
output reg[12:0] addr, output reg[31:0] data, sec_alu_result, output reg out_Zero, output reg[4:0] out_sec_wr, output reg out_sec_reg_write, out_sec_mem_read, out_sec_mem_write, out_sec_mem_to_reg, out_sec_pc_source, out_sec_pc_write, out_sec_pc_write_cond, output reg[3:0] out_sec_functs);

always@(posedge clk) begin
    addr <= alu_result[12:0];
    data <= sec_rd2;
    out_Zero <= Zero;
    sec_alu_result <= alu_result;
    out_sec_wr <= sec_wr;
    out_sec_reg_write <= sec_reg_write;
    out_sec_mem_read <= sec_mem_read;
    out_sec_mem_write <= sec_mem_write;
    out_sec_mem_to_reg <= sec_mem_to_reg;
    out_sec_pc_source <= sec_pc_source;
    out_sec_pc_write <= sec_pc_write;
    out_sec_pc_write_cond <= sec_pc_write_cond;
    out_sec_functs <= sec_functs;
end

endmodule

module MEM_WB(input clk, sec_Zero, input[31:0] read_data, sec_alu_result, input[4:0] third_wr, input third_reg_write, third_mem_to_reg, third_pc_source, third_pc_write, third_pc_write_cond,
output reg[31:0] out_read_data, out_sec_alu_result, output reg out_sec_Zero, output reg[4:0] out_third_wr, output reg out_third_reg_write, out_third_mem_to_reg, out_third_pc_source, out_third_pc_write, out_third_pc_write_cond);

always@(posedge clk) begin
    out_read_data <= read_data;
    out_sec_alu_result <= sec_alu_result;
    out_sec_Zero <= sec_Zero;
    out_third_wr <= third_wr;
    out_third_mem_to_reg <= third_mem_to_reg;
    out_third_pc_source <= third_pc_source;
    out_third_pc_write <= third_pc_write;
    out_third_pc_write_cond <= third_pc_write_cond;
    out_third_reg_write <= third_reg_write;
end

endmodule