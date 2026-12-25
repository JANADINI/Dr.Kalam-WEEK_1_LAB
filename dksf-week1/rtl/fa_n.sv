// -----------------------------------------------------------------------------
// A4 Gate Golf: full adder, {cout, sum} = a + b + cin, ONLY nand2 instances.
// Instantiate nand2 directly (not xor_n), so the gate count is honest.
// -----------------------------------------------------------------------------
module fa_n (
	input logic a,
       	input logic b,
       	input logic cin, 
	output logic sum,
       	output logic cout);
  // TODO
  
  //this is for a^b
/*
	nand2 inst1(y,a,b); 
       	nand2 inst2(y1,a,y);
	nand2 inst3(y2,b,y);
	nand2 inst4(y3,y1,y2);

  // this is for y3^cin
  // z3 is the sum	 
	nand2 inst5(z,y3,cin);
      	nand2 inst6(z1,z,z3);
	nand2 inst7(z2,z,cin);
	nand2 inst8(z3,z1,z2)

  // this is cout

	nand2 inst9  
*/
endmodule
