`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/18/2025 04:39:55 PM
// Design Name: 
// Module Name: alu_tb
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


module alu_tb;

    reg  [7:0] alu_in_A;
    reg  [7:0] alu_in_B;
    reg  [3:0] op;
    wire [3:0] status_out;
    wire [7:0] alu_out;
    
    integer i;
    
    
    ALU alu(
        .alu_in_A(alu_in_A),
        .alu_in_B(alu_in_B),
        .alu_op(op),
        .status_out(status_out),
        .alu_out(alu_out)
        );
        
    initial begin
        alu_in_A = 8'b10110100;
        alu_in_B = 8'b00000101;
        
        for (i = 0; i < 16; i = i + 1) begin
        op = i[3:0];
        #5;
        $display("alu_out: %b status_out: %b", alu_out, status_out);
        end
        
    $finish;
    end
    

endmodule
