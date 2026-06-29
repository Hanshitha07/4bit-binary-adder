`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.06.2026 19:37:24
// Design Name: 
// Module Name: binary_adder_tb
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

module tb_binary_parallel_adder;

    // Declare testbench signals as reg (we drive them)
    reg [3:0] A;
    reg [3:0] B;
    reg        Cin;

    // Declare output signals as wire (DUT drives them)
    wire [3:0] Sum;
    wire       Cout;

    // Instantiate the Device Under Test (DUT)
    binary_parallel_adder DUT (
        .A(A), .B(B), .Cin(Cin),
        .Sum(Sum), .Cout(Cout)
    );

    initial begin
        // Test 1: 0 + 0 = 0
        A = 4'b0000; B = 4'b0000; Cin = 0;
        #10;
        // Expected: Sum=0000, Cout=0

        // Test 2: 3 + 5 = 8
        A = 4'b0011; B = 4'b0101; Cin = 0;
        #10;
        // Expected: Sum=1000, Cout=0

        // Test 3: 7 + 1 = 8
        A = 4'b0111; B = 4'b0001; Cin = 0;
        #10;
        // Expected: Sum=1000, Cout=0

        // Test 4: 15 + 1 = 16 (overflow!)
        A = 4'b1111; B = 4'b0001; Cin = 0;
        #10;
        // Expected: Sum=0000, Cout=1 (carry out!)

        // Test 5: with Cin=1
        A = 4'b0001; B = 4'b0001; Cin = 1;
        #10;
        // Expected: Sum=0011, Cout=0

        $finish;  // End simulation
    end

    // Optional: display results in console
    initial begin
        $monitor("t=%0t A=%b B=%b Cin=%b | Sum=%b Cout=%b",
                  $time, A, B, Cin, Sum, Cout);
    end

endmodule
