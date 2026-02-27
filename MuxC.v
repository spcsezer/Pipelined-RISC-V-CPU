`timescale 1ns / 1ps

module MuxC(input[31:0] sec_read_data, third_alu_result, input selection, output reg[31:0] wd);

always@(*) begin
    case(selection)
        1'b0: wd <= third_alu_result;
        1'b1: wd <= sec_read_data;
        default: wd <= 32'b0;
    endcase
end

endmodule