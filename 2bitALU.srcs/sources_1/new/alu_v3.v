`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 13:27:42
// Design Name: 
// Module Name: alu_v3
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module alu_v3(
    input wire [3:0] a,
    input wire [3:0] b,
    input wire [2:0] op,
    output reg [3:0] result,
    output reg carry,
    output zero,
    output reg overflow
    );
    assign zero = (result == 4'b0000);
    always @(*) begin
        case (op)
            3'b000 : overflow = (a[3] == b[3]) && (result[3] != a[3]);
            3'b001 : overflow = (a[3] != b[3]) && (result[3] != a[3]);
            default : overflow = 1'b0;
        endcase
    end
    always @(*) begin
       result = 4'b0000;
       carry = 1'b0;
       case(op)
           3'b000 : {carry, result} = a+b; 
           3'b001 : {carry, result} = a + ((~b)+1'b1);
           3'b010 : result = a&b;
           3'b011 : result = a|b;
           3'b100 : result = a^b;
           3'b101 : result = ~a;
           3'b110 : result = a << 1;
           default : result = a >> 1;
       endcase
    end
endmodule
