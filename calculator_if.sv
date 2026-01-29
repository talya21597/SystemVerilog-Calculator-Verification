interface calculator_if(input logic clk, reset);
  logic        valid;
  logic [1:0]  operator;
  logic [31:0] operand1;
  logic [31:0] operand2;
  logic [31:0] result;
endinterface