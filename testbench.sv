`timescale 1ns/1ps

module tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;

wire [3:0] result;
wire carry;
wire zero;
wire overflow;

reg [6:0] expected;

integer i, j, k;
integer total_tests;
integer errors;

// DUT
alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero),
    .overflow(overflow)
);

// Reference Model
function [6:0] reference_model;

input [3:0] x;
input [3:0] y;
input [2:0] op;

reg [4:0] temp_ref;
reg [3:0] result_ref;
reg carry_ref;
reg zero_ref;
reg overflow_ref;

begin

    result_ref = 4'b0000;
    carry_ref = 0;
    zero_ref = 0;
    overflow_ref = 0;
    temp_ref = 0;

    case(op)

        3'b000: begin
            temp_ref = {1'b0,x} + {1'b0,y};
            result_ref = temp_ref[3:0];
            carry_ref = temp_ref[4];
            overflow_ref =
                (~(x[3]^y[3])) &
                (result_ref[3]^x[3]);
        end

        3'b001: begin
            temp_ref = {1'b0,x} - {1'b0,y};
            result_ref = temp_ref[3:0];
            carry_ref = (x >= y);
            overflow_ref =
                (x[3]^y[3]) &
                (result_ref[3]^x[3]);
        end

        3'b010:
            result_ref = x & y;

        3'b011:
            result_ref = x | y;

        3'b100:
            result_ref = x ^ y;

        3'b101: begin
            result_ref = x << y[1:0];

            case(y[1:0])
                2'b00: carry_ref = 0;
                2'b01: carry_ref = x[3];
                2'b10: carry_ref = x[2];
                2'b11: carry_ref = x[1];
            endcase
        end

        3'b110: begin
            result_ref = x >> y[1:0];

            case(y[1:0])
                2'b00: carry_ref = 0;
                2'b01: carry_ref = x[0];
                2'b10: carry_ref = x[1];
                2'b11: carry_ref = x[2];
            endcase
        end

        3'b111: begin
            result_ref = 4'b0000;
        end

    endcase

    zero_ref = (result_ref == 4'b0000);

    reference_model = {
        overflow_ref,
        zero_ref,
        carry_ref,
        result_ref
    };

end

endfunction

// Exhaustive Testing
initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0,tb);

    total_tests = 0;
    errors = 0;

    A = 0;
    B = 0;
    opcode = 0;

    $display("--------------------------------");
    $display("4-BIT ALU SELF CHECKING TESTBENCH");
    $display("--------------------------------");

    for(i = 0; i < 16; i = i + 1) begin

        for(j = 0; j < 16; j = j + 1) begin

            for(k = 0; k < 8; k = k + 1) begin

                A = i;
                B = j;
                opcode = k;

                #10;

                expected = reference_model(A,B,opcode);

                total_tests = total_tests + 1;

                if ({overflow,zero,carry,result} !== expected) begin

                    errors = errors + 1;

                    $display(
                        "FAIL: A=%h B=%h OP=%b EXPECTED=%b ACTUAL=%b",
                        A,B,opcode,expected,
                        {overflow,zero,carry,result}
                    );

                end

            end
        end
    end

    $display("--------------------------------");
    $display("TOTAL TESTS = %0d",total_tests);
    $display("ERRORS      = %0d",errors);

    if(errors == 0)
        $display("FINAL RESULT: PASS");
    else
        $display("FINAL RESULT: FAIL");

    $display("--------------------------------");

    $finish;

end

endmodule
