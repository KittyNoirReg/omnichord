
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
		e_flat_major: begin delay1 <= delayDS4; delay2 <= delayG4; delay3 <= delayAS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		b_flat_major: begin delay1 <= delayAS4; delay2 <= delayD4; delay3 <= delayF4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		f_major: begin delay1 <= delayF4; delay2 <= delayA4; delay3 <= delayC5; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		c_major: begin delay1 <= delayC4; delay2 <= delayE4; delay3 <= delayG4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		g_major: begin delay1 <= delayG4; delay2 <= delayB4; delay3 <= delayD5; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		d_major: begin delay1 <= delayD4; delay2 <= delayFS4; delay3 <= delayA4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		a_major: begin delay1 <= delayA3; delay2 <= delayCS4; delay3 <= delayE4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		e_major: begin delay1 <= delayE4; delay2 <= delayGS4; delay3 <= delayB4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		b_major: begin delay1 <= delayB3; delay2 <= delayDS4; delay3 <= delayFS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		
		e_flat_minor: begin delay1 <= delayDS3; delay2 <= delayFS4; delay3 <= delayAS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		b_flat_minor: begin delay1 <= delayAS3; delay2 <= delayCS4; delay3 <= delayF4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		f_minor: begin delay1 <= delayF4;	delay2 <= delayGS4; delay3 <= delayC5; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		c_minor: begin delay1 <= delayC4;	delay2 <= delayDS4;	delay3 <= delayG4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		g_minor: begin delay1 <= delayG4;	delay2 <= delayAS4;	delay3 <= delayD5; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		d_minor: begin delay1 <= delayDS4; delay2 <= delayF4;	delay3 <= delayA4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		a_minor: begin delay1 <= delayA3; delay2 <= delayC4; delay3 <= delayE4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		e_minor: begin delay1 <= delayE4; delay2 <= delayG4; delay3 <= delayB4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		b_minor: begin delay1 <= delayB3; delay2 <= delayD4; delay3 <= delayFS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		
		e_flat_7th: begin delay1 <= delayDS3; delay2 <= delayG3; delay3 <= delayAS3; delay4 <= delayCS4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		b_flat_7th: begin delay1 <= delayAS3; delay2 <= delayD4; delay3 <= delayF4; delay4 <= delayGS4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		f_7th: begin delay1 <= delayF3; delay2 <= delayA3; delay3 <= delayC4; delay4 <= delayDS4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		c_7th: begin delay1 <= delayC3; delay2 <= delayE3; delay3 <= delayG3; delay4 <= delayAS3; play_7th <= 1'b1; clear_memory <= 1'b1; end
		g_7th: begin delay1 <= delayG3; delay2 <= delayB3; delay3 <= delayD4; delay4 <= delayF4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		d_7th: begin delay1 <= delayD3; delay2 <= delayFS3; delay3 <= delayA3; delay4 <= delayC4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		a_7th: begin delay1 <= delayA3; delay2 <= delayCS4; delay3 <= delayE4; delay4 <= delayG4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		e_7th: begin delay1 <= delayE3; delay2 <= delayGS3; delay3 <= delayB3; delay4 <= delayD4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		b_7th: begin delay1 <= delayB3; delay2 <= delayDS4; delay3 <= delayFS4; delay4 <= delayA4; play_7th <= 1'b1; clear_memory <= 1'b1; end

		// transpose
		d_flat_major: begin delay1 <= delayCS3; delay2 <= delayF3; delay3 <= delayGS3; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		f_sharp_major: begin delay1 <= delayFS3; delay2 <= delayAS3; delay3 <= delayCS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		a_flat_major: begin delay1 <= delayGS3; delay2 <= delayC4; delay3 <= delayDS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end

		d_flat_minor: begin delay1 <= delayCS3; delay2 <= delayE3; delay3 <= delayGS3; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		f_sharp_minor: begin delay1 <= delayFS3; delay2 <= delayA3; delay3 <= delayCS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end
		a_flat_minor: begin delay1 <= delayGS3; delay2 <= delayB3; delay3 <= delayDS4; delay4 <= delayC3; play_7th <= 1'b0; clear_memory <= 1'b1; end

		d_flat_7th: begin delay1 <= delayCS3; delay2 <= delayF3; delay3 <= delayGS3; delay4 <= delayB3; play_7th <= 1'b1; clear_memory <= 1'b1; end
		f_sharp_7th: begin delay1 <= delayFS3; delay2 <= delayAS3; delay3 <= delayCS4; delay4 <= delayE4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		a_flat_7th: begin delay1 <= delayGS3; delay2 <= delayC4; delay3 <= delayDS4; delay4 <= delayFS4; play_7th <= 1'b1; clear_memory <= 1'b1; end
		
		default: begin delay1 <= delay1; delay2 <= delay2; delay3 <= delay3; delay4 <= delay4; clear_memory <= 1'b0; end
	endcase
end



