`timescale 1ns / 1ps

module SR_LATCH(
    input s,
    input r,
    output   q,
    output   q_bar
 );
 
 nand g0 (q,s,q_bar);
 nand g1 (q_bar,r,q);

endmodule


module SR_LATCH_tb;

    reg s, r;

    wire q, q_bar;

    SR_LATCH uut (
        .s(s),
        .r(r),
        .q(q),
        .q_bar(q_bar)
    );

    initial
    begin

        $monitor("Time=%0t | S=%b | R=%b | Q=%b | Q_bar=%b",
                  $time, s, r, q, q_bar);

        s = 1'b1; r = 1'b0; #10;

        s = 1'b0; r = 1'b0; #10;

        s = 1'b0; r = 1'b1; #10;

        s = 1'b0; r = 1'b0; #10;

        s = 1'b1; r = 1'b0; #10;

        s = 1'b1; r = 1'b1; #10;

        s = 1'b0; r = 1'b1; #10;

        s = 1'b0; r = 1'b0; #10;
        
        s = 1'b1; r = 1'b0; #10;

        s = 1'b1; r = 1'b1; #10;

        $finish;

    end

endmodule
