module counter
  (input  clk,
   input  enable,
   input  rst,
   input  direction,
   output [15:0] count);
  (* src="counter.vhd:16.12" *) wire [15:0] count_reg;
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
  (* src="counter.vhd:40.55" *) wire n27;
  (* src="counter.vhd:40.42" *) wire n28;
  (* src="counter.vhd:42.59" *) wire n29;
  (* src="counter.vhd:42.46" *) wire n30;
  (* src="counter.vhd:42.42" *) wire n31;
  (* src="counter.vhd:39.21" *) wire n32;
  (* src="counter.vhd:37.46" *) wire n33;
  (* src="counter.vhd:37.50" *) wire n34;
  (* src="counter.vhd:40.55" *) wire n35;
  (* src="counter.vhd:40.42" *) wire n36;
  (* src="counter.vhd:42.59" *) wire n37;
  (* src="counter.vhd:42.46" *) wire n38;
  (* src="counter.vhd:42.42" *) wire n39;
  (* src="counter.vhd:39.21" *) wire n40;
  (* src="counter.vhd:37.46" *) wire n41;
  (* src="counter.vhd:37.50" *) wire n42;
  (* src="counter.vhd:40.55" *) wire n43;
  (* src="counter.vhd:40.42" *) wire n44;
  (* src="counter.vhd:42.59" *) wire n45;
  (* src="counter.vhd:42.46" *) wire n46;
  (* src="counter.vhd:42.42" *) wire n47;
  (* src="counter.vhd:39.21" *) wire n48;
  (* src="counter.vhd:37.46" *) wire n49;
  (* src="counter.vhd:37.50" *) wire n50;
  (* src="counter.vhd:40.55" *) wire n51;
  (* src="counter.vhd:40.42" *) wire n52;
  (* src="counter.vhd:42.59" *) wire n53;
  (* src="counter.vhd:42.46" *) wire n54;
  (* src="counter.vhd:42.42" *) wire n55;
  (* src="counter.vhd:39.21" *) wire n56;
  (* src="counter.vhd:37.46" *) wire n57;
  (* src="counter.vhd:37.50" *) wire n58;
  (* src="counter.vhd:40.55" *) wire n59;
  (* src="counter.vhd:40.42" *) wire n60;
  (* src="counter.vhd:42.59" *) wire n61;
  (* src="counter.vhd:42.46" *) wire n62;
  (* src="counter.vhd:42.42" *) wire n63;
  (* src="counter.vhd:39.21" *) wire n64;
  (* src="counter.vhd:37.46" *) wire n65;
  (* src="counter.vhd:37.50" *) wire n66;
  (* src="counter.vhd:40.55" *) wire n67;
  (* src="counter.vhd:40.42" *) wire n68;
  (* src="counter.vhd:42.59" *) wire n69;
  (* src="counter.vhd:42.46" *) wire n70;
  (* src="counter.vhd:42.42" *) wire n71;
  (* src="counter.vhd:39.21" *) wire n72;
  (* src="counter.vhd:37.46" *) wire n73;
  (* src="counter.vhd:37.50" *) wire n74;
  (* src="counter.vhd:40.55" *) wire n75;
  (* src="counter.vhd:40.42" *) wire n76;
  (* src="counter.vhd:42.59" *) wire n77;
  (* src="counter.vhd:42.46" *) wire n78;
  (* src="counter.vhd:42.42" *) wire n79;
  (* src="counter.vhd:39.21" *) wire n80;
  (* src="counter.vhd:37.46" *) wire n81;
  (* src="counter.vhd:37.50" *) wire n82;
  (* src="counter.vhd:40.55" *) wire n83;
  (* src="counter.vhd:40.42" *) wire n84;
  (* src="counter.vhd:42.59" *) wire n85;
  (* src="counter.vhd:42.46" *) wire n86;
  (* src="counter.vhd:42.42" *) wire n87;
  (* src="counter.vhd:39.21" *) wire n88;
  (* src="counter.vhd:37.46" *) wire n89;
  (* src="counter.vhd:37.50" *) wire n90;
  (* src="counter.vhd:40.55" *) wire n91;
  (* src="counter.vhd:40.42" *) wire n92;
  (* src="counter.vhd:42.59" *) wire n93;
  (* src="counter.vhd:42.46" *) wire n94;
  (* src="counter.vhd:42.42" *) wire n95;
  (* src="counter.vhd:39.21" *) wire n96;
  (* src="counter.vhd:37.46" *) wire n97;
  (* src="counter.vhd:37.50" *) wire n98;
  (* src="counter.vhd:40.55" *) wire n99;
  (* src="counter.vhd:40.42" *) wire n100;
  (* src="counter.vhd:42.59" *) wire n101;
  (* src="counter.vhd:42.46" *) wire n102;
  (* src="counter.vhd:42.42" *) wire n103;
  (* src="counter.vhd:39.21" *) wire n104;
  (* src="counter.vhd:37.46" *) wire n105;
  (* src="counter.vhd:37.50" *) wire n106;
  (* src="counter.vhd:40.55" *) wire n107;
  (* src="counter.vhd:40.42" *) wire n108;
  (* src="counter.vhd:42.59" *) wire n109;
  (* src="counter.vhd:42.46" *) wire n110;
  (* src="counter.vhd:42.42" *) wire n111;
  (* src="counter.vhd:39.21" *) wire n112;
  (* src="counter.vhd:37.46" *) wire n113;
  (* src="counter.vhd:37.50" *) wire n114;
  (* src="counter.vhd:40.55" *) wire n115;
  (* src="counter.vhd:40.42" *) wire n116;
  (* src="counter.vhd:42.59" *) wire n117;
  (* src="counter.vhd:42.46" *) wire n118;
  (* src="counter.vhd:42.42" *) wire n119;
  (* src="counter.vhd:39.21" *) wire n120;
  (* src="counter.vhd:37.46" *) wire n121;
  (* src="counter.vhd:37.50" *) wire n122;
  (* src="counter.vhd:40.55" *) wire n123;
  (* src="counter.vhd:40.42" *) wire n124;
  (* src="counter.vhd:42.59" *) wire n125;
  (* src="counter.vhd:42.46" *) wire n126;
  (* src="counter.vhd:42.42" *) wire n127;
  (* src="counter.vhd:39.21" *) wire n128;
  (* src="counter.vhd:37.46" *) wire n129;
  (* src="counter.vhd:37.50" *) wire n130;
  (* src="counter.vhd:31.13" *) wire [15:0] n137;
  (* src="counter.vhd:31.13" *) wire [15:0] n138;
  (* src="counter.vhd:28.13" *) wire [15:0] n141;
  (* src="counter.vhd:26.9" *) reg [15:0] n146;
  assign count = count_reg; //(module output)
  /*# counter.vhd:16:12 */
  assign count_reg = n146; // (signal)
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
  /*# counter.vhd:40:55 */
  assign n27 = count_reg[2]; // extract
  /*# counter.vhd:40:42 */
  assign n28 = n27 & (* src="counter.vhd:40.42" *) n24;
  /*# counter.vhd:42:59 */
  assign n29 = count_reg[2]; // extract
  /*# counter.vhd:42:46 */
  assign n30 = ~(* src="counter.vhd:42.46" *) n29;
  /*# counter.vhd:42:42 */
  assign n31 = n30 & (* src="counter.vhd:42.42" *) n24;
  /*# counter.vhd:39:21 */
  assign n32 = direction ? (* src="counter.vhd:39.21" *) n28 : n31;
  /*# counter.vhd:37:46 */
  assign n33 = count_reg[3]; // extract
  /*# counter.vhd:37:50 */
  assign n34 = n33 ^ (* src="counter.vhd:37.50" *) n32;
  /*# counter.vhd:40:55 */
  assign n35 = count_reg[3]; // extract
  /*# counter.vhd:40:42 */
  assign n36 = n35 & (* src="counter.vhd:40.42" *) n32;
  /*# counter.vhd:42:59 */
  assign n37 = count_reg[3]; // extract
  /*# counter.vhd:42:46 */
  assign n38 = ~(* src="counter.vhd:42.46" *) n37;
  /*# counter.vhd:42:42 */
  assign n39 = n38 & (* src="counter.vhd:42.42" *) n32;
  /*# counter.vhd:39:21 */
  assign n40 = direction ? (* src="counter.vhd:39.21" *) n36 : n39;
  /*# counter.vhd:37:46 */
  assign n41 = count_reg[4]; // extract
  /*# counter.vhd:37:50 */
  assign n42 = n41 ^ (* src="counter.vhd:37.50" *) n40;
  /*# counter.vhd:40:55 */
  assign n43 = count_reg[4]; // extract
  /*# counter.vhd:40:42 */
  assign n44 = n43 & (* src="counter.vhd:40.42" *) n40;
  /*# counter.vhd:42:59 */
  assign n45 = count_reg[4]; // extract
  /*# counter.vhd:42:46 */
  assign n46 = ~(* src="counter.vhd:42.46" *) n45;
  /*# counter.vhd:42:42 */
  assign n47 = n46 & (* src="counter.vhd:42.42" *) n40;
  /*# counter.vhd:39:21 */
  assign n48 = direction ? (* src="counter.vhd:39.21" *) n44 : n47;
  /*# counter.vhd:37:46 */
  assign n49 = count_reg[5]; // extract
  /*# counter.vhd:37:50 */
  assign n50 = n49 ^ (* src="counter.vhd:37.50" *) n48;
  /*# counter.vhd:40:55 */
  assign n51 = count_reg[5]; // extract
  /*# counter.vhd:40:42 */
  assign n52 = n51 & (* src="counter.vhd:40.42" *) n48;
  /*# counter.vhd:42:59 */
  assign n53 = count_reg[5]; // extract
  /*# counter.vhd:42:46 */
  assign n54 = ~(* src="counter.vhd:42.46" *) n53;
  /*# counter.vhd:42:42 */
  assign n55 = n54 & (* src="counter.vhd:42.42" *) n48;
  /*# counter.vhd:39:21 */
  assign n56 = direction ? (* src="counter.vhd:39.21" *) n52 : n55;
  /*# counter.vhd:37:46 */
  assign n57 = count_reg[6]; // extract
  /*# counter.vhd:37:50 */
  assign n58 = n57 ^ (* src="counter.vhd:37.50" *) n56;
  /*# counter.vhd:40:55 */
  assign n59 = count_reg[6]; // extract
  /*# counter.vhd:40:42 */
  assign n60 = n59 & (* src="counter.vhd:40.42" *) n56;
  /*# counter.vhd:42:59 */
  assign n61 = count_reg[6]; // extract
  /*# counter.vhd:42:46 */
  assign n62 = ~(* src="counter.vhd:42.46" *) n61;
  /*# counter.vhd:42:42 */
  assign n63 = n62 & (* src="counter.vhd:42.42" *) n56;
  /*# counter.vhd:39:21 */
  assign n64 = direction ? (* src="counter.vhd:39.21" *) n60 : n63;
  /*# counter.vhd:37:46 */
  assign n65 = count_reg[7]; // extract
  /*# counter.vhd:37:50 */
  assign n66 = n65 ^ (* src="counter.vhd:37.50" *) n64;
  /*# counter.vhd:40:55 */
  assign n67 = count_reg[7]; // extract
  /*# counter.vhd:40:42 */
  assign n68 = n67 & (* src="counter.vhd:40.42" *) n64;
  /*# counter.vhd:42:59 */
  assign n69 = count_reg[7]; // extract
  /*# counter.vhd:42:46 */
  assign n70 = ~(* src="counter.vhd:42.46" *) n69;
  /*# counter.vhd:42:42 */
  assign n71 = n70 & (* src="counter.vhd:42.42" *) n64;
  /*# counter.vhd:39:21 */
  assign n72 = direction ? (* src="counter.vhd:39.21" *) n68 : n71;
  /*# counter.vhd:37:46 */
  assign n73 = count_reg[8]; // extract
  /*# counter.vhd:37:50 */
  assign n74 = n73 ^ (* src="counter.vhd:37.50" *) n72;
  /*# counter.vhd:40:55 */
  assign n75 = count_reg[8]; // extract
  /*# counter.vhd:40:42 */
  assign n76 = n75 & (* src="counter.vhd:40.42" *) n72;
  /*# counter.vhd:42:59 */
  assign n77 = count_reg[8]; // extract
  /*# counter.vhd:42:46 */
  assign n78 = ~(* src="counter.vhd:42.46" *) n77;
  /*# counter.vhd:42:42 */
  assign n79 = n78 & (* src="counter.vhd:42.42" *) n72;
  /*# counter.vhd:39:21 */
  assign n80 = direction ? (* src="counter.vhd:39.21" *) n76 : n79;
  /*# counter.vhd:37:46 */
  assign n81 = count_reg[9]; // extract
  /*# counter.vhd:37:50 */
  assign n82 = n81 ^ (* src="counter.vhd:37.50" *) n80;
  /*# counter.vhd:40:55 */
  assign n83 = count_reg[9]; // extract
  /*# counter.vhd:40:42 */
  assign n84 = n83 & (* src="counter.vhd:40.42" *) n80;
  /*# counter.vhd:42:59 */
  assign n85 = count_reg[9]; // extract
  /*# counter.vhd:42:46 */
  assign n86 = ~(* src="counter.vhd:42.46" *) n85;
  /*# counter.vhd:42:42 */
  assign n87 = n86 & (* src="counter.vhd:42.42" *) n80;
  /*# counter.vhd:39:21 */
  assign n88 = direction ? (* src="counter.vhd:39.21" *) n84 : n87;
  /*# counter.vhd:37:46 */
  assign n89 = count_reg[10]; // extract
  /*# counter.vhd:37:50 */
  assign n90 = n89 ^ (* src="counter.vhd:37.50" *) n88;
  /*# counter.vhd:40:55 */
  assign n91 = count_reg[10]; // extract
  /*# counter.vhd:40:42 */
  assign n92 = n91 & (* src="counter.vhd:40.42" *) n88;
  /*# counter.vhd:42:59 */
  assign n93 = count_reg[10]; // extract
  /*# counter.vhd:42:46 */
  assign n94 = ~(* src="counter.vhd:42.46" *) n93;
  /*# counter.vhd:42:42 */
  assign n95 = n94 & (* src="counter.vhd:42.42" *) n88;
  /*# counter.vhd:39:21 */
  assign n96 = direction ? (* src="counter.vhd:39.21" *) n92 : n95;
  /*# counter.vhd:37:46 */
  assign n97 = count_reg[11]; // extract
  /*# counter.vhd:37:50 */
  assign n98 = n97 ^ (* src="counter.vhd:37.50" *) n96;
  /*# counter.vhd:40:55 */
  assign n99 = count_reg[11]; // extract
  /*# counter.vhd:40:42 */
  assign n100 = n99 & (* src="counter.vhd:40.42" *) n96;
  /*# counter.vhd:42:59 */
  assign n101 = count_reg[11]; // extract
  /*# counter.vhd:42:46 */
  assign n102 = ~(* src="counter.vhd:42.46" *) n101;
  /*# counter.vhd:42:42 */
  assign n103 = n102 & (* src="counter.vhd:42.42" *) n96;
  /*# counter.vhd:39:21 */
  assign n104 = direction ? (* src="counter.vhd:39.21" *) n100 : n103;
  /*# counter.vhd:37:46 */
  assign n105 = count_reg[12]; // extract
  /*# counter.vhd:37:50 */
  assign n106 = n105 ^ (* src="counter.vhd:37.50" *) n104;
  /*# counter.vhd:40:55 */
  assign n107 = count_reg[12]; // extract
  /*# counter.vhd:40:42 */
  assign n108 = n107 & (* src="counter.vhd:40.42" *) n104;
  /*# counter.vhd:42:59 */
  assign n109 = count_reg[12]; // extract
  /*# counter.vhd:42:46 */
  assign n110 = ~(* src="counter.vhd:42.46" *) n109;
  /*# counter.vhd:42:42 */
  assign n111 = n110 & (* src="counter.vhd:42.42" *) n104;
  /*# counter.vhd:39:21 */
  assign n112 = direction ? (* src="counter.vhd:39.21" *) n108 : n111;
  /*# counter.vhd:37:46 */
  assign n113 = count_reg[13]; // extract
  /*# counter.vhd:37:50 */
  assign n114 = n113 ^ (* src="counter.vhd:37.50" *) n112;
  /*# counter.vhd:40:55 */
  assign n115 = count_reg[13]; // extract
  /*# counter.vhd:40:42 */
  assign n116 = n115 & (* src="counter.vhd:40.42" *) n112;
  /*# counter.vhd:42:59 */
  assign n117 = count_reg[13]; // extract
  /*# counter.vhd:42:46 */
  assign n118 = ~(* src="counter.vhd:42.46" *) n117;
  /*# counter.vhd:42:42 */
  assign n119 = n118 & (* src="counter.vhd:42.42" *) n112;
  /*# counter.vhd:39:21 */
  assign n120 = direction ? (* src="counter.vhd:39.21" *) n116 : n119;
  /*# counter.vhd:37:46 */
  assign n121 = count_reg[14]; // extract
  /*# counter.vhd:37:50 */
  assign n122 = n121 ^ (* src="counter.vhd:37.50" *) n120;
  /*# counter.vhd:40:55 */
  assign n123 = count_reg[14]; // extract
  /*# counter.vhd:40:42 */
  assign n124 = n123 & (* src="counter.vhd:40.42" *) n120;
  /*# counter.vhd:42:59 */
  assign n125 = count_reg[14]; // extract
  /*# counter.vhd:42:46 */
  assign n126 = ~(* src="counter.vhd:42.46" *) n125;
  /*# counter.vhd:42:42 */
  assign n127 = n126 & (* src="counter.vhd:42.42" *) n120;
  /*# counter.vhd:39:21 */
  assign n128 = direction ? (* src="counter.vhd:39.21" *) n124 : n127;
  /*# counter.vhd:37:46 */
  assign n129 = count_reg[15]; // extract
  /*# counter.vhd:37:50 */
  assign n130 = n129 ^ (* src="counter.vhd:37.50" *) n128;
  /*# counter.vhd:31:13 */
  assign n137 = {n130, n122, n114, n106, n98, n90, n82, n74, n66, n58, n50, n42, n34, n26, n18, n7};
  /*# counter.vhd:31:13 */
  assign n138 = enable ? (* src="counter.vhd:31.13" *) n137 : count_reg;
  /*# counter.vhd:28:13 */
  assign n141 = rst ? (* src="counter.vhd:28.13" *) 16'b0000000000000000 : n138;
  /*# counter.vhd:26:9 */
  (* src="counter.vhd:26.9" *) always @(posedge clk)
    n146 <= n141;
endmodule

