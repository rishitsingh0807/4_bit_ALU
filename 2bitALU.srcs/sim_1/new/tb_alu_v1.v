`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2026 14:53:24
// Design Name: 
// Module Name: tb_alu_v1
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


module tb_alu_v1;
    reg [3:0] a;
    reg [3:0] b;
    reg op;
    wire [3:0] result;
    wire carry;
    alu_v1 dut( 
       .a(a),
       .b(b),
       .op(op),
       .result(result),
       .carry(carry)
    );
    initial begin
        $monitor("t = %0t, op = %b, a = %d, b = %d --> result = %d, carry = %b", $time, op, a, b, result, carry);
        op = 1; a = 4'd12; b = 4'd10; #10;   // AND with a non-zero answer
        op = 0; a = 4'd15; b = 4'd1;  #10;   // add that overflows
        op = 1; a = 4'd15; b = 4'd15; #10;   // carry must be 0 for AND
        $finish;
    end    
endmodule
