class calculator_sequencer extends uvm_sequencer #(calculator_seq_item);
  `uvm_component_utils(calculator_sequencer)

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
endclass