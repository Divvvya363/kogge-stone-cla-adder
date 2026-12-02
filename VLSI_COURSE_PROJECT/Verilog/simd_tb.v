`timescale 1ns/ 1ps
module simd_tb;

    reg [7:0] A;
    reg [7:0] B;
    reg cin_l;
    reg cin_u;
    reg mode;
    wire [7:0] sum;
    wire cout_l;
    wire cout_u;
    simd dut(.A(A),.B(B),.cin_l(cin_l),.cin_u(cin_u),.mode(mode),.sum(sum),.cout_l(cout_l),.cout_u(cout_u));

    initial begin
        $dumpfile("simd_tb.vcd");
        $dumpvars(0,simd_tb);


       mode=1'b0; cin_l=1'b0; cin_u=1'b0; A=8'h15; B=8'h23; #10;

       check(8'h38, 1'b0,1'b0);

       mode=1'b0;cin_l=1'b1; cin_u=1'b0; A=8'h0F; B= 8'h00; #10;
        check(8'h10, 1'b1,1'b0);
        mode=1'b0; cin_l=1'b1; cin_u=1'b0; A=8'hFF; B=8'h01; #10;
        check(8'h01,1'b1, 1'b1);

        mode=1'b1; cin_l=1'b0; cin_u=1'b0;A=8'h32;B=8'h45; #10;
        check(8'h77,1'b0,1'b0);

        mode =1'b1; cin_l=1'b1; cin_u=1'b0; A=8'h0F; B=8'h00; #10;
        check(8'h00,1'b1,1'b0);

        mode=1'b1; cin_l=1'b1; cin_u=1'b1; A=8'hF8; B=8'h19; #10;
        check(8'h12, 1'b1,1'b1);

        $finish;

    end

    task check(input [7:0] exp_sum, input exp_cout_l, input exp_cout_u);

        begin 
            if(sum === exp_sum && cout_l === exp_cout_l && cout_u === exp_cout_u ) begin
                $display(" %4t ns| %b| 0x%h| 0x%h| %b| %b| 0x%h| %b|%b| works",
                $time, mode, A, B, cin_l, cin_u, sum, cout_l, cout_u);
            end else begin 
                $display("doesn't works fahhh");
            end
        end
   endtask

endmodule    