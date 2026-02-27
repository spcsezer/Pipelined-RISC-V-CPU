`timescale 1ns / 1ps

module PC(
input pc_source, clk, Zero, pc_write_cond, pc_write, rst, hazard_check,
input[31:0] target_pc,
output reg[10:0] pc_out
);

wire[10:0] in_target_pc = target_pc[10:0];

always@(posedge clk) begin
    if(rst) begin
        pc_out <= 11'b0;
    end else begin
        if(hazard_check) begin
        pc_out <= pc_out; end
        else begin
            case(pc_source)
                1'b0: pc_out <= pc_out + 11'd1;
                1'b1: begin
                    if((Zero & pc_write_cond) | pc_write)
                        pc_out <= in_target_pc;
                end
            endcase
        end
    end
end

endmodule