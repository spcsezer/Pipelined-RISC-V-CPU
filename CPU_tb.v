`timescale 1ns / 1ps
module CPU_tb();

reg clk, rst, ir_write;
reg[31:0] in_instruction;

CPU cpu(.clk(clk), .rst(rst), .ir_write(ir_write), .in_instruction(in_instruction));

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst = 1'b1;
    #10;
    rst = 1'b0;
    #10;
    ir_write = 1'b1;
    //#5
    in_instruction = 32'b00000000000100000000000010010011;
    #10
    in_instruction = 32'b00000000001000001000001100010011;
    #10
    in_instruction = 32'b00000000011000001000000000100011;
    #30
    in_instruction = 32'b00000000000000001000000110000011;
    #20
    in_instruction = 32'b00000000000100011000000100010011;
    #10
    ir_write = 1'b0;
    
    /*cpu.IR.memory[0] = 32'b00000000000100000000000010010011;
    cpu.IR.memory[1] = 32'b00000000000100000000000100010011;
    cpu.IR.memory[2] = 32'b00000000000100000000000110010011;
    cpu.IR.memory[3] = 32'b00000000000100000000001000010011;
    cpu.IR.memory[4] = 32'b00000000000100000000001010010011;
    cpu.IR.memory[5] = 32'b00000000001000001000001100010011;*/
end

always @(posedge clk) begin
    $display("Time=%0t | x1=%0d | x2=%0d | x3=%0d | x4 = %0d | x5= %0d | x6 = %0d | x7 = %0d | sec_rd1 = %0b", 
    $time, cpu.registers.registers[1], cpu.registers.registers[2], cpu.registers.registers[3], cpu.registers.registers[4], cpu.registers.registers[5], cpu.registers.registers[6], cpu.registers.registers[7], cpu.sec_rd1);
end

initial begin
    #500 $finish;
end

endmodule