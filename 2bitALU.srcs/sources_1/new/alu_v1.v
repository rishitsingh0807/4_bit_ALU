`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2026 14:43:22
// Design Name: 
// Module Name: alu_v1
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


module alu_v1(
    input [3:0] a,
    input [3:0] b,
    input op,
    output [4:0] result,
    output carry
    );
    wire [4:0] sum;
    assign sum = a+b;
    assign result = op?(a&b):sum[3:0];
    assign carry = op? 0: sum[4];
endmodule
