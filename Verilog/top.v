module top (
    input  [15:0] sw,
    input  [2:0]  btn,
    output [9:0]  led,
    output        dso_out
);
    wire [7:0] sum;
    wire       cout_l;
    wire       cout_u;

    simd uut (
        .A      (sw[7:0]),
        .B      (sw[15:8]),
        .cin_l  (btn[0]),
        .cin_u  (btn[1]),
        .mode   (btn[2]),
        .sum    (sum),
        .cout_l (cout_l),
        .cout_u (cout_u)
    );

    assign led[7:0] = sum;
    assign led[8]   = cout_l;
    assign led[9]   = cout_u;
    assign dso_out  = cout_u;
endmodule
