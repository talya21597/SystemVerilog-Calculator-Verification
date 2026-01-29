`ifndef TB_DEFINES_SV
`define TB_DEFINES_SV

typedef enum logic [1:0] {
  PLUS     = 2'b00,
  MINUS    = 2'b01,
  MULT     = 2'b10,
  SEPERATE = 2'b11
} dtype_t;

`endif