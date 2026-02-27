`timescale 1ns / 1ps

module ImmediateGenerator(
input[31:0] instruction,
input[2:0] i_type,
output reg[31:0] immediate_num
);

wire[31:0] in_instruction = instruction;

always@(*) begin
    case(i_type)
        3'b000: immediate_num <= 32'b0;
        3'b001: immediate_num <= {{20{in_instruction[31]}}, in_instruction[31:20]};
        3'b010: immediate_num <= {20'b0, in_instruction[31:25], in_instruction[11:7]};
        3'b011: immediate_num <= {20'b0, in_instruction[31], in_instruction[7], in_instruction[30:25], in_instruction[11:8], 1'b0};
        3'b100: immediate_num <= {12'b0, in_instruction[31:12]};
        3'b101: immediate_num <= {12'b0, in_instruction[31], in_instruction[19:12], in_instruction[20], in_instruction[30:21]};
        default: immediate_num <= 32'b0;
    endcase
end

endmodule