// always @ (*) begin
// 	delay5 <= (strum_signal[0] ? delayC3 : delay5);
//    play_one <= (strum_signal[0] ? 1'b1 : 1'b0);
// 	delay6 <= (strum_signal[1] ? delayE3 : delay6); play_two <= (strum_signal[1] ? 1'b1 : 1'b0);
// 	delay7 <= (strum_signal[2] ? delayG3 : delay7); play_three <= (strum_signal[2] ? 1'b1 : 1'b0);
// 	delay8 <= (strum_signal[3] ? delayC4 : delay8); play_four <= (strum_signal[3] ? 1'b1 : 1'b0);
// 	delay9 <= (strum_signal[4] ? delayE4 : delay9); play_five <= (strum_signal[4] ? 1'b1 : 1'b0);
// 	delay10 <= (strum_signal[5] ? delayG4 : delay10); play_six <= (strum_signal[5] ? 1'b1 : 1'b0);
// 	delay11 <= (strum_signal[6] ? delayC5 : delay11); play_seven <= (strum_signal[6] ? 1'b1 : 1'b0);
// 	delay12 <= (strum_signal[7] ? delayE5 : delay12); play_eight <= (strum_signal[7] ? 1'b1 : 1'b0);
// 	delay13 <= (strum_signal[8] ? delayG5 : delay13); play_nine <= (strum_signal[8] ? 1'b1 : 1'b0);
// 	delay14 <= (strum_signal[9] ? delayC6 : delay14); play_zero <= (strum_signal[9] ? 1'b1 : 1'b0);
// 	delay15 <= (strum_signal[10] ? delayG5 : delay15); play_hyphen <= (strum_signal[10] ? 1'b1 : 1'b0);
// 	delay16 <= (strum_signal[11] ? delayE5 : delay16); play_equal <= (strum_signal[11] ? 1'b1 : 1'b0);
// end



always @ (*)
	case (strum_signal)
		12'b000000000001: begin delay5 <= delayC3; play_one <= 1'b1; end
		12'b000000000010: begin delay6 <= delayE3; play_two <= 1'b1; end
		12'b000000000100: begin delay7 <= delayG3; play_three <= 1'b1; end
		12'b000000001000: begin delay8 <= delayC4; play_four <= 1'b1; end
		12'b000000010000: begin delay9 <= delayE4; play_five <= 1'b1; end
		12'b000000100000: begin delay10 <= delayG4; play_six <= 1'b1; end
		12'b000001000000: begin delay11 <= delayC5; play_seven <= 1'b1; end
		12'b000010000000: begin delay12 <= delayE5; play_eight <= 1'b1; end
		12'b000100000000: begin delay13 <= delayG5; play_nine <= 1'b1; end
		12'b001000000000: begin delay14 <= delayC6; play_zero <= 1'b1; end
		12'b010000000000: begin delay15 <= delayE5; play_hyphen <= 1'b1; end
		12'b100000000000: begin delay16 <= delayG5; play_equal <= 1'b1; end

		default: begin  delay5 <= delay5; delay6 <= delay6; delay7 <= delay7;
						delay8 <= delay8; delay9 <= delay9; delay10 <= delay10;
						delay11 <= delay11; delay12 <= delay12; delay13 <= delay13;
						delay14 <= delay14; delay15 <= delay15; delay16 <= delay16;
						play_one <= 1'b0; play_two <= 1'b0; play_three <= 1'b0; play_four <= 1'b0;
						play_five <= 1'b0; play_six <= 1'b0; play_seven <= 1'b0; play_eight <= 1'b0;
						play_nine <= 1'b0; play_zero <= 1'b0; play_hyphen <= 1'b0; play_equal <= 1'b0;
				end
	endcase



		
		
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



// wire [31:0] chord = mute ? 32'd0 : play_7th ? (sound1 + sound2 + sound3 + sound4) : (sound1 + sound2 + sound3);
// wire [31:0] strum = mute ? 32'd0 : play_one ? sound5 : play_two ? sound6 : play_three ? sound7 : play_four ? sound8 : play_five ? sound9 :
// 							play_six ? sound10 : play_seven ? sound11 : play_eight ? sound12 : play_nine ? sound13 : play_zero ? sound14 : play_hyphen ? sound15 : play_equal ? sound16 : 32'd0;

// wire [31:0] chord = mute ? 32'd0 : play_one ? sound5 : play_two ? sound6 : play_three ? sound7 : play_four ? sound8 : play_five ? sound9 :
// 							play_six ? sound10 : play_seven ? sound11 : play_eight ? sound12 : play_nine ? sound13 : play_zero ? sound14 : play_hyphen ? sound15 : play_equal ? sound16 : 32'd0;

reg [31:0] chord;
reg [31:0] strum;

always @(*) begin
	if (mute) begin
		chord <= 32'd0;
	end else if (play_7th) begin
		chord <= sound1 + sound2 + sound3 + sound4;
	end else begin
		chord <= sound1 + sound2 + sound3;
	end
end


// always @(*) begin
// 	if (mute) strum <= 32'd0;
// 	if (play_one) strum <= strum + sound5; else strum <= strum;
// 	if (play_two) strum <= strum + sound6; else strum <= strum;
// 	if (play_three) strum <= strum + sound7; else strum <= strum;
// 	if (play_four) strum <= strum + sound8; else strum <= strum;
// 	if (play_five) strum <= strum + sound9; else strum <= strum;
// 	if (play_six) strum <= strum + sound10; else strum <= strum;
// 	if (play_seven) strum <= strum + sound11; else strum <= strum;
// 	if (play_eight) strum <= strum + sound12; else strum <= strum;
// 	if (play_nine) strum <= strum + sound13; else strum <= strum;
// 	if (play_zero) strum <= strum + sound14; else strum <= strum;
// 	if (play_hyphen) strum <= strum + sound15; else strum <= strum;
// 	if (play_equal) strum <= strum + sound16; else strum <= strum;
// end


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

