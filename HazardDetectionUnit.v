`timescale 1ns / 1ps

module HazardDetectionUnit(
input[4:0] rs1, rs2, wr,
input sec_mem_read, sec_mem_write,
output reg hazard_check
);

always@(*) begin
    if((((rs1 == wr) || (rs2 == wr)) && sec_mem_read) && !sec_mem_write) begin
    hazard_check <= 1'b1; end
    else begin
    hazard_check <= 1'b0; end 
end

endmodule