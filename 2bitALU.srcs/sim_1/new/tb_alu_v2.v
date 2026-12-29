`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2026 22:58:26
// Design Name: 
// Module Name: tb_alu_v2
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


module tb_alu_v2(

    );
    reg [3:0] a,b;
    reg [1:0] op;
    wire [3:0] result;
    wire carry;
    alu_v2 dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .carry(carry)
    );
    initial begin
        $monitor("t=%0t, a = %d, b = %d, op = %b, result = %d, carry = %b", $time, a, b, op, result, carry);
        op = 2'b00; a = 4'd12; b = 4'd10; #10; //add   
        op = 2'b01; a = 4'd15; b = 4'd1;  #10; //AND 
        op = 2'b10; a = 4'd15; b = 4'd7; #10; //OR
        op = 2'b11; a = 4'd6; b = 4'd7; #10; //XOR
        $finish;
    end
endmodule
