`uvm_analysis_imp_decl(_act)
`uvm_analysis_imp_decl(_exp)

class calculator_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(calculator_scoreboard)
  
  uvm_analysis_imp_act #(calculator_seq_item, calculator_scoreboard) item_actual;
  uvm_analysis_imp_exp #(calculator_seq_item, calculator_scoreboard) item_expected;

  calculator_seq_item exp_q[$];

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    item_actual = new("item_actual", this);
    item_expected = new("item_expected", this);
  endfunction

  function void write_exp(calculator_seq_item t);
    calculator_seq_item e;
    $cast(e, t.clone());
    case (t.operator)
      PLUS:     e.result = t.operand1 + t.operand2;
      MINUS:    e.result = t.operand1 - t.operand2;
      MULT:     e.result = t.operand1 * t.operand2;
      SEPERATE: e.result = (t.operand2 != 0) ? (t.operand1 / t.operand2) : 0;
    endcase
    exp_q.push_back(e);
  endfunction

  function void write_act(calculator_seq_item t);
    if (exp_q.size() > 0) begin
      calculator_seq_item e = exp_q.pop_front();
      if (t.result === e.result)
        `uvm_info("PASS", $sformatf("Match! %0d %s %0d = %0d", t.operand1, t.operator.name(), t.operand2, t.result), UVM_LOW)
      else
        `uvm_error("FAIL", $sformatf("Mismatch! Exp: %0d, Act: %0d", e.result, t.result))
    end
  endfunction
endclass