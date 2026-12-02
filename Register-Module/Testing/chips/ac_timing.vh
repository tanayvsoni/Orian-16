// Delay corner selection and datasheet numbers (VCC = 5.0 V +/- 0.5 V, CL = 50 pF).
// MIN and MAX are the guaranteed limits over -40 to +85 C. TYP is the +25 C typical value.
// Compile with -DCORNER_MIN or -DCORNER_MAX; the default is typical.
`timescale 1ns/1ps
`ifdef CORNER_MIN
  `define C(mn,ty,mx) (mn)
  `define CORNER_NAME "MIN"
`elsif CORNER_MAX
  `define C(mn,ty,mx) (mx)
  `define CORNER_NAME "MAX"
`else
  `define C(mn,ty,mx) (ty)
  `define CORNER_NAME "TYP"
`endif

// ---- 74AC377 (onsemi/Fairchild 74AC377): clock to Q, and the guaranteed input requirements
`define T377_PLH   `C(1.5, 6.0, 10.0)
`define T377_PHL   `C(1.5, 6.5, 11.0)
`define T377_SU_D  4.5
`define T377_H_D   1.0
`define T377_SU_E  4.5
`define T377_H_E   1.0
`define T377_W     4.5

// ---- MC74AC245 (onsemi): data, output enable, output disable
`define T245_PLH   `C(1.0, 3.5, 7.0)
`define T245_PHL   `C(1.0, 3.5, 7.0)
`define T245_PZH   `C(1.0, 5.0, 9.0)
`define T245_PZL   `C(1.0, 5.5, 9.5)
`define T245_PHZ   `C(1.0, 5.5, 10.0)
`define T245_PLZ   `C(1.0, 5.5, 10.0)

// ---- 74AC138 (onsemi/Fairchild 74AC138): address, active-low enables, active-high enable
`define T138_A_PLH   `C(1.5, 6.5, 10.5)
`define T138_A_PHL   `C(1.5, 6.0, 10.5)
`define T138_EL_PLH  `C(1.5, 8.0, 12.0)
`define T138_EL_PHL  `C(1.5, 7.0, 10.5)
`define T138_EH_PLH  `C(1.5, 8.0, 12.5)
`define T138_EH_PHL  `C(1.0, 6.0, 9.5)

// ---- Estimates, not datasheet values
// Extra delay on the A and B bus drivers because each bus line carries far more than 50 pF
// (8 buffer outputs at about 15 pF each, plus track and connector).
`define BUS_LOAD_EXTRA  `C(0.5, 2.0, 3.0)
// Delay through a clock series resistor, if a board has one (the register module no longer does).
`define T_RSERIES       `C(0.3, 0.5, 1.0)
