// -----------------------------------------------------------------------------
// A3 Build Challenge: village water-tank level indicator.
// Read the full spec in README.md (section A3) and write spec/tank_level.md first.
//   level 0-2 EMPTY, 3-6 LOW, 7-11 HALF, 12-15 FULL
//   led: EMPTY 0001, LOW 0011, HALF 0111, FULL 1111
//   pump_on = 1 only when the tank is EMPTY and the sensor is OK
//   sensor_ok = 0: fault = 1, pump_on = 0, led = 1010, state = EMPTY
// // Implemented level classification, LED indication, pump control and sensor fault handling.
// -----------------------------------------------------------------------------
module tank_level
  import tank_pkg::*;
(
  input  logic [3:0]  level,
  input  logic        sensor_ok,
  output tank_state_e state,
  output logic [3:0]  led,
  output logic        pump_on,
  output logic        fault
);


  assign fault = 0;	
  assign state   = EMPTY;
  assign led     = 4'b0000;
  assign pump_on = 1'b0;

always_comb 
begin
	if(sensor_ok)
	begin
		if(level == 4'd0 || level == 4'd1 || level == 4'd2)
		begin
			state = EMPTY;
			led = 4'b0001;
			pump_on = 1;
			fault = 0;
		end
		else if(level == 4'd3 || level == 4'd4 || level == 4'd5 || level == 4'd6)
		begin
			state = LOW;
			led = 4'b0011;
			pump_on = 0;
			fault = 0;
		end
		else if(level == 4'd7 || level == 4'd8 || level == 4'd9 || level == 4'd10 || level == 4'd11 )
		begin
			state = HALF;
			led = 4'b0111;
			pump_on = 0;
			fault = 0;
		end
		else if(level == 4'd12 || level == 4'd13 || level == 4'd14 || level == 4'd15 )
		begin
			state = FULL;
			led = 4'b1111;
			pump_on = 0;
			fault = 0;
		end
		end
	else 
	begin
		state = EMPTY;
		led = 4'b1010;
		pump_on = 0;
		fault = 1;
	end
	

end
/*
  assign state   = EMPTY;
  assign led     = 4'b0000;
  assign pump_on = 1'b0;
  assign fault   = 1'b0;
  */
endmodule
