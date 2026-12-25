// -----------------------------------------------------------------------------
// A2 decoder: 3-to-8 decoder with enable.
// Spec: when en = 1, y has exactly one bit set: y[a] = 1. When en = 0, y = 0.
// STARTER CODE: this compiles, but it hides a bug that the linter can see.
// -----------------------------------------------------------------------------
module decoder (
  input  logic       en,
  input  logic [2:0] a,
  output logic [7:0] y
);
  always_comb begin
    if (en) begin
/*      y = 8'b0;
      y[a] = 1'b1;
*/
	case(a)
		3'b000 : y = 8'b0000_0001;
		3'b001 : y = 8'b0000_0010;
		3'b010 : y = 8'b0000_0100;
		3'b011 : y = 8'b0000_1000;
		3'b100 : y = 8'b0001_0000;
		3'b101 : y = 8'b0010_0000;
		3'b110 : y = 8'b0100_0000;
		3'b111 : y = 8'b1000_0000;
		default : y = 8'd0;
	endcase	
end
    else
		y = 8'd0;	    
  
  end
endmodule
