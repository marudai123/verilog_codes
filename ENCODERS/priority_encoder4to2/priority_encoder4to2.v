`timescale 1ns / 1ps

module priority_encoder4to2(
    input [3:0] d,
    output reg [1:0] y,
    output valid_ip
);

    assign valid_ip = |d;

    always @(*) begin
        y = 2'b00;

        casez(d)
            4'b1???:  y = 2'b00;
            4'b01??:  y = 2'b01;
            4'b001?:  y = 2'b10;
            4'b0001:  y = 2'b11;
            default:  y = 2'b00;
        endcase
    end

endmodule

`timescale 1ns / 1ps

module encoders_tb;

    reg [3:0] d;

    wire [1:0] y;
    wire valid_ip;

    priority_encoder4to2 uut (
        .d(d),
        .y(y),
        .valid_ip(valid_ip)
    );

    initial begin

        $monitor("Time=%0t | d=%b | y=%b | valid_ip=%b",
                  $time, d, y, valid_ip);

        d = 4'b0000; #10;
        d = 4'b1000; #10;
        d = 4'b1100; #10;
        d = 4'b0100; #10;
        d = 4'b0110; #10;
        d = 4'b0010; #10;
        d = 4'b0011; #10;
        d = 4'b0001; #10;
        d = 4'b1111; #10;

        $finish;

    end

endmodule