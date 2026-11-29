module drawkey(CLOCK_50, Resetn, x_BG, y_BG, color, write, chord_signal, strum_signal);

	input CLOCK_50, Resetn;
	input [26:0] chord_signal;
	input [11:0] strum_signal;
	output reg [7:0] x_BG, y_BG;
	output reg [8:0] color;
	output reg write;

	//draw a key
	//this continuously draws everything on the screen
	always @ (posedge CLOCK_50) begin
		if (x_BG==159 | !Resetn) begin
			x_BG<= 0;
			y_BG<= (y_BG==119 | !Resetn) ? 0 : y_BG+1'b1;
		end
		else
			x_BG<=x_BG + 1'b1;
	end
	
	always @ (posedge CLOCK_50) begin
		color = 9'b111111111;
		write = 0;
		case (y_BG)	
			//strum plate
			18: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[11]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			19: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[11]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			20: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[11]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			21: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[11]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
			
			22: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[10]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			23: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[10]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			24: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[10]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			25: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[10]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
			
			26: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[9]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			27: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[9]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			28: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[9]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			29: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[9]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
			
			30: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[8]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			31: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[8]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			32: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[8]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			33: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[8]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
					
			
			34: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[7]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			35: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[7]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			36: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[7]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			37: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[7]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
			
			38: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[6]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			39: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[6]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			40: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[6]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			41: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[6]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
			
			
			
			//top row (major chords)
			42: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[0]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[1]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[2]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[3]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[4]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[5]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[6]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[7]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[8]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[5]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			43: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[0]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[1]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[2]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[3]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[4]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[5]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[6]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[7]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[8]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[5]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			44: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[0]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[1]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[2]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[3]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[4]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[5]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[6]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[7]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[8]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[5]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			45: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[0]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[1]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[2]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[3]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[4]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[5]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[6]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[7]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[8]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[5]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
					
					
			46: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[4]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			47: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[4]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			48: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[4]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			49: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[4]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
				
			
			//middle row (minor chords)
			50: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[9]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[10]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[11]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[12]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[13]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[14]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[15]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[16]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[17]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[3]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			51: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[9]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[10]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[11]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[12]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[13]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[14]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[15]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[16]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[17]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[3]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			52: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[9]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[10]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[11]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[12]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[13]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[14]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[15]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[16]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[17]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[3]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			53: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[9]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[10]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[11]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[12]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[13]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[14]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[15]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[16]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[17]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[3]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
					
			
			54: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[2]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			55: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[2]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			56: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[2]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			57: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[2]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
			
			
			//bottom row (dom7 chords)
			58: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[18]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[19]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[20]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[21]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[22]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[23]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[24]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[25]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[26]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[1]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			59: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[18]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[19]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[20]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[21]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[22]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[23]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[24]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[25]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[26]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[1]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			60: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[18]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[19]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[20]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[21]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[22]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[23]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[24]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[25]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[26]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[1]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			61: if (x_BG > 22 & x_BG < 29) begin
						write = 1;
						color = (chord_signal[18]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 31 & x_BG < 38) begin
						write = 1;
						color = (chord_signal[19]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 40 & x_BG < 47) begin
						write = 1;
						color = (chord_signal[20]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 49 & x_BG < 56) begin
						write = 1;
						color = (chord_signal[21]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 58 & x_BG < 65) begin
						write = 1;
						color = (chord_signal[22]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 67 & x_BG < 74) begin
						write = 1;
						color = (chord_signal[23]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 76 & x_BG < 83) begin
						write = 1;
						color = (chord_signal[24]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 85 & x_BG < 92) begin
						write = 1;
						color = (chord_signal[25]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 94 & x_BG < 101) begin
						write = 1;
						color = (chord_signal[26]) ? 9'b111000000 : 9'b111111111;
					end
					else if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[1]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
					
					
			62: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[0]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			63: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[0]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			64: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[0]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			65: if (x_BG > 107 & x_BG < 119) begin
						write = 1;
						color = (strum_signal[0]) ? 9'b111000000 : 9'b110110110;
					end
					else begin color = 9'b111111111; write = 0; end
			
			default: begin color = 9'b111111111; write = 0; end
		endcase
	end
endmodule


