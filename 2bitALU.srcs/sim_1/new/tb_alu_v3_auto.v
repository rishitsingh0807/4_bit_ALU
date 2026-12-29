`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 15:16:34
// Design Name: 
// Module Name: tb_alu_v3_auto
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


module tb_alu_v3_auto;
    reg  [3:0] a, b;
    reg  [2:0] op;
    wire [3:0] result;
    wire       carry;
    wire zero;
    reg [4:0] expected;
    integer i, errors;
    wire overflow;
    integer true_ans;
    reg exp_ovf;

    alu_v3 dut (.a(a), .b(b), .op(op), .result(result), .carry(carry), .zero(zero), .overflow(overflow));

    initial begin
        errors = 0;

        for (i = 0; i < 2048; i = i + 1) begin
            {op, a, b} = i;
            #1;

            case (op)
                3'b000: expected = a + b;
                3'b001: expected = a - b;
                3'b010: expected = {1'b0, a & b};
                3'b011: expected = {1'b0, a | b};
                3'b100: expected = {1'b0, a ^ b};
                3'b101: expected = {1'b0, ~a};
                3'b110: expected = {1'b0, a[2:0], 1'b0};
                3'b111: expected = {2'b00, a[3:1]};
            endcase

            if ({carry, result} !== expected) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("FAIL op=%b a=%d b=%d got=%b expected=%b",
                             op, a, b, {carry, result}, expected);
            end
            if (zero !== (expected[3:0] == 4'b0000)) begin
                errors = errors + 1;
                $display("ZERO FAIL op=%b a=%d b=%d zero=%b", op, a, b, zero);
            end
            case (op)
                3'b000:  true_ans = $signed(a) + $signed(b);
                3'b001:  true_ans = $signed(a) - $signed(b);
                default: true_ans = 0;
            endcase
            exp_ovf = (true_ans > 7) || (true_ans < -8);
            if (overflow !== exp_ovf) begin
                errors = errors + 1;
                $display("OVF FAIL op=%b a=%d b=%d ovf=%b", op, $signed(a), $signed(b), overflow);
            end
        end

        if (errors == 0) $display("ALL 2048 TESTS PASSED");
        else             $display("%0d TESTS FAILED", errors);
        $finish;
    end
endmodule
