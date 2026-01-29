class calculator_monitor extends uvm_monitor;
  `uvm_component_utils(calculator_monitor)
  virtual calculator_if vif;
  uvm_analysis_port #(calculator_seq_item) item_collected_port;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    item_collected_port = new("item_collected_port", this);
  endfunction

  function void build_phase(uvm_phase phase);
    uvm_config_db#(virtual calculator_if)::get(this, "", "vif", vif);
  endfunction

  task run_phase(uvm_phase phase);
    calculator_seq_item item;
    forever begin
      @(posedge vif.clk);
      if (vif.valid) begin
        @(negedge vif.clk);
        #1; // יציבות
        item = calculator_seq_item::type_id::create("item");
        item.operator = dtype_t'(vif.operator);
        item.operand1 = vif.operand1;
        item.operand2 = vif.operand2;
        item.result   = vif.result;
        item_collected_port.write(item);
      end
    end
  endtask
endclass