//Number FSM should differ from letter FSM because key is not sustained an multiple keys can be played at once. 
//two states: idle and acitve
//each number key should instantiate a new instance of this module

module number_FSM(CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, number, signalOut);

	input CLOCK_50, Resetn, ps2_rec;
	reg current_state_number, next_state_number;
	input [26:0] chord_VGA_signal;
	input [7:0] scancode, number;
	output signalOut;
	
	wire enableCounter, halfSecEn;

	
	// state names for FSM that controls drawing of objects (NUMBER KEYS / STRUMPLATE)
	parameter idle_strum = 1'b0, active_state = 1'b1;
					
	// scancode parameters for keys, detected from SERIAL input
	parameter one = 8'h16, two = 8'h1e, three = 8'h26, four = 8'h25, five = 8'h2e, six = 8'h36, seven = 8'h3d, eight = 8'h3e, nine = 8'h46, zero = 8'h45, hyphen = 8'h4e, equal = 8'h55;
	
	assign enableCounter = ps2_rec & (scancode == number) & (chord_VGA_signal != 27'b0);
	
	half_sec_clock count_half_second (CLOCK_50, Resetn, halfSecEn, enableCounter);
	
	
	// state table block
	always @ (*) begin
		case (current_state_number) 
			idle_strum: if (!enableCounter || !Resetn) next_state_number = idle_strum;
							else next_state_number = active_state;
			active_state: if (!Resetn || !halfSecEn) next_state_number = idle_strum;
								else next_state_number = active_state;
		endcase
	end
	
	//FSM FFs
	always @ (posedge CLOCK_50) 
		if (!Resetn) current_state_number <= idle_strum;
		else current_state_number <= next_state_number;
		
	assign signalOut = (current_state_number == active_state);
		
endmodule
							

//module to count half a second regardless of sync with clock edge
//halfSecEn is an output that is high for half a second after onSignal (given by PS/2 input) is received)								
module half_sec_clock(CLOCK_50, Resetn, halfSecEn, onSignal);
	input CLOCK_50, Resetn, onSignal;
	reg [26:0] counter_time;
	output reg halfSecEn;
	
	always @ (posedge CLOCK_50) begin
		if (!Resetn || counter_time == 27'd74999999) begin
			counter_time <= 27'b0;
			halfSecEn<=1'b0;
		end
		else if (onSignal) begin
			counter_time <= 27'b0;
			halfSecEn <= 1'b1;
		end
		else if (halfSecEn) begin
			counter_time <= counter_time + 1;
			halfSecEn <= 1'b1;
		end
		else begin
			counter_time <= 27'b0;
			halfSecEn <= 1'b0;
		end
	end
endmodule