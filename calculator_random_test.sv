class calculator_random_test extends calculator_base_test;
  `uvm_component_utils(calculator_random_test)
  calculator_sequence rand_seq;
  uvm_analysis_port #(calculator_seq_item) item_expected;

  function new(string name="calculator_random_test", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    rand_seq = calculator_sequence::type_id::create("rand_seq");
    item_expected = new("item_expected", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    item_expected.connect(env.calculator_sb.item_expected);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    for (int i=0; i<4; i++) begin
      rand_seq.operator = dtype_t'(i);
      rand_seq.start(env.calculator_agnt.sequencer);
      // שלחי את אותו אובייקט ל-SB לחיזוי
      item_expected.write(rand_seq.req);
    end
    #100; // זמן המתנה לסיום כל הטרנזקציות
    phase.drop_objection(this);
  endtask
endclass