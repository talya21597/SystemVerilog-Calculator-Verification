class calculator_sequence extends uvm_sequence #(calculator_seq_item);
  `uvm_object_utils(calculator_sequence)
  
  dtype_t operator;

  function new(string name="calculator_sequence");
    super.new(name);
  endfunction

  task body();
    `uvm_do_with(req, { req.operator == local::operator; })
  endtask
endclass