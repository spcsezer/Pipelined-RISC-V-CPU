`timescale 1ns / 1ps

module Registers(input[4:0] rs1, rs2, wr, input[31:0] wd, input reg_write, rst, output reg[31:0] rd1, rd2);
    reg[31:0] registers[31:0];
    
    integer i;
    always@(*)begin
        if(rst) begin
            for (i = 0; i < 32; i = i + 1) begin
                registers[i] <= 32'b0;
            end
        end else if(reg_write && wr != 5'b0) begin
            registers[wr] <= wd; end
        rd1 <= registers[rs1]; 
        rd2 <= registers[rs2];
    end
    
endmodule