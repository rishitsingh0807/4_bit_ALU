`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 14:50:10
// Design Name: 
// Module Name: tb_alu_v3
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


module tb_alu_v3;
    reg  [3:0] a, b;
    reg  [2:0] op;
    wire [3:0] result;
    wire       carry;

    alu_v3 dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .carry(carry)
    );

    initial begin
        $monitor("t=%0t op=%b a=%b b=%b -> result=%b carry=%b",
                 $time, op, a, b, result, carry);

        op = 3'b000; a = 4'd6;    b = 4'd3;    #10;  // 6 + 3
        op = 3'b000; a = 4'd9;    b = 4'd8;    #10;  // 9 + 8, overflows
        op = 3'b001; a = 4'd7;    b = 4'd2;    #10;  // 7 - 2
        op = 3'b001; a = 4'd2;    b = 4'd7;    #10;  // 2 - 7, borrows
        op = 3'b010; a = 4'b1100; b = 4'b1010; #10;  // AND
        op = 3'b011; a = 4'b1100; b = 4'b1010; #10;  // OR
        op = 3'b100; a = 4'b1100; b = 4'b1010; #10;  // XOR
        op = 3'b101; a = 4'b1100; b = 4'b1010; #10;  // NOT a
        op = 3'b110; a = 4'b1011; b = 4'b0000; #10;  // shift left
        op = 3'b111; a = 4'b1011; b = 4'b0000; #10;  // shift right
        $finish;
    end
endmodule
