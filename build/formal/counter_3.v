module counter
  (input  clk,
   input  enable,
   input  rst,
   input  direction,
   output [2:0] count);
  (* src="counter.vhd:16.12" *) wire [2:0] count_reg;
  (* src="counter.vhd:37.46" *) wire n5;
  (* src="counter.vhd:37.50" *) wire n7;
  (* src="counter.vhd:40.55" *) wire n8;
  (* src="counter.vhd:40.42" *) wire n10;
  (* src="counter.vhd:42.59" *) wire n11;
  (* src="counter.vhd:42.46" *) wire n12;
  (* src="counter.vhd:42.42" *) wire n14;
  (* src="counter.vhd:39.21" *) wire n15;
  (* src="counter.vhd:37.46" *) wire n17;
  (* src="counter.vhd:37.50" *) wire n18;
  (* src="counter.vhd:40.55" *) wire n19;
  (* src="counter.vhd:40.42" *) wire n20;
  (* src="counter.vhd:42.59" *) wire n21;
  (* src="counter.vhd:42.46" *) wire n22;
  (* src="counter.vhd:42.42" *) wire n23;
  (* src="counter.vhd:39.21" *) wire n24;
  (* src="counter.vhd:37.46" *) wire n25;
  (* src="counter.vhd:37.50" *) wire n26;
  (* src="counter.vhd:31.13" *) wire [2:0] n33;
  (* src="counter.vhd:31.13" *) wire [2:0] n34;
  (* src="counter.vhd:28.13" *) wire [2:0] n37;
  (* src="counter.vhd:26.9" *) reg [2:0] n42;
  assign count = count_reg; //(module output)
  /*# counter.vhd:16:12 */
  assign count_reg = n42; // (signal)
  /*# counter.vhd:37:46 */
  assign n5 = count_reg[0]; // extract
  /*# counter.vhd:37:50 */
  assign n7 = n5 ^ (* src="counter.vhd:37.50" *) 1'b1;
  /*# counter.vhd:40:55 */
  assign n8 = count_reg[0]; // extract
  /*# counter.vhd:40:42 */
  assign n10 = n8 & (* src="counter.vhd:40.42" *) 1'b1;
  /*# counter.vhd:42:59 */
  assign n11 = count_reg[0]; // extract
  /*# counter.vhd:42:46 */
  assign n12 = ~(* src="counter.vhd:42.46" *) n11;
  /*# counter.vhd:42:42 */
  assign n14 = n12 & (* src="counter.vhd:42.42" *) 1'b1;
  /*# counter.vhd:39:21 */
  assign n15 = direction ? (* src="counter.vhd:39.21" *) n10 : n14;
  /*# counter.vhd:37:46 */
  assign n17 = count_reg[1]; // extract
  /*# counter.vhd:37:50 */
  assign n18 = n17 ^ (* src="counter.vhd:37.50" *) n15;
  /*# counter.vhd:40:55 */
  assign n19 = count_reg[1]; // extract
  /*# counter.vhd:40:42 */
  assign n20 = n19 & (* src="counter.vhd:40.42" *) n15;
  /*# counter.vhd:42:59 */
  assign n21 = count_reg[1]; // extract
  /*# counter.vhd:42:46 */
  assign n22 = ~(* src="counter.vhd:42.46" *) n21;
  /*# counter.vhd:42:42 */
  assign n23 = n22 & (* src="counter.vhd:42.42" *) n15;
  /*# counter.vhd:39:21 */
  assign n24 = direction ? (* src="counter.vhd:39.21" *) n20 : n23;
  /*# counter.vhd:37:46 */
  assign n25 = count_reg[2]; // extract
  /*# counter.vhd:37:50 */
  assign n26 = n25 ^ (* src="counter.vhd:37.50" *) n24;
  /*# counter.vhd:31:13 */
  assign n33 = {n26, n18, n7};
  /*# counter.vhd:31:13 */
  assign n34 = enable ? (* src="counter.vhd:31.13" *) n33 : count_reg;
  /*# counter.vhd:28:13 */
  assign n37 = rst ? (* src="counter.vhd:28.13" *) 3'b000 : n34;
  /*# counter.vhd:26:9 */
  (* src="counter.vhd:26.9" *) always @(posedge clk)
    n42 <= n37;
endmodule

