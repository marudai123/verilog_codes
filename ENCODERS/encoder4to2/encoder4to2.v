`timescale 1ns / 1ps

module encoder4to2(
    input[0:3] d,
    input en,
    output reg [0:1] y
    );
    
    always@(*)
    begin
    y = 2'b00;
    if(en)
    begin
    case(d)
    4'b1000 : y =2'b00;
    4'b0100 : y =2'b01;
    4'b0010 : y =2'b10;
    4'b0001 : y =2'b11;
    default : y =2'b00;
    endcase
    end 
    
    else
    y = 2'b00;
    end
      
endmodule


`timescale 1ns / 1ps

module encoders_tb;

   
    reg [0:3] d;
    reg en;

    wire [0:1] y;

   
    encoder4to2 dut(
        .d(d),
        .en(en),
        .y(y)
    );

  
    initial
    begin
       
        en = 1'b1;

        d = 4'b1000; #10;
        d = 4'b0100; #10;
        d = 4'b0010; #10;
        d = 4'b0001; #10;

        
        d = 4'b0000; #10;
        d = 4'b1100; #10;

       
        en = 1'b0;

        d = 4'b1000; #10;
        d = 4'b0100; #10;

        $finish;
    end

   
    initial
    begin
        $monitor("Time=%0t | EN=%b | D=%b | Y=%b",
                 $time, en, d, y);
    end

endmodule
