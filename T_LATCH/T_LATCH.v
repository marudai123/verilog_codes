`timescale 1ns / 1ps

module T_LATCH(
    input  t,
    input  clk,
    input  rst,
    output reg q,
    output     q_bar
    );

    always @(clk or t or rst)
    begin
        if (rst)
            q <= 1'b0;
        else if (clk && t)
            q <= ~q;
    end

    assign q_bar = ~q;

endmodule


`timescale 1ns / 1ps
 
module tb_T_LATCH;
 
    reg  t;
    reg  clk;
    reg  rst;
    wire q;
    wire q_bar;
 
    T_LATCH uut (
        .t(t),
        .clk(clk),
        .rst(rst),
        .q(q),
        .q_bar(q_bar)
    );
 
    initial begin
        $monitor("time=%0t rst=%b clk=%b t=%b q=%b q_bar=%b", $time, rst, clk, t, q, q_bar);
 
  
        rst = 1; clk = 0; t = 0;
        #10 rst = 0;
 
      
        #10 t = 1;
        #10;
 
        
        #10 clk = 1;
        #10;
 
       
        #10 t = 0;
        #10 t = 1;
        #10;
 
        
        #10 clk = 0;
        #10 t = 0;
        #10 t = 1;
        #10;
 
       
        #10 rst = 1;
        #10 rst = 0;
 
        #20 $finish;
    end
endmodule 
