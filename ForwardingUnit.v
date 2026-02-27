`timescale 1ns / 1ps

module ForwardingUnit(
input[4:0] rs1, rs2, wr, sec_wr,
input[31:0] alu_result, read_data,
input reg_write, sec_reg_write,
output reg[31:0] forward_A, forward_B 
);

always@(*) begin
    if((wr != 5'b0) && reg_write && (rs1 == wr)) begin
    forward_A <= alu_result; 
    forward_B <= 32'b1; end
    else if((wr != 5'b0) && reg_write && (rs2 == wr)) begin
    forward_A <= 32'b1;
    forward_B <= alu_result; end
    else if((sec_wr != 5'b0) && sec_reg_write && (rs1 == sec_wr)) begin
    forward_A <= read_data;
    forward_B <= 32'b1; end
    else if((sec_wr != 5'b0) && sec_reg_write && (rs2 == sec_wr)) begin
    forward_A <= 32'b1;
    forward_B <= read_data; end
    else begin
    forward_A <= 32'b1;
    forward_B <= 32'b1; end
end

endmodule