`timescale 1ns / 1ps

module ALU(input[31:0] A, B, input[4:0] ALUOp, output reg Zero, output reg [31:0] result);
    always@(*) begin
        if(ALUOp[4]) begin
            result <= A + B; Zero <= 1'b0; end
        else begin
            case(ALUOp[3:0])
                4'b0000: begin 
                    result <= A + B; 
                    Zero <= (A == B); end
                4'b0001: begin
                    result <= A - B;
                    Zero <= 1'b0; end
                4'b0010: begin
                    result <= A << B[4:0];
                    Zero <= (A != B); end
                4'b0100: begin
                    result <= ($signed(A) < $signed(B)) ? 32'b1 : 32'b0; 
                    Zero <= 1'b0; end
                4'b0110: begin
                    result <= (A < B) ? 32'b1 : 32'b0;
                    Zero <= 1'b0; end
                4'b1000: begin
                    result <= A ^ B;
                    Zero <= ($signed(A) < $signed(B)); end
                4'b1010: begin
                    result <= A >> B[4:0];
                    Zero <= ($signed(A) >= $signed(B)); end
                4'b1011: begin
                    result <= $signed(A) >>> B[4:0];
                    Zero <= 1'b0; end
                4'b1100: begin
                    result <= A | B;
                    Zero <= (A < B); end
                4'b1110: begin
                    result <= A & B;
                    Zero <= (A >= B); end
                default: begin
                    result <= 32'b0;
                    Zero <= 1'b0; end
            endcase
        end
    end
    
endmodule