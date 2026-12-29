`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2026 22:50:51
// Design Name: 
// Module Name: alu_v2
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


module alu_v2(
    input [3:0] a,
    input [3:0] b,
    input [1:0] op,
    output [4:0] result,
    output carry
    );
    wire [4:0] sum;
    assign sum = a+b;
    assign result = (op == 2'b00)? sum : (op == 2'b01) ? (a&b) : (op == 2'b10) ? (a|b): (a^b);
    assign carry = (op == 2'b00)? sum[4] : 0;
endmodule
