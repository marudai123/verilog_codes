`timescale 1ns / 1ps

module JK_FF(
    input j,
    input k,
    input clk,
    input rst,
    output reg q,
    output q_bar
);

    always @(posedge clk)
    begin
        if(rst)
            q <= 1'b0;
        else
        begin
            case({j,k})
                2'b00: q <= q;      
                2'b01: q <= 1'b0;  
                2'b10: q <= 1'b1;  
                2'b11: q <= ~q;     
            endcase
        end
    end

    assign q_bar = ~q;

endmodule

`timescale 1ns / 1ps

module JK_FF_tb;

    reg j, k, clk, rst;
    wire q, q_bar;

    JK_FF uut (
        .j(j),
        .k(k),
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

        $monitor("Time=%0t | CLK=%b | RST=%b | J=%b | K=%b | Q=%b | Q_bar=%b",
                  $time, clk, rst, j, k, q, q_bar);

        rst = 1; j = 0; k = 0; #10;
        rst = 0;

        j = 0; k = 0; #10; 
        j = 0; k = 1; #10; 
        j = 1; k = 0; #10; 
        j = 1; k = 1; #20; 
        j = 0; k = 0; #10; 

        rst = 1; #10;     

        $finish;
    end

endmodule