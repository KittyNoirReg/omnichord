 
module DE1_SoC_Audio_Example (
	// Inputs
	CLOCK_50,
	KEY,
	AUD_ADCDAT,

	// Bidirectionals
	AUD_BCLK,
	AUD_ADCLRCK,
	AUD_DACLRCK,
	FPGA_I2C_SDAT,

	// Outputs
	AUD_XCK,
	AUD_DACDAT,
	FPGA_I2C_SCLK,
	chord_signal, scancode, strum_signal
);

/*****************************************************************************
 *                           Parameter Declarations                          *
 *****************************************************************************/


/*****************************************************************************
 *                             Port Declarations                             *
 *****************************************************************************/
// Inputs
input				CLOCK_50;
input		[3:0]	KEY;

input				AUD_ADCDAT;
input [7:0] scancode;
input [35:0] chord_signal;
input [11:0] strum_signal;

// Bidirectionals
inout				AUD_BCLK;
inout				AUD_ADCLRCK;
inout				AUD_DACLRCK;

inout				FPGA_I2C_SDAT;

// Outputs
output				AUD_XCK;
output				AUD_DACDAT;

output				FPGA_I2C_SCLK;


/*****************************************************************************
 *                 Internal Wires and Registers Declarations                 *
 *****************************************************************************/
// Internal Wires
wire				audio_in_available;
wire		[31:0]	left_channel_audio_in;
wire		[31:0]	right_channel_audio_in;
wire				read_audio_in;

wire				audio_out_allowed;
wire		[31:0]	left_channel_audio_out;
wire		[31:0]	right_channel_audio_out;
wire				write_audio_out;

// Internal Registers

reg [18:0] delay_cnt1;
reg [18:0] delay_cnt2;
reg [18:0] delay_cnt3;
reg [18:0] delay_cnt4;


reg [18:0] delay_cnt5;
reg [18:0] delay_cnt6;
reg [18:0] delay_cnt7;
reg [18:0] delay_cnt8;
reg [18:0] delay_cnt9;
reg [18:0] delay_cnt10;
reg [18:0] delay_cnt11;
reg [18:0] delay_cnt12;
reg [18:0] delay_cnt13;
reg [18:0] delay_cnt14;
reg [18:0] delay_cnt15;
reg [18:0] delay_cnt16;


reg [18:0] delay1;
reg [18:0] delay2;
reg [18:0] delay3;
reg [18:0] delay4;


reg [18:0] delay5;
reg [18:0] delay6;
reg [18:0] delay7;
reg [18:0] delay8;
reg [18:0] delay9;
reg [18:0] delay10;
reg [18:0] delay11;
reg [18:0] delay12;
reg [18:0] delay13;
reg [18:0] delay14;
reg [18:0] delay15;
reg [18:0] delay16;


reg snd1;
reg snd2;
reg snd3;
reg snd4;


reg snd5;
reg snd6;
reg snd7;
reg snd8;
reg snd9;
reg snd10;
reg snd11;
reg snd12;
reg snd13;
reg snd14;
reg snd15;
reg snd16;


reg clear_memory;
reg play_7th;
reg play_one, play_two, play_three, play_four, play_five, play_six, play_seven, play_eight, play_nine, play_zero, play_hyphen, play_equal;

