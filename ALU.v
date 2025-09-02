`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/16/2025 07:40:43 PM
// Design Name: 
// Module Name: ALU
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


module ALU
    (
    input [7:0]      alu_in_A,
    input [7:0]      alu_in_B,
    input [3:0]      alu_op,
    output [7:0]     alu_out,
    output [3:0]     status_out    // output = [OVERFLOW,ZERO,CARRY,NEGATIVE]
    );
    
    localparam [3:0] ADD     = 4'b0000,
                     SUB     = 4'b0001,
                     MUL     = 4'b0010,
                     DIV     = 4'b0011,
                     L_SHIFT = 4'b0100,
                     R_SHIFT = 4'b0101,
                     L_ROT   = 4'b0110,
                     R_ROT   = 4'b0111,
                     AND     = 4'b1000,
                     OR      = 4'b1001,
                     NAND    = 4'b1010,
                     NOR     = 4'b1011,
                     XOR     = 4'b1100,
                     XNOR    = 4'b1101,
                     GREATER = 4'b1110,
                     EQUAL   = 4'b1111;
                     
    reg [7:0] alu_result;         // Store result
    reg [8:0] temp;               // Check carry and negative
    reg [3:0] flags = 4'b0000;    // Track flags 
               
    // Register logic
    always @(*) begin
        case (alu_op)
            ADD: begin
               temp = {1'b0,alu_in_A} + {1'b0,alu_in_B};
               alu_result = temp[7:0];
               flags[1] = temp[8];
            end
            
            SUB: begin
               temp = {1'b0,alu_in_A} - {1'b0,alu_in_B};
               alu_result = temp[7:0];
               flags[0] = temp[8];
            end
            
            MUL:
               alu_result = alu_in_A * alu_in_B;
               
            DIV:
               alu_result = alu_in_A / alu_in_B;
             
            L_SHIFT:
               alu_result = alu_in_A << alu_in_B;
             
            R_SHIFT:
               alu_result = alu_in_A >> alu_in_B;
                
            L_ROT:
               alu_result = (alu_in_A << alu_in_B) | (alu_in_A >> (8 - alu_in_B));
             
            R_ROT:
               alu_result = (alu_in_A >> alu_in_B) | (alu_in_A << (8 - alu_in_B));
             
            AND:
               alu_result = alu_in_A & alu_in_B;
                
            OR:
               alu_result = alu_in_A | alu_in_B;
                
            NAND:
               alu_result = ~(alu_in_A & alu_in_B);
                
            NOR:
               alu_result = ~(alu_in_A | alu_in_B);
                
            XOR:
               alu_result = alu_in_A ^ alu_in_B;
                
            XNOR:
               alu_result = ~(alu_in_A ^ alu_in_B);
                
            GREATER:
               alu_result = (alu_in_A > alu_in_B)? 1'b1: 1'b0;
                
            EQUAL:
               alu_result = (alu_in_A == alu_in_B)? 1'b1: 1'b0;
        endcase
        
        flags[2] = (alu_result == 0)? 1'b1: 1'b0;   // Zero check
    end
    
    // Output Logic
    assign status_out = flags;
    assign alu_out = alu_result;
    
endmodule
