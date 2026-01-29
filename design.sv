//Design for calculator - Put this code in right side of the project, in "design.sv" file

module calculator(
  input            clk,
  input            rst,
  input            valid,
  input [1:0]      operator,
  input [31:0]    operand1, operand2,
  output [31:0] result
);
  reg   [31:0] result;
  
  always @ (posedge clk)    
   	 begin
       if(valid) begin
         @ (negedge clk) 
      	 case (operator)
        	'b00:begin
        	  result <= operand1 + operand2;
        	end
        	'b01: begin
       	    	  result <= operand1 - operand2;
        	end
        	'b10: begin
         			  result <= operand1 * operand2;
        	end
        	'b11: begin
          			  result <= operand1 / operand2;
        	end
        endcase
       end
    end
endmodule: calculator
