`timescale 1ns / 1ps

module D_FF(
input d,
input clk,
input rst,
output reg q,
output q_bar
 );
  
always@(posedge clk)

begin
    if(rst)
    q<=1'b0;
    else
    q<=d;
end

assign q_bar = ~q;

endmodule

`timescale 1ns / 1ps

module D_FF_tb;

    reg d;
    reg clk;
    reg rst;

    wire q;
    wire q_bar;

    D_FF uut (
        .d(d),
        .clk(clk),
        .rst(rst),
        .q(q),
        .q_bar(q_bar)
    );

  
    initial
        clk = 1'b0;

    always #5 clk = ~clk;

    initial
    begin

        $monitor("Time=%0t | CLK=%b | RST=%b | D=%b | Q=%b | Q_bar=%b",
                  $time, clk, rst, d, q, q_bar);

       
        d = 0;
        rst = 1;
        #10;
        rst = 0;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        rst = 1;
        #10;
        rst = 0;
        d = 1;
        #10;
        d = 0;
        #10;
        $finish;
    end

endmodule
