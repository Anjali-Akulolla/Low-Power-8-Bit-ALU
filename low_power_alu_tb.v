`timescale 1ns/1ps

module low_power_alu_tb;

reg clk;
reg enable;

reg [7:0] A;
reg [7:0] B;
reg [2:0] ALU_Sel;

wire [7:0] ALU_Out;

low_power_alu uut(
clk,
enable,
A,
B,
ALU_Sel,
ALU_Out
);


// Clock

initial
begin
clk = 0;
forever #5 clk = ~clk;
end


initial
begin

enable = 1;

A = 8'd10;
B = 8'd5;

ALU_Sel = 3'b000; // ADD
#10

ALU_Sel = 3'b001; // SUB
#10

ALU_Sel = 3'b010; // AND
#10

ALU_Sel = 3'b011; // OR
#10

ALU_Sel = 3'b100; // XOR
#10

ALU_Sel = 3'b101; // SHIFT LEFT
#10

ALU_Sel = 3'b110; // SHIFT RIGHT
#10

ALU_Sel = 3'b111; // NOT
#10

#50 $finish;

end


initial
begin
$dumpfile("alu.vcd");
$dumpvars(0,low_power_alu_tb);
end

endmodule
