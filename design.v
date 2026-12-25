`timescale 1ns/1ps

module alu (
input [3:0] A,
input [3:0] B,
input [2:0] opcode,
output reg [3:0] result,
output reg carry,
output reg zero,
output reg overflow
);

reg [4:0] temp;

always @(*) begin

result = 4'b0000;  
carry = 1'b0;  
zero = 1'b0;  
overflow = 1'b0;  
temp = 5'b00000;  

case (opcode)  

    // ADD  
    3'b000: begin  
        temp = {1'b0,A} + {1'b0,B};  
        result = temp[3:0];  
        carry = temp[4];  
        overflow = (~(A[3]^B[3])) & (result[3]^A[3]);  
    end  

    // SUB  
    3'b001: begin  
        temp = {1'b0,A} - {1'b0,B};  
        result = temp[3:0];  
        carry = (A >= B);  
        overflow = (A[3]^B[3]) & (result[3]^A[3]);  
    end  

    // AND  
    3'b010: begin  
        result = A & B;  
    end  

    // OR  
    3'b011: begin  
        result = A | B;  
    end  

    // XOR  
    3'b100: begin  
        result = A ^ B;  
    end  

    // SHIFT LEFT  
    3'b101: begin  
        result = A << B[1:0];  
        case (B[1:0])  
            2'b00: carry = 0;  
            2'b01: carry = A[3];  
            2'b10: carry = A[2];  
            2'b11: carry = A[1];  
        endcase  
    end  

    // SHIFT RIGHT  
    3'b110: begin  
        result = A >> B[1:0];  
        case (B[1:0])  
            2'b00: carry = 0;  
            2'b01: carry = A[0];  
            2'b10: carry = A[1];  
            2'b11: carry = A[2];  
        endcase  
    end  

    // DEFAULT  
    3'b111: begin  
        result = 4'b0000;  
    end  

endcase  

zero = (result == 4'b0000);

end

endmodule
