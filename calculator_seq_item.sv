class calculator_seq_item extends uvm_sequence_item;
  rand dtype_t    operator;
  rand bit [31:0] operand1;
  rand bit [31:0] operand2;
       bit [31:0] result;

  `uvm_object_utils_begin(calculator_seq_item)
    `uvm_field_enum(dtype_t, operator, UVM_ALL_ON)
    `uvm_field_int(operand1, UVM_ALL_ON)
    `uvm_field_int(operand2, UVM_ALL_ON)
    `uvm_field_int(result,   UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name="calculator_seq_item");
    super.new(name);
  endfunction

  constraint c1 {
    operator == MINUS    -> operand1 >= operand2;
    operator == SEPERATE -> operand2 != 0;
    operator == PLUS    -> operand1 + operand2 <= 'hffff_ffff;
    operator == MULT    -> operand1 * operand2 <= 'hffff_ffff;
  }
endclass 