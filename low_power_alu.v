`timescale 1ns/1ps

module low_power_alu(
    input clk,
    input enable,
    input [7:0] A,
    input [7:0] B,
    input [2:0] ALU_Sel,
    output reg [7:0] ALU_Out
);

always @(posedge clk)
begin

if(enable)
begin

case(ALU_Sel)

3'b000: ALU_Out <= A + B;      // ADD
3'b001: ALU_Out <= A - B;      // SUB
3'b010: ALU_Out <= A & B;      // AND
3'b011: ALU_Out <= A | B;      // OR
3'b100: ALU_Out <= A ^ B;      // XOR
3'b101: ALU_Out <= A << 1;     // SHIFT LEFT
3'b110: ALU_Out <= A >> 1;     // SHIFT RIGHT
3'b111: ALU_Out <= ~A;         // NOT

default: ALU_Out <= 8'b00000000;

endcase

end

end

endmodule
