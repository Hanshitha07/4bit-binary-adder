`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.06.2026 19:35:43
// Design Name: 
// Module Name: binary_adder-4bit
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


module binary_parallel_adder (
    input  [3:0] A,    // 4-bit input A
    input  [3:0] B,    // 4-bit input B
    input        Cin,  // Initial carry-in (usually 0)
    output [3:0] Sum,  // 4-bit sum output
    output       Cout  // Final carry-out
);

    wire c1, c2, c3;  // Internal carry wires between stages

    // Stage 0: Least Significant Bit
    full_adder FA0 (.A(A[0]), .B(B[0]), .Cin(Cin),  .Sum(Sum[0]), .Cout(c1));

    // Stage 1
    full_adder FA1 (.A(A[1]), .B(B[1]), .Cin(c1),  .Sum(Sum[1]), .Cout(c2));

    // Stage 2
    full_adder FA2 (.A(A[2]), .B(B[2]), .Cin(c2),  .Sum(Sum[2]), .Cout(c3));

    // Stage 3: Most Significant Bit
    full_adder FA3 (.A(A[3]), .B(B[3]), .Cin(c3),  .Sum(Sum[3]), .Cout(Cout));

endmodule
