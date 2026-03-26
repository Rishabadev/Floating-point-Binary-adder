`timescale 1ns / 1ps

module fpa(
input [3:0] a,
input [3:0] b,
input [2:0] e_a,
input [2:0] e_b,
output reg [3:0] c,
output reg [3:0] e
);

reg [4:0] a_shifted, b_shifted;
reg [5:0] sum;
reg [3:0] exp_diff;

always @(*) begin

    c = 4'b0000;
    e = 4'b0000;

    
    a_shifted = {1'b1, a};
    b_shifted = {1'b1, b};

  
    if(e_a > e_b) begin
        exp_diff = e_a - e_b;
        b_shifted = b_shifted >> exp_diff;
        e = e_a;
    end
    else begin
        exp_diff = e_b - e_a;
        a_shifted = a_shifted >> exp_diff;
        e = e_b;
    end

    
    sum = a_shifted + b_shifted;

  
    if(sum[5] == 1) begin
        sum = sum >> 1;
        e = e + 1;
    end

    while(sum[4] == 0 && e > 0) begin
        sum = sum << 1;
        e = e - 1;
    end

  
    c = sum[3:0];

end

endmodule