class calculator_agent extends uvm_agent;
  `uvm_component_utils(calculator_agent)
  calculator_driver    driver;
  calculator_sequencer sequencer;
  calculator_monitor   monitor;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    monitor = calculator_monitor::type_id::create("monitor", this);
    if (get_is_active() == UVM_ACTIVE) begin
      driver    = calculator_driver::type_id::create("driver", this);
      sequencer = calculator_sequencer::type_id::create("sequencer", this);
    end
  endfunction

  function void connect_phase(uvm_phase phase);
    if (get_is_active() == UVM_ACTIVE)
      driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction
endclass