`include "ac_timing.vh"
// One output pin. "tgt" is the value the logic wants (0, 1, x or z); "out" follows after the right delay.
// If the target changes again before a pending change has appeared, the newest change wins.
module ac_drv #(parameter real TPLH = 1, TPHL = 1, TPZH = 1, TPZL = 1, TPHZ = 1, TPLZ = 1) (input tgt, output out);
  reg o, v_n, prev;
  integer id, tag_n;
  real dly;
  initial begin o = 1'bx; prev = 1'bx; id = 0; tag_n = 0; end
  function real mx(input real a, input real b); mx = (a > b) ? a : b; endfunction
  always @(tgt) begin
    if (tgt === 1'bz)       dly = (prev === 1'b1) ? TPHZ : (prev === 1'b0) ? TPLZ : mx(TPHZ, TPLZ);
    else if (prev === 1'bz) dly = (tgt === 1'b1) ? TPZH : (tgt === 1'b0) ? TPZL : mx(TPZH, TPZL);
    else                    dly = (tgt === 1'b1) ? TPLH : (tgt === 1'b0) ? TPHL : mx(TPLH, TPHL);
    prev = tgt;
    id = id + 1;
    v_n   <= #(dly) tgt;
    tag_n <= #(dly) id;
  end
  always @(tag_n) if (tag_n == id) o = v_n;
  assign out = o;
endmodule
