# SystemVerilog Calculator Verification Environment

A comprehensive UVM-based verification environment for a simple 32-bit calculator design, demonstrating industry-standard verification methodologies and best practices.

## 📋 Overview

This project implements a complete UVM testbench for verifying a calculator module that supports four basic arithmetic operations: addition, subtraction, multiplication, and division. The verification environment follows UVM guidelines and includes all necessary components for robust verification.

## 🎯 Features

- **Full UVM Architecture**: Complete implementation with agent, driver, monitor, sequencer, and scoreboard
- **Arithmetic Operations**: 
  - Addition (`00`)
  - Subtraction (`01`)
  - Multiplication (`10`)
  - Division (`11`)
- **32-bit Operations**: Supports 32-bit operands and results
- **Randomized Testing**: Includes random test generation for comprehensive coverage
- **Self-Checking**: Automated scoreboard for result verification

## 📁 Project Structure

```
Calculator_Verification/
├── design.sv                      # DUT - Calculator module
├── testbench.sv                   # Top-level testbench
├── tb_defines.sv                  # Type definitions and constants
├── calculator_if.sv               # Interface definition
├── calculator_seq_item.sv         # Transaction/sequence item
├── calculator_sequence.sv         # Sequence definitions
├── calculator_sequencer.sv        # UVM sequencer
├── calculator_driver.sv           # Driver component
├── calculator_monitor.sv          # Monitor component
├── calculator_scoreboard.sv       # Scoreboard for checking
├── calculator_agent.sv            # UVM agent wrapper
├── calculator_env.sv              # UVM environment
├── calculator_base_test.sv        # Base test class
└── calculator_random_test.sv      # Random test implementation
```

## 🏗️ Architecture

### UVM Component Hierarchy

```
calculator_random_test (extends calculator_base_test)
    └── calculator_env
        ├── calculator_agent
        │   ├── calculator_sequencer
        │   ├── calculator_driver
        │   └── calculator_monitor
        └── calculator_scoreboard
```

### Design Under Test (DUT)

The calculator module features:
- **Clock Domain**: Synchronous design with positive edge clock
- **Reset**: Active reset signal
- **Valid Signal**: Enables operation when high
- **Operator**: 2-bit operator selection
- **Operands**: Two 32-bit input operands
- **Result**: 32-bit output result

## 🚀 Getting Started

### Prerequisites

- SystemVerilog simulator (e.g., ModelSim, QuestaSim, VCS, Xcelium)
- UVM library (1.2 or later)

### Running the Simulation

#### With QuestaSim/ModelSim:
```bash
# Compile
vlog -sv +incdir+$UVM_HOME/src $UVM_HOME/src/uvm_pkg.sv
vlog -sv +incdir+. design.sv testbench.sv

# Simulate
vsim -c tb_top -do "run -all; quit"
```

#### With VCS:
```bash
vcs -sverilog -ntb_opts uvm-1.2 \
    +incdir+. \
    design.sv testbench.sv \
    -R
```

#### With Xcelium:
```bash
xrun -uvm \
     +incdir+. \
     design.sv testbench.sv
```

## 🧪 Test Cases

### calculator_base_test
Base test class that sets up the environment and provides common test functionality.

### calculator_random_test
Generates random transactions to thoroughly test all calculator operations with various operand combinations.

## 📊 Verification Methodology

1. **Sequence Items**: Define calculator transactions (operator, operands)
2. **Sequences**: Generate stimulus patterns
3. **Driver**: Drives transactions to the DUT interface
4. **Monitor**: Observes DUT outputs
5. **Scoreboard**: Compares expected vs. actual results

## 🔧 Customization

### Adding New Tests

Create a new test by extending `calculator_base_test`:

```systemverilog
class my_custom_test extends calculator_base_test;
  `uvm_component_utils(my_custom_test)
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  task run_phase(uvm_phase phase);
    // Your custom test logic
  endtask
endclass
```

### Modifying Operation Types

Edit `tb_defines.sv` to add or modify operator types:

```systemverilog
typedef enum logic [1:0] {
  PLUS     = 2'b00,
  MINUS    = 2'b01,
  MULT     = 2'b10,
  SEPARATE = 2'b11
} dtype_t;
```

## 📈 Coverage Goals

- **Functional Coverage**: All operations with corner cases
- **Code Coverage**: 100% line and branch coverage
- **Cross Coverage**: Operand value ranges × operation types

## 🐛 Known Limitations

- Division by zero handling (if not implemented in DUT)
- Overflow/underflow conditions (implementation dependent)
- Timing verification for pipelined operations

## 🤝 Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📝 License

This project is provided as-is for educational and professional purposes.

## 👤 Author

Verification Engineer | SystemVerilog & UVM Specialist

## 📚 References

- [UVM 1.2 User Guide](https://www.accellera.org/downloads/standards/uvm)
- [SystemVerilog IEEE 1800-2017](https://ieeexplore.ieee.org/document/8299595)
- [Verification Academy](https://verificationacademy.com/)

---

**⭐ If you find this project useful, please consider giving it a star!**