// chord_LINEOUT_signal parameters
parameter c_major=			36'b000000000000000000000000000000000001,
			d_flat_major=		36'b000000000000000000000000000000000010, 
			d_major=				36'b000000000000000000000000000000000100, 
			e_flat_major=		36'b000000000000000000000000000000001000, 
			e_major=				36'b000000000000000000000000000000010000, 
			f_major=				36'b000000000000000000000000000000100000, 
			f_sharp_major=		36'b000000000000000000000000000001000000, 
			g_major=				36'b000000000000000000000000000010000000, 
			a_flat_major=		36'b000000000000000000000000000100000000, 
			a_major=				36'b000000000000000000000000001000000000, 
			b_flat_major=		36'b000000000000000000000000010000000000, 
			b_major=				36'b000000000000000000000000100000000000,

			c_minor=				36'b000000000000000000000001000000000000,
			d_flat_minor=		36'b000000000000000000000010000000000000, 
			d_minor=				36'b000000000000000000000100000000000000, 
			e_flat_minor=		36'b000000000000000000001000000000000000, 
			e_minor=				36'b000000000000000000010000000000000000, 
			f_minor=				36'b000000000000000000100000000000000000, 
			f_sharp_minor=		36'b000000000000000001000000000000000000, 
			g_minor=				36'b000000000000000010000000000000000000, 
			a_flat_minor=		36'b000000000000000100000000000000000000, 
			a_minor=				36'b000000000000001000000000000000000000, 
			b_flat_minor=		36'b000000000000010000000000000000000000, 
			b_minor=				36'b000000000000100000000000000000000000,

			c_7th=				36'b000000000001000000000000000000000000,
			d_flat_7th=			36'b000000000010000000000000000000000000, 
			d_7th=				36'b000000000100000000000000000000000000, 
			e_flat_7th=			36'b000000001000000000000000000000000000, 
			e_7th=				36'b000000010000000000000000000000000000, 
			f_7th=				36'b000000100000000000000000000000000000, 
			f_sharp_7th=		36'b000001000000000000000000000000000000, 
			g_7th=				36'b000010000000000000000000000000000000, 
			a_flat_7th=			36'b000100000000000000000000000000000000, 
			a_7th=				36'b001000000000000000000000000000000000, 
			b_flat_7th=			36'b010000000000000000000000000000000000, 
			b_7th=				36'b100000000000000000000000000000000000,
			escape = 8'h76;

// Delays for all notes		
parameter delayC3 = 19'd191116, delayCS3 = 19'd180387, delayD3 = 19'd170264, delayDS3 = 19'd160709, delayE3 = 19'd151689, delayF3 = 19'd143175,
			delayFS3 = 19'd135134, delayG3 = 19'd127550, delayGS3 = 19'd120394, delayA3 = 19'd113635, delayAS3 = 19'd107258, delayB3 = 19'd101238,
			delayC4 = 19'd95554, delayCS4 = 19'd90193, delayD4 = 19'd85132, delayDS4 = 19'd80351, delayE4 = 19'd75842, delayF4 = 19'd71585,
			delayFS4 = 19'd67568, delayG4 = 19'd63775, delayGS4 = 19'd60196, delayA4 = 19'd56817, delayAS4 = 19'd53629, delayB4 = 19'd50619,
			delayC5 = 19'd47777, delayCS5 = 19'd45095, delayD5 = 19'd42565, delayDS5 = 19'd40176, delayE5 = 19'd37921, delayF5 = 19'd35792,
			delayFS5 = 19'd33783, delayG5 = 19'd31887, delayGS5 = 19'd30097, delayA5 = 19'd28408, delayAS5 = 19'd26814, delayB5 = 19'd25309,
			delayC6 = 19'd23888, delayCS6 = 19'd22547, delayD6 = 19'd21282, delayDS6 = 19'd20087, delayE6 = 19'd18960, delayF6 = 19'd17896,
			delayFS6 = 19'd16891, delayG6 = 19'd15943, delayGS6 = 19'd15048, delayA6 = 19'd14204, delayAS6 = 19'd13406, delayB6 = 19'd12654,
			delayC7 = 19'd11944, delayCS7 = 19'd11273, delayD7 = 19'd10640, delayDS7 = 19'd10043, delayE7 = 19'd9479, delayF7 = 19'd8947,
			delayFS7 = 19'd8445, delayG7 = 19'd7971, delayGS7 = 19'd7524, delayA7 = 19'd7101, delayAS7 = 19'd6703, delayB7 = 19'd6327;

// State Machine Registers

/*****************************************************************************
 *                         Finite State Machine(s)                           *
 *****************************************************************************/


/*****************************************************************************
 *                             Sequential Logic                              *
 *****************************************************************************/
 


always @(posedge CLOCK_50)
	if(delay_cnt1 >= delay1) begin
		delay_cnt1 <= 0;
		snd1 <= !snd1;
	end else delay_cnt1 <= delay_cnt1 + 1;
	
always @(posedge CLOCK_50)
	if(delay_cnt2 >= delay2) begin
		delay_cnt2 <= 0;
		snd2 <= !snd2;
	end else delay_cnt2 <= delay_cnt2 + 1;
	
