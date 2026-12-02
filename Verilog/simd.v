module simd (input [7:0] A,input [7:0] B, input cin_l, cin_u, mode, output [7:0] sum, output cout_l, cout_u );

wire c4_l;
wire cin_upper_eff;
cla_4bit cla_l(.A(A[3:0]),.B(B[3:0]),.cin(cin_l),.sum(sum[3:0]),.cout(c4_l));

assign cin_upper_eff=mode?cin_u:c4_l;
cla_4bit cla_u(.A(A[7:4]),.B(B[7:4]),.cin(cin_upper_eff),.sum(sum[7:4]),.cout(cout_u));
assign cout_l=c4_l;



endmodule