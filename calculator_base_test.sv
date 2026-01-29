class calculator_base_test extends uvm_test;
  `uvm_component_utils(calculator_base_test)
  calculator_env env;

  function new(string name="calculator_base_test", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = calculator_env::type_id::create("env", this);
  endfunction
endclass