always @(posedge CLOCK_50)
	if(delay_cnt3 >= delay3) begin
		delay_cnt3 <= 0;
		snd3 <= !snd3;
	end else delay_cnt3 <= delay_cnt3 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt4 >= delay4) begin
		delay_cnt4 <= 0;
		snd4 <= !snd4;
	end else delay_cnt4 <= delay_cnt4 + 1;
	

	
always @(posedge CLOCK_50)
	if(delay_cnt5 >= delay5) begin
		delay_cnt5 <= 0;
		snd5 <= !snd5;
	end else delay_cnt5 <= delay_cnt5 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt6 >= delay6) begin
		delay_cnt6 <= 0;
		snd6 <= !snd6;
	end else delay_cnt6 <= delay_cnt6 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt7 >= delay7) begin
		delay_cnt7 <= 0;
		snd7 <= !snd7;
	end else delay_cnt7 <= delay_cnt7 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt8 >= delay8) begin
		delay_cnt8 <= 0;
		snd8 <= !snd8;
	end else delay_cnt8 <= delay_cnt8 + 1;
	
always @(posedge CLOCK_50)
	if(delay_cnt9 >= delay9) begin
		delay_cnt9 <= 0;
		snd9 <= !snd9;
	end else delay_cnt9 <= delay_cnt9 + 1;
	
always @(posedge CLOCK_50)
	if(delay_cnt10 >= delay10) begin
		delay_cnt10 <= 0;
		snd10 <= !snd10;
	end else delay_cnt10 <= delay_cnt10 + 1;
	
always @(posedge CLOCK_50)
	if(delay_cnt11 >= delay11) begin
		delay_cnt11 <= 0;
		snd11 <= !snd11;
	end else delay_cnt11 <= delay_cnt11 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt12 >= delay12) begin
		delay_cnt12 <= 0;
		snd12 <= !snd12;
	end else delay_cnt12 <= delay_cnt12 + 1;
	
always @(posedge CLOCK_50)
	if(delay_cnt13 >= delay13) begin
		delay_cnt13 <= 0;
		snd13 <= !snd13;
	end else delay_cnt13 <= delay_cnt13 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt14 >= delay14) begin
		delay_cnt14 <= 0;
		snd14 <= !snd14;
	end else delay_cnt14 <= delay_cnt14 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt15 >= delay15) begin
		delay_cnt15 <= 0;
		snd15 <= !snd15;
	end else delay_cnt15 <= delay_cnt15 + 1;

always @(posedge CLOCK_50)
	if(delay_cnt16 >= delay16) begin
		delay_cnt16 <= 0;
		snd16 <= !snd16;
	end else delay_cnt16 <= delay_cnt16 + 1;


/*****************************************************************************
 *                            Combinational Logic                            *
 *****************************************************************************/

