`timescale 1ns / 1ps

module fpa_tb();

reg [2:0] e_a, e_b;
reg [3:0] a, b;
wire [3:0] c;
wire [3:0] e;

fpa uut(
.a(a),
.b(b),
.e_a(e_a),
.e_b(e_b),
.c(c),
.e(e)
);

initial begin

$monitor("Time=%0t  A=1.%b (E=%d) + B=1.%b (E=%d) => Coeff=%b, Exp=%d",
         $time,a,e_a,b,e_b,c,e);

// Test Case 1
e_a = 3'b101;
a   = 4'b0000;

e_b = 3'b011;
b   = 4'b1000;

#10;

// Test Case 2
e_a = 3'b111;
a   = 4'b1111;

e_b = 3'b111;
b   = 4'b1111;

#10;

// Test Case 3
e_a = 3'b011;
a   = 4'b0101;

e_b = 3'b011;
b   = 4'b0101;

#10;

// Test Case 4
e_a = 3'b101;
a   = 4'b0000;

e_b = 3'b001;
b   = 4'b0001;

#10;

$stop;

end

endmodule