`timescale 1ns / 1ps

module CPU(
input clk, rst, ir_write,
input[31:0] in_instruction
);
    
//PC
wire[10:0] pc_out;
//~PC

//Control
wire pc_source, pc_write_cond, pc_write, reg_write, alu_src_a, mem_read, mem_write, mem_to_reg;
wire[2:0] i_type, funct3;
wire[1:0] alu_src_b;
wire alu_op;
wire[3:0] functs;
//~Control

//IR
wire[31:0] out_ir;
//~IR

//IF/ID
wire[6:0] opcode;
wire[4:0] rs1, rs2, wr;
wire[10:0] sec_pc_out;
wire[31:0] instruction_imm;
//~IF/ID

//HazardDetectionUnit
wire hazard_check;
//~HazardDetectionUnit

//Registers
wire[31:0] rd1, rd2;
wire[31:0] wd;
//~Registers

//ImmediateGenerator
wire[31:0] immediate_num;
//~ImmediateGenerator

//ID/EX
wire[31:0] sec_rd1, sec_rd2;
wire[10:0] third_pc_out;
wire[31:0] sec_immediate_num;
wire[4:0] sec_wr, sec_rs1, sec_rs2;
wire sec_reg_write, sec_mem_read, sec_mem_write, sec_mem_to_reg;
wire sec_alu_src_a, sec_pc_source, sec_pc_write, sec_pc_write_cond;
wire[1:0] sec_alu_src_b;
wire sec_alu_op;
wire[3:0] sec_functs;
//~ID/EX

//ForwardingUnit
wire[31:0] forward_A, forward_B;
//~ForwardingUnit

//MUXA
wire[31:0] alu_a;
//~MUXA

//MUXB
wire[31:0] alu_b;
//~MUXB

//ALU
wire Zero;
wire[31:0] alu_result;
//~ALU

//EX/MEM
wire[12:0] addr;
wire[31:0] data, sec_alu_result;
wire sec_Zero;
wire[4:0] third_wr;
wire[3:0] third_functs;
wire third_reg_write, third_mem_read, third_mem_write, third_mem_to_reg, third_pc_source, third_pc_write, third_pc_write_cond;
//~EX/MEM

//DataMemory
wire[31:0] read_data;
//~DataMemory

//MEM/WB
wire[31:0] sec_read_data;
wire[31:0] third_alu_result;
wire third_Zero;
wire[4:0] fourth_wr;
wire fourth_reg_write, fourth_mem_to_reg, fourth_pc_source, fourth_pc_write, fourth_pc_write_cond;
//~MEM/WB

PC pc(.pc_source(fourth_pc_source), .clk(clk),  .Zero(third_Zero), .pc_write_cond(fourth_pc_write_cond), .pc_write(fourth_pc_write), .target_pc(third_alu_result), .pc_out(pc_out), .rst(rst), .hazard_check(hazard_check));
InstructionMemory IR(.pc(pc_out), .out_ir(out_ir), .instruction(in_instruction), .ir_write(ir_write), .rst(rst), .clk(clk));

IF_ID if_id(.clk(clk), .instruction(out_ir), .pc_in(pc_out), .rs1(rs1), .rs2(rs2), .rd(wr), .opcode(opcode), .pc_out(sec_pc_out), .instruction_imm(instruction_imm), .hazard_check(hazard_check));

Control control(.opcode(opcode), .mem_read(mem_read), .mem_write(mem_write), .reg_write(reg_write), .alu_src_a(alu_src_a), .alu_src_b(alu_src_b), .pc_write(pc_write), .pc_write_cond(pc_write_cond), .alu_op(alu_op), .pc_source(pc_source), .mem_to_reg(mem_to_reg), .functs({instruction_imm[30], instruction_imm[14:12]}), .out_functs(functs), .i_type(i_type));
HazardDetectionUnit hazard_detection_unit(.rs1(rs1), .rs2(rs2), .wr(sec_wr), .sec_mem_read(sec_mem_read), .hazard_check(hazard_check), .sec_mem_write(sec_mem_write));
Registers registers(.rs1(rs1), .rs2(rs2), .wr(fourth_wr), .wd(wd), .reg_write(fourth_reg_write), .rd1(rd1), .rd2(rd2), .rst(rst));
ImmediateGenerator immediate_generator(.instruction(instruction_imm), .i_type(i_type), .immediate_num(immediate_num));

ID_EX id_ex(.clk(clk), .rd1(rd1), .rd2(rd2), .pc_in(sec_pc_out), .immediate_num(immediate_num), .rd1_out(sec_rd1), .rd2_out(sec_rd2), .pc_out(third_pc_out), .sec_immediate_num(sec_immediate_num), .wr(wr), .out_wr(sec_wr), .reg_write(reg_write), .out_reg_write(sec_reg_write), .alu_src_a(alu_src_a), .alu_src_b(alu_src_b), .out_alu_src_a(sec_alu_src_a), .out_alu_src_b(sec_alu_src_b), .alu_op(alu_op), .out_alu_op(sec_alu_op), .mem_read(mem_read), .mem_write(mem_write), .mem_to_reg(mem_to_reg), .out_mem_read(sec_mem_read), .out_mem_write(sec_mem_write), .out_mem_to_reg(sec_mem_to_reg), .pc_source(pc_source), .pc_write(pc_write), .pc_write_cond(pc_write_cond), .out_pc_source(sec_pc_source), .out_pc_write(sec_pc_write), .out_pc_write_cond(sec_pc_write_cond), .functs(functs), .out_functs(sec_functs), .sec_rs1(rs1), .sec_rs2(rs2), .out_sec_rs1(sec_rs1), .out_sec_rs2(sec_rs2), .hazard_check(hazard_check));

ForwardingUnit forwarding_unit(.rs1(sec_rs1), .rs2(sec_rs2), .wr(third_wr), .alu_result(sec_alu_result), .forward_A(forward_A), .forward_B(forward_B), .reg_write(third_reg_write), .sec_reg_write(fourth_reg_write), .sec_wr(fourth_wr), .read_data(wd));
MuxA mux_a(.reg_input(sec_rd1), .pc_input(third_pc_out), .selection(sec_alu_src_a), .alu_a(alu_a), .forward_A(forward_A));
MuxB mux_b(.reg_input(sec_rd2), .imm_input(sec_immediate_num), .selection(sec_alu_src_b), .alu_b(alu_b), .forward_B(forward_B));
ALU alu(.A(alu_a), .B(alu_b), .ALUOp({sec_alu_op, sec_functs}), .Zero(Zero), .result(alu_result));

EX_MEM ex_mem(.clk(clk), .Zero(Zero), .alu_result(alu_result), .sec_rd2(sec_rd2), .addr(addr), .data(data), .out_Zero(sec_Zero), .sec_alu_result(sec_alu_result), .sec_wr(sec_wr), .out_sec_wr(third_wr), .sec_reg_write(sec_reg_write), .out_sec_reg_write(third_reg_write), .sec_mem_read(sec_mem_read), .sec_mem_write(sec_mem_write), .sec_mem_to_reg(sec_mem_to_reg), .out_sec_mem_read(third_mem_read), .out_sec_mem_write(third_mem_write), .out_sec_mem_to_reg(third_mem_to_reg), .sec_pc_source(sec_pc_source), .sec_pc_write(sec_pc_write), .sec_pc_write_cond(sec_pc_write_cond), .out_sec_pc_source(third_pc_source), .out_sec_pc_write(third_pc_write), .out_sec_pc_write_cond(third_pc_write_cond), .sec_functs(sec_functs), .out_sec_functs(third_functs));

DataMemory DM(.addr(addr), .data(data), .mem_read(third_mem_read), .mem_write(third_mem_write), .funct3(third_functs[3:1]), .read_data(read_data), .rst(rst));

MEM_WB mem_wb(.clk(clk), .sec_Zero(sec_Zero), .read_data(read_data), .sec_alu_result(sec_alu_result), .out_read_data(sec_read_data), .out_sec_alu_result(third_alu_result), .out_sec_Zero(third_Zero), .third_wr(third_wr), .out_third_wr(fourth_wr), .third_reg_write(third_reg_write), .out_third_reg_write(fourth_reg_write), .third_mem_to_reg(third_mem_to_reg), .out_third_mem_to_reg(fourth_mem_to_reg), .third_pc_source(third_pc_source), .third_pc_write(third_pc_write), .third_pc_write_cond(third_pc_write_cond), .out_third_pc_source(fourth_pc_source), .out_third_pc_write(fourth_pc_write), .out_third_pc_write_cond(fourth_pc_write_cond));

MuxC mux_c(.sec_read_data(sec_read_data), .third_alu_result(third_alu_result), .selection(fourth_mem_to_reg), .wd(wd));

endmodule