`timescale 1ns / 1ps

module MuxA(
input[31:0] reg_input, forward_A,
input [10:0] pc_input,
input selection,
output reg [31:0] alu_a
);

always@(*) begin
    case(selection)
        1'b0: alu_a <= {21'b0, pc_input};
        1'b1: begin 
        if(forward_A != 32'b1) begin
        alu_a <= forward_A; end
        else begin
        alu_a <= reg_input; end
        end
        default: alu_a <= 32'b0;
    endcase
end

endmodule