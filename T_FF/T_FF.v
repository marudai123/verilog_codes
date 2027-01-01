`timescale 1ns / 1ps

module T_FF(
    input t,
    input clk,
    input rst,
    output reg q,
    output q_bar
);

    always @(posedge clk)
    begin
        if(rst)
            q <= 1'b0;
        else if(t)
            q <= ~q;
        else
            q <= q;
    end

    assign q_bar = ~q;

endmodule

`timescale 1ns / 1ps

module T_FF_tb;

    reg t, clk, rst;
    wire q, q_bar;

    T_FF uut (
        .t(t),
        .clk(clk),
        .rst(rst),
        .q(q),
        .q_bar(q_bar)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | CLK=%b | RST=%b | T=%b | Q=%b | Q_bar=%b",
                  $time, clk, rst, t, q, q_bar);

        rst = 1; t = 0; #10;
        rst = 0; t = 0; #10;
        t = 1; #20;
        t = 0; #10;
        t = 1; #20;
        rst = 1; #10;
        rst = 0; t = 1; #20;

        $finish;
    end

endmodule