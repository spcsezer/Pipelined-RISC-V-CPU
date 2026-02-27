`timescale 1ns / 1ps

module MuxB(
input[1:0] selection,
input[31:0] reg_input, forward_B,
input[31:0] imm_input,
output reg[31:0] alu_b
);

always@(*) begin
    case(selection)
        2'b00: begin 
        if(forward_B != 32'b1) begin
        alu_b <= forward_B; end
        else begin
        alu_b <= reg_input; end
        end
        2'b01: alu_b <= 32'd4;
        2'b10: alu_b <= imm_input;
        default: alu_b <= 32'b0;
    endcase
end

endmodule