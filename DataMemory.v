`timescale 1ns / 1ps

module DataMemory(
input[12:0] addr,
input[31:0] data,
input mem_read, rst,
input mem_write,
input[2:0] funct3,
output reg[31:0] read_data
    );
reg[31:0] memory[8191:0];

integer i;
always@(*) begin
    read_data <= 32'b0;
    if(rst) begin
        for (i = 0; i < 8192; i = i + 1) begin
            memory[i] <= 32'b0;
        end
    end
    else if(mem_read) begin
        case(funct3)
            3'b000: read_data <= {{24{memory[addr][7]}}, memory[addr][7:0]};
            3'b001: read_data <= {{16{memory[addr][15]}}, memory[addr][15:0]};
            3'b010: read_data <= memory[addr];
            3'b100: read_data <= {24'b0, memory[addr][7:0]};
            3'b101: read_data <= {16'b0, memory[addr][15:0]};
            default: read_data <= 32'b0;
        endcase 
    end
    else if(mem_write) begin
        case(funct3)
            3'b000: memory[addr][7:0] <= data[7:0];
            3'b001: memory[addr][15:0] <= data[15:0];
            3'b010: memory[addr] <= data;
            default: memory[addr] <= 32'b0;
        endcase
        read_data <= 32'b0; end
    else
        read_data <= 32'b0;
end

endmodule