`default_nettype none

module vga_demo(CLOCK_50, SW, KEY, LEDR, PS2_CLK, PS2_DAT, HEX5, HEX4, HEX3, HEX2, HEX1, HEX0, 
                VGA_R, VGA_B, VGA_G,  VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK, AUD_ADCDAT,
					 AUD_BCLK, AUD_ADCLRCK, AUD_DACLRCK, FPGA_I2C_SDAT, AUD_XCK, AUD_DACDAT, FPGA_I2C_SCLK);
					
	// Line out input and output and bidirectional ports.	
	input AUD_ADCDAT;
	
	inout				AUD_BCLK;
	inout				AUD_ADCLRCK;
	inout				AUD_DACLRCK;
	inout				FPGA_I2C_SDAT;
	
	output				AUD_XCK;
	output				AUD_DACDAT;
	output				FPGA_I2C_SCLK;
	
    
    parameter RESOLUTION = "160x120"; // "640x480" "320x240" "160x120"
    parameter COLOR_DEPTH = 9; // 9 6 3

    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = 8;
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = 7;

	
	
	// scancode parameters for keys, detected from SERIAL input
	parameter q = 8'h15, w = 8'h1d, e = 8'h24, r = 8'h2d, t = 8'h2c, y = 8'h35, u = 8'h3c, i = 8'h43, o = 8'h44, 
					a = 8'h1c, s = 8'h1b, d = 8'h23, f = 8'h2b, g = 8'h34, h = 8'h33, j = 8'h3b, k = 8'h42, l = 8'h4b,
					z = 8'h1a, x = 8'h22, c = 8'h21, v = 8'h2a, b = 8'h32, n = 8'h31, m = 8'h3a, comma = 8'h41, period = 8'h49,
					one = 8'h16, two = 8'h1e, three = 8'h26, four = 8'h25, five = 8'h2e, six = 8'h36, seven = 8'h3d, eight = 8'h3e, nine = 8'h46, zero = 8'h45,
					hyphen = 8'h4e, equal = 8'h55;
	
	// general port declarations
	input wire CLOCK_50;	
	input wire [9:0] SW;
	input wire [3:0] KEY;
	output wire [9:0] LEDR;     
    inout wire PS2_CLK;         // PS2 Clock
    inout wire PS2_DAT;         // PS2 Data
    output wire [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;    // used to show PS2 data
	 
	 //VGA port declarations (for VGA_adapter)
	 output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_HS;
    output VGA_VS;
    output VGA_BLANK_N;
    output VGA_SYNC_N;
    output VGA_CLK; 
	
	
	//VGA wire declarations. The four signals below are used in demos that actively draw pixels on top of the background MIF
	wire [8:0] color;     
    wire [nX-1:0] x_BG;         
    wire [nY-1:0] y_BG;       
    wire write;       

	 //PS2 wire declarations
	  wire [7:0] scancode;            // used to save the current ps2 scancode
	  wire ps2_rec;                   // set when a PS2 packet has been received	 
	
	//Resetn for a full reset, clear_mem just to stop chord from playing
	wire Resetn;
	
	//vectors to store strum output signals for VGA and chord output signals for VGA (basically just for key press indication)
	 wire [11:0] strum_VGA_signal;
	 wire [26:0] chord_VGA_signal;
	 wire [35:0] chord_LINEOUT_signal;
	
	 assign Resetn = KEY[0];
	 
	
	//get keyboard input and store the key scancode in 'scancode' 
	//ps2_rec is high for one clock signal when the key is first pressed
	 PS2_Demo get_keyboard_input (CLOCK_50, KEY, PS2_CLK, PS2_DAT, scancode, ps2_rec);
	 
	 
	 //FSM Module and outputs
	 letter_FSM do_FSM (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, SW[3:0], chord_LINEOUT_signal);
	 
	
		assign LEDR[0] = strum_VGA_signal[9];
		assign LEDR[1] = strum_VGA_signal[8];
		assign LEDR[2] = strum_VGA_signal[7];
		assign LEDR[3] = strum_VGA_signal[6];
		assign LEDR[4] = strum_VGA_signal[5];
		assign LEDR[5] = strum_VGA_signal[4];
		assign LEDR[6] = strum_VGA_signal[3];
		assign LEDR[7] = strum_VGA_signal[2];
		assign LEDR[8] = strum_VGA_signal[1];
		assign LEDR[9] = strum_VGA_signal[0];
		
		assign HEX5 = 7'b1111111;
		assign HEX4 = 7'b1111111;
		assign HEX3 = 7'b1111111;
		assign HEX2 = 7'b1111111;
		assign HEX1 = (SW[3:0] < 4'd10 ? 7'b1111111 : 7'b1001111);
		hex7seg (SW[3:0], HEX0);
		

	//strumplate FSM - one instantiation per key
	number_FSM ONE_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, one, strum_VGA_signal[0]);
	 number_FSM TWO_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, two, strum_VGA_signal[1]);
	 number_FSM THREE_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, three, strum_VGA_signal[2]);
	 number_FSM FOUR_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, four, strum_VGA_signal[3]);
	 number_FSM FIVE_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, five, strum_VGA_signal[4]);
	 number_FSM SIX_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, six, strum_VGA_signal[5]);
	 number_FSM SEVEN_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, seven, strum_VGA_signal[6]);
	 number_FSM EIGHT_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, eight, strum_VGA_signal[7]);
	 number_FSM NINE_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, nine, strum_VGA_signal[8]);
	 number_FSM ZERO_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, zero, strum_VGA_signal[9]);
	 number_FSM HYPHEN_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, hyphen, strum_VGA_signal[10]);
	 number_FSM EQUAL_key (CLOCK_50, Resetn, ps2_rec, scancode, chord_VGA_signal, equal, strum_VGA_signal[11]);
		
		
		// Audio output.
		DE1_SoC_Audio_Example audioOut(CLOCK_50, KEY, AUD_ADCDAT, AUD_BCLK, AUD_ADCLRCK, AUD_DACLRCK,
												FPGA_I2C_SDAT, AUD_XCK, AUD_DACDAT, FPGA_I2C_SCLK, chord_LINEOUT_signal, scancode, strum_VGA_signal);
   
	 
	 // instantiate the VGA adapter - print bg image (omnichord base)
    vga_adapter VGA (
        .resetn(KEY[0]),
        .clock(CLOCK_50),
        .color(color),
        .x(x_BG),
        .y(y_BG),
        .write(write),
        .VGA_R(VGA_R),
        .VGA_G(VGA_G),
        .VGA_B(VGA_B),
        .VGA_HS(VGA_HS),
        .VGA_VS(VGA_VS),
        .VGA_BLANK_N(VGA_BLANK_N),
        .VGA_SYNC_N(VGA_SYNC_N),
        .VGA_CLK(VGA_CLK));
		defparam VGA.BACKGROUND_IMAGE = "./MIF/bmp_640_9.mif" ;
	
		drawkey KEY_Q (CLOCK_50, Resetn, x_BG, y_BG, color, write, chord_VGA_signal, strum_VGA_signal);


endmodule



module hex7seg (hex, display);
    input wire [3:0] hex;
    output reg [6:0] display;

    /*
     *       0  
     *      ---  
     *     |   |
     *    5|   |1
     *     | 6 |
     *      ---  
     *     |   |
     *    4|   |2
     *     |   |
     *      ---  
     *       3  
     */
    always @ (hex)
        case (hex)
            4'h0: display = 7'b1000000;
            4'h1: display = 7'b1111001;
            4'h2: display = 7'b0100100;
            4'h3: display = 7'b0110000;
            4'h4: display = 7'b0011001;
            4'h5: display = 7'b0010010;
            4'h6: display = 7'b0000010;
            4'h7: display = 7'b1111000;
            4'h8: display = 7'b0000000;
            4'h9: display = 7'b0011000;
            4'hA: display = 7'b1000000;
            4'hB: display = 7'b1111001;
            4'hC: display = 7'b0100100;
            4'hD: display = 7'b0110000;
            4'hE: display = 7'b0011001;
            4'hF: display = 7'b0010010;
        endcase
endmodule


