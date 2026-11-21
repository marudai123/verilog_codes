`timescale 1ns / 1ps

module encoder8to3(
    input[0:7] d,
    input en,
    output reg [0:2] y
    );
    
    always@(*)
    begin
    y = 3'b000;
    if(en)
    begin
    case(d)
    8'b10000000 : y =3'b000;
    8'b01000000 : y =3'b001;
    8'b00100000 : y =3'b010;
    8'b00010000 : y =3'b011;
    8'b00001000 : y =3'b100;
    8'b00000100 : y =3'b101;
    8'b00000010 : y =3'b110;
    8'b00000001 : y =3'b111;
    default     : y =3'b000;
    endcase
    end 
    
    else
    y = 3'b000;
    end
      
endmodule


`timescale 1ns / 1ps

module encoders_tb;

    
    reg [0:7] d;
    reg en;

    wire [0:2] y;

    
    encoder8to3 dut (
        .d(d),
        .en(en),
        .y(y)
    );

 
    initial
    begin
        
        en = 1'b1;

        d = 8'b10000000; #10;
        d = 8'b01000000; #10;
        d = 8'b00100000; #10;
        d = 8'b00010000; #10;
        d = 8'b00001000; #10;
        d = 8'b00000100; #10;
        d = 8'b00000010; #10;
        d = 8'b00000001; #10;

        
        d = 8'b00000000; #10;
        d = 8'b11000000; #10;

       
        en = 1'b0;

        d = 8'b10000000; #10;
        d = 8'b00000001; #10;

        $finish;
    end

   
    initial
    begin
        $monitor("Time=%0t | EN=%b | D=%b | Y=%b",
                 $time, en, d, y);
    end

endmodule