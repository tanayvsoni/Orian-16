`include "ac_timing.vh"
// 74AC245: eight two-way buffers with tri-state outputs.
// Pins: 1 = DIR (high: A drives B), 19 = /OE, 10 = GND, 20 = VCC. A0..A7 = 2..9. B0..B7 = 18..11.
module ac245 #(parameter real LOAD = 0.0) (
  input p1, inout p2, inout p3, inout p4, inout p5, inout p6, inout p7, inout p8, inout p9, input p10,
  inout p11, inout p12, inout p13, inout p14, inout p15, inout p16, inout p17, inout p18, input p19, input p20);
  wire [7:0] a = {p9, p8, p7, p6, p5, p4, p3, p2};
  wire [7:0] b = {p11, p12, p13, p14, p15, p16, p17, p18};
  wire [7:0] ao, bo;
  assign {p9, p8, p7, p6, p5, p4, p3, p2} = ao;
  assign {p11, p12, p13, p14, p15, p16, p17, p18} = bo;
  wire dir = p1, oe_n = p19;
  wire powered = (p20 === 1'b1) && (p10 === 1'b0);
  // which side drives: 1 = yes, 0 = no, x = unknown
  wire drive_b = !powered ? 1'bx : (oe_n === 1'b1) ? 1'b0 : (oe_n === 1'b0) ? ((dir === 1'b1) ? 1'b1 : (dir === 1'b0) ? 1'b0 : 1'bx) : 1'bx;
  wire drive_a = !powered ? 1'bx : (oe_n === 1'b1) ? 1'b0 : (oe_n === 1'b0) ? ((dir === 1'b0) ? 1'b1 : (dir === 1'b1) ? 1'b0 : 1'bx) : 1'bx;
  genvar g;
  generate for (g = 0; g < 8; g = g + 1) begin : gb
    wire tb = (drive_b === 1'b1) ? ((a[g] === 1'b0 || a[g] === 1'b1) ? a[g] : 1'bx) : (drive_b === 1'b0) ? 1'bz : 1'bx;
    wire ta = (drive_a === 1'b1) ? ((b[g] === 1'b0 || b[g] === 1'b1) ? b[g] : 1'bx) : (drive_a === 1'b0) ? 1'bz : 1'bx;
    ac_drv #(.TPLH(`T245_PLH + LOAD), .TPHL(`T245_PHL + LOAD), .TPZH(`T245_PZH + LOAD), .TPZL(`T245_PZL + LOAD),
             .TPHZ(`T245_PHZ), .TPLZ(`T245_PLZ)) db (.tgt(tb), .out(bo[g]));
    ac_drv #(.TPLH(`T245_PLH + LOAD), .TPHL(`T245_PHL + LOAD), .TPZH(`T245_PZH + LOAD), .TPZL(`T245_PZL + LOAD),
             .TPHZ(`T245_PHZ), .TPLZ(`T245_PLZ)) da (.tgt(ta), .out(ao[g]));
  end endgenerate
endmodule
