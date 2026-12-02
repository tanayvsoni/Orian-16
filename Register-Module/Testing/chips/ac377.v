`include "ac_timing.vh"
// 74AC377: eight D flip-flops with a shared clock and an active-low clock enable. No reset.
// Pins: 1 = /E, 11 = CP, 10 = GND, 20 = VCC. D0..D7 = 3,4,7,8,13,14,17,18. Q0..Q7 = 2,5,6,9,12,15,16,19.
// Setup, hold and clock pulse width are checked against the datasheet. A violation makes the outputs unknown.
module ac377 #(parameter real LOAD = 0.0) (
  input p1, output p2, input p3, input p4, output p5, output p6, input p7, input p8, output p9, input p10,
  input p11, output p12, input p13, input p14, output p15, output p16, input p17, input p18, output p19, input p20);
  wire [7:0] d = {p18, p17, p14, p13, p8, p7, p4, p3};
  wire [7:0] q;
  assign {p19, p16, p15, p12, p9, p6, p5, p2} = q;
  wire en_n = p1, cp = p11;
  wire powered = (p20 === 1'b1) && (p10 === 1'b0);

  reg  [7:0] q_tgt;
  reg        loaded;             // did the last clock edge load?
  realtime   t_d [0:7];
  realtime   t_e, t_rise, t_fall;
  integer    n_viol, i;
  real       min_su_d, min_h_d, min_su_e, min_h_e;
  reg        e_bad;
  initial begin
    q_tgt = 8'bx; loaded = 0; n_viol = 0; t_e = -1000; t_rise = -1000; t_fall = -1000;
    for (i = 0; i < 8; i = i + 1) t_d[i] = -1000;
    min_su_d = 1e9; min_h_d = 1e9; min_su_e = 1e9; min_h_e = 1e9;
  end

  task viol(input [8*24:1] what, input real amount);
    begin
      n_viol = n_viol + 1;
      if (n_viol <= 3) $display("    TIMING VIOLATION %m: %0s by %0.2f ns at %0.2f ns", what, amount, $realtime);
    end
  endtask

  always @(cp) begin
    if (cp === 1'b1) begin
      if ($realtime - t_fall < `T377_W && t_fall > 0) viol("clock low pulse short", `T377_W - ($realtime - t_fall));
      t_rise = $realtime;
      e_bad = 0;
      if ($realtime - t_e - `T377_SU_E < min_su_e) min_su_e = $realtime - t_e - `T377_SU_E;
      if ($realtime - t_e < `T377_SU_E) begin e_bad = 1; viol("enable setup", `T377_SU_E - ($realtime - t_e)); end
      if (!powered) begin q_tgt = 8'bx; loaded = 0; end
      else if (en_n === 1'b1 && !e_bad) loaded = 0;
      else if (en_n === 1'b0 && !e_bad) begin
        loaded = 1;
        for (i = 0; i < 8; i = i + 1) begin
          if ($realtime - t_d[i] - `T377_SU_D < min_su_d) min_su_d = $realtime - t_d[i] - `T377_SU_D;
          if ($realtime - t_d[i] < `T377_SU_D) begin
            viol("data setup", `T377_SU_D - ($realtime - t_d[i]));
            q_tgt[i] = 1'bx;
          end else q_tgt[i] = d[i];
        end
      end else begin
        // enable unknown or changed too late: the register may or may not have loaded
        loaded = 1;
        for (i = 0; i < 8; i = i + 1) if (d[i] !== q_tgt[i]) q_tgt[i] = 1'bx;
      end
    end else if (cp === 1'b0) begin
      if ($realtime - t_rise < `T377_W && t_rise > 0) viol("clock high pulse short", `T377_W - ($realtime - t_rise));
      t_fall = $realtime;
    end else begin
      q_tgt = 8'bx;
    end
  end

  always @(en_n) begin
    if (t_rise > 0) begin
      if ($realtime - t_rise - `T377_H_E < min_h_e) min_h_e = $realtime - t_rise - `T377_H_E;
      if ($realtime - t_rise < `T377_H_E) begin viol("enable hold", `T377_H_E - ($realtime - t_rise)); q_tgt = 8'bx; end
    end
    t_e = $realtime;
  end

  genvar g;
  generate for (g = 0; g < 8; g = g + 1) begin : gb
    always @(d[g]) begin
      if (loaded && t_rise > 0) begin
        if ($realtime - t_rise - `T377_H_D < min_h_d) min_h_d = $realtime - t_rise - `T377_H_D;
        if ($realtime - t_rise < `T377_H_D) begin viol("data hold", `T377_H_D - ($realtime - t_rise)); q_tgt[g] = 1'bx; end
      end
      t_d[g] = $realtime;
    end
    ac_drv #(.TPLH(`T377_PLH + LOAD), .TPHL(`T377_PHL + LOAD)) drv (.tgt(q_tgt[g]), .out(q[g]));
  end endgenerate
endmodule
