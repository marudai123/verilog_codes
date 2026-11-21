`timescale 1ns / 1ps

module priority_encoder8to3(
    input [7:0] d,
    output reg [2:0] y,
    output valid_ip
    );

    assign valid_ip = |d;

    always @(*)
    begin
        y = 3'b000;

        casez(d)
            8'b1???????: y = 3'b000;
            8'b01??????: y = 3'b001;
            8'b001?????: y = 3'b010;
            8'b0001????: y = 3'b011;
            8'b00001???: y = 3'b100;
            8'b000001??: y = 3'b101;
            8'b0000001?: y = 3'b110;
            8'b00000001: y = 3'b111;
            default:     y = 3'b000;
        endcase
    end

endmodule


`timescale 1ns / 1ps

module encoders_tb;

    reg [7:0] d;

    wire [2:0] y;
    wire valid_ip;

    priority_encoder8to3 uut (
        .d(d),
        .y(y),
        .valid_ip(valid_ip)
    );

    initial
    begin

        $monitor("Time=%0t | d=%b | y=%b | valid_ip=%b",
                  $time, d, y, valid_ip);

        d = 8'b00000000; #10;
        d = 8'b10000000; #10;
        d = 8'b11000000; #10;
        d = 8'b01000000; #10;
        d = 8'b01100000; #10;
        d = 8'b00100000; #10;
        d = 8'b00010000; #10;
        d = 8'b00001000; #10;
        d = 8'b00000100; #10;
        d = 8'b00000010; #10;
        d = 8'b00000001; #10;
        d = 8'b11111111; #10;

        $finish;

    end

endmodule