wire mute = (scancode == escape) || (scancode == 8'h00);

always @(*) begin
	clear_memory <= 1'b1;
	case (chord_signal)
		e_flat_major: begin
			delay1 <= delayDS4; delay2 <= delayG4;
			delay3 <= delayAS4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayDS3; delay6 <= delayG3; delay7 <= delayAS3;
			delay8 <= delayDS4; delay9 <= delayG4; delay10 <= delayAS4;
			delay11 <= delayDS5; delay12 <= delayG5; delay13 <= delayAS5;
			delay14 <= delayDS6; delay15 <= delayG6; delay16 <= delayAS6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		b_flat_major: begin
			delay1 <= delayAS4; delay2 <= delayD4;
			delay3 <= delayF4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayAS3; delay6 <= delayD4; delay7 <= delayF4;
			delay8 <= delayAS4; delay9 <= delayD5; delay10 <= delayF5;
			delay11 <= delayAS5; delay12 <= delayD6; delay13 <= delayF6;
			delay14 <= delayAS6; delay15 <= delayD7; delay16 <= delayF7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		f_major: begin
			delay1 <= delayF4; delay2 <= delayA4;
			delay3 <= delayC5; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayF3; delay6 <= delayA3; delay7 <= delayC4;
			delay8 <= delayF4; delay9 <= delayA4; delay10 <= delayC5;
			delay11 <= delayF5; delay12 <= delayA5; delay13 <= delayC6;
			delay14 <= delayF6; delay15 <= delayA6; delay16 <= delayC7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		c_major: begin
			delay1 <= delayC4; delay2 <= delayE4;
			delay3 <= delayG4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayC3; delay6 <= delayE3; delay7 <= delayG3;
			delay8 <= delayC4; delay9 <= delayE4; delay10 <= delayG4;
			delay11 <= delayC5; delay12 <= delayE5; delay13 <= delayG5;
			delay14 <= delayC6; delay15 <= delayE6; delay16 <= delayG6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		g_major: begin
			delay1 <= delayG4; delay2 <= delayB4;
			delay3 <= delayD5; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayG3; delay6 <= delayB3; delay7 <= delayD4;
			delay8 <= delayG4; delay9 <= delayB4; delay10 <= delayD5;
			delay11 <= delayG5; delay12 <= delayB5; delay13 <= delayD6;
			delay14 <= delayG6; delay15 <= delayB6; delay16 <= delayD7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		d_major: begin
			delay1 <= delayD4; delay2 <= delayFS4;
			delay3 <= delayA4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayD3; delay6 <= delayFS3; delay7 <= delayA3;
			delay8 <= delayD4; delay9 <= delayFS4; delay10 <= delayA4;
			delay11 <= delayD5; delay12 <= delayFS5; delay13 <= delayA5;
			delay14 <= delayD6; delay15 <= delayFS6; delay16 <= delayA6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		a_major: begin
			delay1 <= delayA3; delay2 <= delayCS4;
			delay3 <= delayE4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayA3; delay6 <= delayCS4; delay7 <= delayE4;
			delay8 <= delayA4; delay9 <= delayCS5; delay10 <= delayE5;
			delay11 <= delayA5; delay12 <= delayCS6; delay13 <= delayE6;
			delay14 <= delayA6; delay15 <= delayCS7; delay16 <= delayE7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		e_major: begin
			delay1 <= delayE4; delay2 <= delayGS4;
			delay3 <= delayB4; delay4 <= delayC3; //delay4 don't care

			// For strum:
			delay5 <= delayE3; delay6 <= delayGS3; delay7 <= delayB3;
			delay8 <= delayE4; delay9 <= delayGS4; delay10 <= delayB4;
			delay11 <= delayE5; delay12 <= delayGS5; delay13 <= delayB5;
			delay14 <= delayE6; delay15 <= delayGS6; delay16 <= delayB6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		b_major: begin
			delay1 <= delayB3; delay2 <= delayDS4;
			delay3 <= delayFS4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayB3; delay6 <= delayDS4; delay7 <= delayFS4;
			delay8 <= delayB4; delay9 <= delayDS5; delay10 <= delayFS5;
			delay11 <= delayB5; delay12 <= delayDS6; delay13 <= delayFS6;
			delay14 <= delayB6; delay15 <= delayDS7; delay16 <= delayG7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		
		e_flat_minor: begin
			delay1 <= delayDS3; delay2 <= delayFS4;
			delay3 <= delayAS4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayDS3; delay6 <= delayFS4; delay7 <= delayAS4;
			delay8 <= delayDS4; delay9 <= delayFS5; delay10 <= delayAS5;
			delay11 <= delayDS5; delay12 <= delayFS6; delay13 <= delayAS6;
			delay14 <= delayDS6; delay15 <= delayFS7; delay16 <= delayAS7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		b_flat_minor: begin
			delay1 <= delayAS3; delay2 <= delayCS4;
			delay3 <= delayF4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayAS3; delay6 <= delayCS4; delay7 <= delayF4;
			delay8 <= delayAS4; delay9 <= delayCS5; delay10 <= delayF5;
			delay11 <= delayAS5; delay12 <= delayCS6; delay13 <= delayF6;
			delay14 <= delayAS6; delay15 <= delayCS7; delay16 <= delayF7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		f_minor: begin
			delay1 <= delayF4; delay2 <= delayGS4;
			delay3 <= delayC5; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayF3; delay6 <= delayGS3; delay7 <= delayC4;
			delay8 <= delayF4; delay9 <= delayGS4; delay10 <= delayC5;
			delay11 <= delayF5; delay12 <= delayGS5; delay13 <= delayC6;
			delay14 <= delayF6; delay15 <= delayGS6; delay16 <= delayC7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		c_minor: begin
			delay1 <= delayC4;	delay2 <= delayDS4;
			delay3 <= delayG4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayC3; delay6 <= delayDS3; delay7 <= delayG3;
			delay8 <= delayC4; delay9 <= delayDS4; delay10 <= delayG4;
			delay11 <= delayC5; delay12 <= delayDS5; delay13 <= delayG5;
			delay14 <= delayC6; delay15 <= delayDS6; delay16 <= delayG6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		g_minor: begin
			delay1 <= delayG4; delay2 <= delayAS4;
			delay3 <= delayD5; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayG3; delay6 <= delayAS3; delay7 <= delayD4;
			delay8 <= delayG4; delay9 <= delayAS4; delay10 <= delayD5;
			delay11 <= delayG5; delay12 <= delayAS5; delay13 <= delayD6;
			delay14 <= delayG6; delay15 <= delayAS6; delay16 <= delayD7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		d_minor: begin
			delay1 <= delayDS4; delay2 <= delayF4;
			delay3 <= delayA4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayDS3; delay6 <= delayF3; delay7 <= delayA3;
			delay8 <= delayDS4; delay9 <= delayF4; delay10 <= delayA4;
			delay11 <= delayDS5; delay12 <= delayF5; delay13 <= delayA5;
			delay14 <= delayDS6; delay15 <= delayF6; delay16 <= delayA6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		a_minor: begin
			delay1 <= delayA3; delay2 <= delayC4;
			delay3 <= delayE4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayA3; delay6 <= delayC4; delay7 <= delayE4;
			delay8 <= delayA4; delay9 <= delayC5; delay10 <= delayE5;
			delay11 <= delayA5; delay12 <= delayC6; delay13 <= delayE6;
			delay14 <= delayA6; delay15 <= delayC7; delay16 <= delayE7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		e_minor: begin
			delay1 <= delayE4; delay2 <= delayG4;
			delay3 <= delayB4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayE3; delay6 <= delayG3; delay7 <= delayB3;
			delay8 <= delayE4; delay9 <= delayG4; delay10 <= delayB4;
			delay11 <= delayE5; delay12 <= delayG5; delay13 <= delayB5;
			delay14 <= delayE6; delay15 <= delayG6; delay16 <= delayB6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		b_minor: begin
			delay1 <= delayB3; delay2 <= delayD4;
			delay3 <= delayFS4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayB3; delay6 <= delayD4; delay7 <= delayFS4;
			delay8 <= delayB4; delay9 <= delayD5; delay10 <= delayFS5;
			delay11 <= delayB5; delay12 <= delayD6; delay13 <= delayFS6;
			delay14 <= delayB6; delay15 <= delayD7; delay16 <= delayFS7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		
		e_flat_7th: begin
			delay1 <= delayDS3; delay2 <= delayG3;
			delay3 <= delayAS3; delay4 <= delayCS4;

			// For strum:
			delay5 <= delayDS3; delay6 <= delayG3; delay7 <= delayAS3; delay8 <= delayCS4;
			delay9 <= delayDS4; delay10 <= delayG4; delay11 <= delayAS4; delay12 <= delayCS5;
			delay13 <= delayDS5; delay14 <= delayG5; delay15 <= delayAS5; delay16 <= delayCS6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		b_flat_7th: begin
			delay1 <= delayAS3; delay2 <= delayD4;
			delay3 <= delayF4; delay4 <= delayGS4;

			// For strum:
			delay5 <= delayAS3; delay6 <= delayD4; delay7 <= delayF4; delay8 <= delayGS4;
			delay9 <= delayAS4; delay10 <= delayD5; delay11 <= delayF5; delay12 <= delayGS5;
			delay13 <= delayAS5; delay14 <= delayD6; delay15 <= delayF6; delay16 <= delayGS6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		f_7th: begin
			delay1 <= delayF3; delay2 <= delayA3;
			delay3 <= delayC4; delay4 <= delayDS4;

			// For strum:
			delay5 <= delayF3; delay6 <= delayA3; delay7 <= delayC4; delay8 <= delayDS4;
			delay9 <= delayF4; delay10 <= delayA4; delay11 <= delayC5; delay12 <= delayDS5;
			delay13 <= delayF5; delay14 <= delayA5; delay15 <= delayC6; delay16 <= delayDS6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		c_7th: begin
			delay1 <= delayC3; delay2 <= delayE3;
			delay3 <= delayG3; delay4 <= delayAS3;

			// For strum:
			delay5 <= delayC3; delay6 <= delayE3; delay7 <= delayG3; delay8 <= delayAS3;
			delay9 <= delayC4; delay10 <= delayE4; delay11 <= delayG4; delay12 <= delayAS4;
			delay13 <= delayC5; delay14 <= delayE5; delay15 <= delayG5; delay16 <= delayAS5;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		g_7th: begin
			delay1 <= delayG3; delay2 <= delayB3;
			delay3 <= delayD4; delay4 <= delayF4;

			// For strum:
			delay5 <= delayG3; delay6 <= delayB3; delay7 <= delayD4; delay8 <= delayF4;
			delay9 <= delayG4; delay10 <= delayB4; delay11 <= delayD5; delay12 <= delayF5;
			delay13 <= delayG5; delay14 <= delayB5; delay15 <= delayD6; delay16 <= delayF6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		d_7th: begin
			delay1 <= delayD3; delay2 <= delayFS3;
			delay3 <= delayA3; delay4 <= delayC4;

			// For strum:
			delay5 <= delayD3; delay6 <= delayFS3; delay7 <= delayA3; delay8 <= delayC4;
			delay9 <= delayD4; delay10 <= delayFS4; delay11 <= delayA4; delay12 <= delayC5;
			delay13 <= delayD5; delay14 <= delayFS5; delay15 <= delayA5; delay16 <= delayC6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		a_7th: begin
			delay1 <= delayA3; delay2 <= delayCS4;
			delay3 <= delayE4; delay4 <= delayG4;

			// For strum:
			delay5 <= delayA3; delay6 <= delayCS4; delay7 <= delayE4; delay8 <= delayG4;
			delay9 <= delayA4; delay10 <= delayCS5; delay11 <= delayE5; delay12 <= delayG5;
			delay13 <= delayA5; delay14 <= delayCS6; delay15 <= delayE6; delay16 <= delayG6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		e_7th: begin
			delay1 <= delayE3; delay2 <= delayGS3;
			delay3 <= delayB3; delay4 <= delayD4;

			// For strum:
			delay5 <= delayE3; delay6 <= delayGS3; delay7 <= delayB3; delay8 <= delayD4;
			delay9 <= delayE4; delay10 <= delayGS4; delay11 <= delayB4; delay12 <= delayD5;
			delay13 <= delayE5; delay14 <= delayGS5; delay15 <= delayB5; delay16 <= delayD6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		b_7th: begin
			delay1 <= delayB3; delay2 <= delayDS4;
			delay3 <= delayFS4; delay4 <= delayA4;

			// For strum:
			delay5 <= delayB3; delay6 <= delayDS4; delay7 <= delayFS4; delay8 <= delayA4;
			delay9 <= delayB4; delay10 <= delayDS5; delay11 <= delayFS5; delay12 <= delayA5;
			delay13 <= delayB5; delay14 <= delayDS6; delay15 <= delayFS6; delay16 <= delayA6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end

		// transpose
		d_flat_major: begin
			delay1 <= delayCS3; delay2 <= delayF3;
			delay3 <= delayGS3; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayCS3; delay6 <= delayF3; delay7 <= delayGS3;
			delay8 <= delayCS4; delay9 <= delayF4; delay10 <= delayGS4;
			delay11 <= delayCS5; delay12 <= delayF5; delay13 <= delayGS5;
			delay14 <= delayCS6; delay15 <= delayF6; delay16 <= delayGS6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		f_sharp_major: begin
			delay1 <= delayFS3; delay2 <= delayAS3;
			delay3 <= delayCS4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayFS3; delay6 <= delayAS3; delay7 <= delayCS4;
			delay8 <= delayFS4; delay9 <= delayAS4; delay10 <= delayCS5;
			delay11 <= delayFS5; delay12 <= delayAS5; delay13 <= delayCS6;
			delay14 <= delayFS6; delay15 <= delayAS6; delay16 <= delayCS7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		a_flat_major: begin
			delay1 <= delayGS3; delay2 <= delayC4;
			delay3 <= delayDS4; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayGS3; delay6 <= delayC4; delay7 <= delayDS4;
			delay8 <= delayGS4; delay9 <= delayC5; delay10 <= delayDS5;
			delay11 <= delayGS5; delay12 <= delayC6; delay13 <= delayDS6;
			delay14 <= delayGS6; delay15 <= delayC7; delay16 <= delayDS7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end

		d_flat_minor: begin
			delay1 <= delayCS3; delay2 <= delayE3;
			delay3 <= delayGS3; delay4 <= delayC3; // delay4 don't care

			// For strum:
			delay5 <= delayCS3; delay6 <= delayE3; delay7 <= delayGS3;
			delay8 <= delayCS4; delay9 <= delayE4; delay10 <= delayGS4;
			delay11 <= delayCS5; delay12 <= delayE5; delay13 <= delayGS5;
			delay14 <= delayCS6; delay15 <= delayE6; delay16 <= delayGS6;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		f_sharp_minor: begin
			delay1 <= delayFS3; delay2 <= delayA3;
			delay3 <= delayCS4; delay4 <= delayC3;

			// For strum:
			delay5 <= delayFS3; delay6 <= delayA3; delay7 <= delayCS4;
			delay8 <= delayFS4; delay9 <= delayA4; delay10 <= delayCS5;
			delay11 <= delayFS5; delay12 <= delayA5; delay13 <= delayCS6;
			delay14 <= delayFS6; delay15 <= delayA6; delay16 <= delayCS7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end
		a_flat_minor: begin
			delay1 <= delayGS3; delay2 <= delayB3;
			delay3 <= delayDS4; delay4 <= delayC3;

			// For strum:
			delay5 <= delayGS3; delay6 <= delayB3; delay7 <= delayDS4;
			delay8 <= delayGS4; delay9 <= delayB4; delay10 <= delayDS5;
			delay11 <= delayGS5; delay12 <= delayB5; delay13 <= delayDS6;
			delay14 <= delayGS6; delay15 <= delayB6; delay16 <= delayDS7;

			play_7th <= 1'b0; clear_memory <= 1'b1;
		end

		d_flat_7th: begin
			delay1 <= delayCS3; delay2 <= delayF3;
			delay3 <= delayGS3; delay4 <= delayB3;

			// For strum:
			delay5 <= delayCS3; delay6 <= delayF3; delay7 <= delayGS3; delay8 <= delayB3;
			delay9 <= delayCS4; delay10 <= delayF4; delay11 <= delayGS4; delay12 <= delayB4;
			delay13 <= delayCS5; delay14 <= delayF5; delay15 <= delayGS5; delay16 <= delayB5;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		f_sharp_7th: begin
			delay1 <= delayFS3; delay2 <= delayAS3;
			delay3 <= delayCS4; delay4 <= delayE4;

			// For strum:
			delay5 <= delayFS3; delay6 <= delayAS3; delay7 <= delayCS4; delay8 <= delayE4;
			delay9 <= delayFS4; delay10 <= delayAS4; delay11 <= delayCS5; delay12 <= delayE5;
			delay13 <= delayFS5; delay14 <= delayAS5; delay15 <= delayCS6; delay16 <= delayE6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		a_flat_7th: begin
			delay1 <= delayGS3; delay2 <= delayC4;
			delay3 <= delayDS4; delay4 <= delayFS4;

			// For strum:
			delay5 <= delayGS3; delay6 <= delayC4; delay7 <= delayDS4; delay8 <= delayFS4;
			delay9 <= delayGS4; delay10 <= delayC5; delay11 <= delayDS5; delay12 <= delayFS5;
			delay13 <= delayGS5; delay14 <= delayC6; delay15 <= delayDS6; delay16 <= delayFS6;

			play_7th <= 1'b1; clear_memory <= 1'b1;
		end
		
		default: begin
			delay1 <= delay1; delay2 <= delay2; delay3 <= delay3; delay4 <= delay4;
			delay5 <= delay5; delay6 <= delay6; delay7 <= delay7; delay8 <= delay8;
			delay9 <= delay9; delay10 <= delay10; delay11 <= delay11; delay12 <= delay12;
			delay13 <= delay13; delay14 <= delay14; delay15 <= delay15; delay16 <= delay16;
			clear_memory <= 1'b0;
		end
	endcase
end


always @(*) begin
    play_one    = strum_signal[0];
    play_two    = strum_signal[1];
    play_three  = strum_signal[2];
    play_four   = strum_signal[3];
    play_five   = strum_signal[4];
    play_six    = strum_signal[5];
    play_seven  = strum_signal[6];
    play_eight  = strum_signal[7];
    play_nine   = strum_signal[8];
    play_zero   = strum_signal[9];
    play_hyphen = strum_signal[10];
    play_equal  = strum_signal[11];
end


wire [31:0] sound1 = snd1 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound2 = snd2 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound3 = snd3 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound4 = snd4 ? 32'd10000000 : -32'd10000000;

wire [31:0] sound5 = snd5 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound6 = snd6 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound7 = snd7 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound8 = snd8 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound9 = snd9 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound10 = snd10 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound11 = snd11 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound12 = snd12 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound13 = snd13 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound14 = snd14 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound15 = snd15 ? 32'd10000000 : -32'd10000000;
wire [31:0] sound16 = snd16 ? 32'd10000000 : -32'd10000000;


wire [31:0] chord = mute ? 32'd0 : play_7th ? (sound1 + sound2 + sound3 + sound4) : (sound1 + sound2 + sound3);
reg [31:0] strum;

always @(*) begin
	strum = 32'd0;
	if (!mute) begin
		if (play_one) strum = strum + sound5;
		if (play_two) strum = strum + sound6;
		if (play_three) strum = strum + sound7;
		if (play_four) strum = strum + sound8;
		if (play_five) strum = strum + sound9;
		if (play_six) strum = strum + sound10;
		if (play_seven) strum = strum + sound11;
		if (play_eight) strum = strum + sound12;
		if (play_nine) strum = strum + sound13;
		if (play_zero) strum = strum + sound14;
		if (play_hyphen) strum = strum + sound15;
		if (play_equal) strum = strum + sound16;
	end
end


assign read_audio_in			= audio_in_available & audio_out_allowed;

assign left_channel_audio_out	= left_channel_audio_in + chord + strum;
assign right_channel_audio_out	= right_channel_audio_in + chord + strum;
assign write_audio_out			= audio_in_available & audio_out_allowed & clear_memory;

/*****************************************************************************
 *                              Internal Modules                             *
 *****************************************************************************/

Audio_Controller Audio_Controller (
	// Inputs
	.CLOCK_50						(CLOCK_50),
	.reset						(~KEY[0]),

	.clear_audio_in_memory		(),
	.read_audio_in				(read_audio_in),
	
	.clear_audio_out_memory		(),
	.left_channel_audio_out		(left_channel_audio_out),
	.right_channel_audio_out	(right_channel_audio_out),
	.write_audio_out			(write_audio_out),

	.AUD_ADCDAT					(AUD_ADCDAT),

	// Bidirectionals
	.AUD_BCLK					(AUD_BCLK),
	.AUD_ADCLRCK				(AUD_ADCLRCK),
	.AUD_DACLRCK				(AUD_DACLRCK),


	// Outputs
	.audio_in_available			(audio_in_available),
	.left_channel_audio_in		(left_channel_audio_in),
	.right_channel_audio_in		(right_channel_audio_in),

	.audio_out_allowed			(audio_out_allowed),

	.AUD_XCK					(AUD_XCK),
	.AUD_DACDAT					(AUD_DACDAT)

);

avconf #(.USE_MIC_INPUT(1)) avc (
	.FPGA_I2C_SCLK					(FPGA_I2C_SCLK),
	.FPGA_I2C_SDAT					(FPGA_I2C_SDAT),
	.CLOCK_50					(CLOCK_50),
	.reset						(~KEY[0])
);

endmodule

