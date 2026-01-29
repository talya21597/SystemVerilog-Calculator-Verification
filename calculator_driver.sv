class calculator_driver extends uvm_driver #(calculator_seq_item);
  `uvm_component_utils(calculator_driver)
  virtual calculator_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    if(!uvm_config_db#(virtual calculator_if)::get(this, "", "vif", vif))
      `uvm_fatal("DRV", "No VIF found")
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(req);
      @(posedge vif.clk);
      vif.valid    <= 1;
      vif.operator <= req.operator;
      vif.operand1 <= req.operand1;
      vif.operand2 <= req.operand2;
      
      repeat(2) @(posedge vif.clk);
      vif.valid    <= 0;
      seq_item_port.item_done();
    end
  endtask
endclass