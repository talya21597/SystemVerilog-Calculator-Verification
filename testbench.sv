`include "uvm_macros.svh"
import uvm_pkg::*;

`include "tb_defines.sv"
`include "calculator_if.sv"
`include "calculator_seq_item.sv"
`include "calculator_sequence.sv"
`include "calculator_sequencer.sv"
`include "calculator_driver.sv"
`include "calculator_monitor.sv"
`include "calculator_scoreboard.sv"
`include "calculator_agent.sv"
`include "calculator_env.sv"
`include "calculator_base_test.sv"
`include "calculator_random_test.sv"

module tb_top;
  bit clk;
  bit reset;

  always #5 clk = ~clk;

  calculator_if cif(clk, reset);

  calculator DUT (
    .clk      (cif.clk),
    .rst      (cif.reset),
    .valid    (cif.valid),
    .operator (cif.operator),
    .operand1 (cif.operand1),
    .operand2 (cif.operand2),
    .result   (cif.result)
  );

  initial begin
    reset = 1;
    #20 reset = 0;
  end

  initial begin
    uvm_config_db#(virtual calculator_if)::set(null, "*", "vif", cif);
    run_test("calculator_random_test");
  end
endmodule