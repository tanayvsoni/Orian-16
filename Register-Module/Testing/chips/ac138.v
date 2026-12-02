`include "ac_timing.vh"
// 74AC138: 3-to-8 decoder with active-low outputs.
// Pins: 1,2,3 = A0,A1,A2. 4,5 = /E1,/E2. 6 = E3. Outputs /O0../O7 = 15,14,13,12,11,10,9,7. 8 = GND, 16 = VCC.
module ac138 #(parameter real LOAD = 0.0) (
  input p1, input p2, input p3, input p4, input p5, input p6, output p7, input p8,
  output p9, output p10, output p11, output p12, output p13, output p14, output p15, input p16);
  wire [2:0] a = {p3, p2, p1};
  wire e1 = p4, e2 = p5, e3 = p6;
  wire powered = (p16 === 1'b1) && (p8 === 1'b0);
  reg  [7:0] o, tgt, v_n;
  integer    id [0:7];
  integer    tag_n [0:7];
  assign {p7, p9, p10, p11, p12, p13, p14, p15} = o;
  reg  [2:0] pa; reg pe1, pe2, pe3;
  reg        en; reg [7:0] nw;
  real       dr, df, dly;
  integer    k;
  initial begin o = 8'bx; tgt = 8'bx; pa = 3'bx; pe1 = 1'bx; pe2 = 1'bx; pe3 = 1'bx;
    for (k = 0; k < 8; k = k + 1) begin id[k] = 0; tag_n[k] = 0; end end
  always @(a or e1 or e2 or e3 or powered) begin
    // slowest path among the inputs that changed
    dr = 0; df = 0;
    if (a !== pa)                 begin if (`T138_A_PLH  > dr) dr = `T138_A_PLH;  if (`T138_A_PHL  > df) df = `T138_A_PHL;  end
    if (e1 !== pe1 || e2 !== pe2) begin if (`T138_EL_PLH > dr) dr = `T138_EL_PLH; if (`T138_EL_PHL > df) df = `T138_EL_PHL; end
    if (e3 !== pe3)               begin if (`T138_EH_PLH > dr) dr = `T138_EH_PLH; if (`T138_EH_PHL > df) df = `T138_EH_PHL; end
    if (dr == 0) begin dr = `T138_A_PLH; df = `T138_A_PHL; end
    pa = a; pe1 = e1; pe2 = e2; pe3 = e3;
    if (!powered) nw = 8'bx;
    else if (e1 === 1'b1 || e2 === 1'b1 || e3 === 1'b0) nw = 8'hFF;
    else if (e1 === 1'b0 && e2 === 1'b0 && e3 === 1'b1) begin
      if (^a === 1'bx) nw = 8'bx; else begin nw = 8'hFF; nw[a] = 1'b0; end
    end else nw = 8'bx;
    for (k = 0; k < 8; k = k + 1) if (nw[k] !== tgt[k]) begin
      dly = ((nw[k] === 1'b1) ? dr : (nw[k] === 1'b0) ? df : ((dr > df) ? dr : df)) + LOAD;
      tgt[k] = nw[k];
      id[k] = id[k] + 1;
      v_n[k]   <= #(dly) nw[k];
      tag_n[k] <= #(dly) id[k];
    end
  end
  genvar g;
  generate for (g = 0; g < 8; g = g + 1) begin : gb
    always @(tag_n[g]) if (tag_n[g] == id[g]) o[g] = v_n[g];
  end endgenerate
endmodule
