module counter
  (input  clk,
   input  enable,
   input  rst,
   input  direction,
   output count);
  (* src="counter.vhd:16.12" *) wire count_reg;
  (* src="counter.vhd:37.50" *) wire n6;
  (* src="counter.vhd:31.13" *) wire n14;
  (* src="counter.vhd:28.13" *) wire n17;
  (* src="counter.vhd:26.9" *) reg n22;
  assign count = count_reg; //(module output)
  /*# counter.vhd:16:12 */
  assign count_reg = n22; // (signal)
  /*# counter.vhd:37:50 */
  assign n6 = count_reg ^ (* src="counter.vhd:37.50" *) 1'b1;
  /*# counter.vhd:31:13 */
  assign n14 = enable ? (* src="counter.vhd:31.13" *) n6 : count_reg;
  /*# counter.vhd:28:13 */
  assign n17 = rst ? (* src="counter.vhd:28.13" *) 1'b0 : n14;
  /*# counter.vhd:26:9 */
  (* src="counter.vhd:26.9" *) always @(posedge clk)
    n22 <= n17;
endmodule

