module cla_4bit(input [3:0] A,input [3:0] B,input cin, output reg [3:0] sum, output reg cout);

reg [3:0] P;
reg [3:0] G;
reg [4:0] C;

always @(*) begin
    G=A & B;
    P=A ^ B;
    C[0]=cin;
    C[1]=G[0] |( P[0] & C[0]);
    C[2]=G[1] | (P[1] & G[0]) | (P[1] & P[0] & C[0]);
    C[3]=G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] &C[0]);
    C[4]=G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0])| (P[3] & P[2] &P[1]&P[0]&C[0]);
    sum = P^ C[3:0];

    cout=C[4];
 end

endmodule