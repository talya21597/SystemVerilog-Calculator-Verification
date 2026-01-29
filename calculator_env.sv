class calculator_env extends uvm_env;
  `uvm_component_utils(calculator_env)
  calculator_agent      calculator_agnt;
  calculator_scoreboard calculator_sb;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    calculator_agnt = calculator_agent::type_id::create("calculator_agnt", this);
    calculator_sb   = calculator_scoreboard::type_id::create("calculator_sb", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    calculator_agnt.monitor.item_collected_port.connect(calculator_sb.item_actual);
  endfunction
endclass