`timescale 1ns / 1ps

module D_LATCH(
input d,
input clk,
output reg q,
output q_bar
 );
  
always@(*)

begin
    if(clk)
        q = d;
end

assign q_bar = ~q;

endmodule

`timescale 1ns / 1ps

module D_LATCH_tb;

    reg d;
    reg clk;

    wire q;
    wire q_bar;

    D_LATCH uut (
        .d(d),
        .clk(clk),
        .q(q),
        .q_bar(q_bar)
    );

    initial
    begin

        $monitor("Time=%0t | CLK=%b | D=%b | Q=%b | Q_bar=%b",
                  $time, clk, d, q, q_bar);
        clk = 0;
        d = 0;
        #10;
        clk = 1;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        clk = 0;
        #5;
        d = 1;
        #10;
        d = 0;
        #10;
        clk = 1;
        #10;
        d = 1;
        #10;
        clk = 0;
        #5;
        d = 0;
        #10;

        $finish;

    end

endmodule


