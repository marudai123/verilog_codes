module sr_ff (
    input  wire clk,
    input  wire rst,
    input  wire s,
    input  wire r,
    output reg  q,
    output wire qbar
);
    assign qbar = ~q;

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({s, r})
                2'b00: q <= q;     
                2'b01: q <= 1'b0;  
                2'b10: q <= 1'b1;   
                2'b11: q <= 1'bx;  
            endcase
        end
    end
endmodule

`timescale 1ns/1ps

module tb_sr_ff;
    reg clk, rst, s, r;
    wire q, qbar;

    sr_ff dut (.clk(clk), .rst(rst), .s(s), .r(r), .q(q), .qbar(qbar));

    always #5 clk = ~clk;

    initial begin
        $monitor("t=%0t rst=%b s=%b r=%b q=%b qbar=%b", 
        $time, rst, s, r, q, qbar);
        
        clk = 0; rst = 1; s = 0; r = 0;

        #10 rst = 0; s = 1; r = 0;   
        #10 s = 0; r = 0;            
        #10 s = 0; r = 1;            
        #10 s = 0; r = 0;            
        #10 s = 1; r = 1;            
        #10 s = 1; r = 0;            
        #10 $finish;
    end
endmodule