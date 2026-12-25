// -----------------------------------------------------------------------------
// A2 comparator: compares two W-bit numbers.
// Spec: exactly one of lt, eq, gt is 1.
//   is_signed = 0: a and b are unsigned.
//   is_signed = 1: a and b are two's complement (e.g. 4'b1111 = -1 < 4'b0001).
// TODO: write the body.
// -----------------------------------------------------------------------------
module comparator #(parameter int W = 4) (
  input  logic [W-1:0] a,
  input  logic [W-1:0] b,
  input  logic         is_signed,
  output logic         lt,
  output logic         eq,
  output logic         gt
);
  // TODO

  always@(*)
  begin
	if(is_signed == 0)
			begin
				eq = ( $unsigned(a) == $unsigned(b));
				lt = ( $unsigned(a) < $unsigned(b));
				gt = ( $unsigned(a) > $unsigned(b));
			end
	else
			begin	
				eq = ( $signed(a) == $signed(b));
				lt = ( $signed(a) < $signed(b));
				gt = ( $signed(a) > $signed(b));
			end		
  end
  assign lt = 1'b0;
  assign eq = 1'b0;
  assign gt = 1'b0;
endmodule
