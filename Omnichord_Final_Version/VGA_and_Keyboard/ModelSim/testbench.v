`timescale 1 ns / 1 ns

module testbench ();

    reg clock;
    reg reset;
    wire q_signal, write;
    wire [7:0] x, y;
    wire [8:0] color;

    drawkey dut (.CLOCK_50(clock), .Resetn(reset), .x_BG(x), .y_BG(y), .color(color), .write(write), .q_signal(q_signal));

    initial begin
        clock = 1'b0;
        reset = 1'b0;

        #10 reset = 1'b1;

        #400 $finish;
    end

    initial 
        begin
        forever #5 clock = ~clock;
        end

endmodule