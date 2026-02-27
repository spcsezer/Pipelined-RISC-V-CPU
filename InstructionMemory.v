`timescale 1ns / 1ps

module InstructionMemory(input[10:0] pc, input[31:0] instruction, input ir_write, rst, clk, output reg[31:0] out_ir);
    reg[31:0] memory[2047:0];
    reg[10:0] ir_write_pointer;
    always@(*) begin
        out_ir <= memory[pc];
    end
    always@(posedge clk) begin
        if(rst) begin
            ir_write_pointer <= 11'b0;
        end else if(ir_write) begin
            memory[ir_write_pointer] <= instruction;
            ir_write_pointer <= ir_write_pointer + 11'd1; end
    end
    
endmodule