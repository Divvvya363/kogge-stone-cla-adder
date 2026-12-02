`timescale 1ns/ 1ps

module cla_4bit_tb;
reg [3:0] A;
reg [3:0] B;
reg cin;
wire [3:0]sum;
wire cout;
cla_4bit dut(.A(A),.B(B),.cin(cin),.sum(sum),.cout(cout));
initial begin 

    $dumpfile("cla_4bit_tb.vcd");
    $dumpvars(0,cla_4bit_tb);

    A=4'b0000; B=4'b0000; cin=1'b0; #10;
    check(4'b0000, 1'b0);
    A=4'b0101; B=4'b0010;cin=1'b0; #10;
    check(4'b0111, 1'b0);
    A=4'b0001; B=4'b0001;cin=1'b0; #10;
    check(4'b0010, 1'b0);
    A=4'b1010; B=4'b0101; cin=1'b1; #10;
    check(4'b0000, 1'b1);
    A=4'b1000; B=4'b1000; cin=1'b0; #10;
    check(4'b0000, 1'b1);
    A=4'b1111; B=4'b1000; cin=1'b0; #10;
    check(4'b0111, 1'b1);
    A=4'b1111; B=4'b1111; cin=1'b1; #10;
    check(4'b1111, 1'b1);
    $finish;
end

task check(input [3:0] exp_sum, input exp_cout);
    begin 
        if(sum===exp_sum && cout===exp_cout) begin 


            $display("%4t ns | %b | %b | %b | %b | %b | works",
                        $time, A, B, cin, sum, cout);
        end else begin
            $display(" Not working bruuhhhh");
        end
    end
endtask                


endmodule

