`timescale 1ns/1ps
module tb_cla_8;
reg  [7:0] A, B;
reg        Cin;
wire [7:0] Sum;
wire       Cout;

cla_8 dut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
A = 8'd0;   B = 8'd1;   Cin = 1'b0; #10;
$display("A=%d B=%d Cin=%d Sum=%d Cout=%d",A,B,Cin,Sum,Cout);
A = 8'd10;  B = 8'd25;  Cin = 1'b0; #10;
$display("A=%d B=%d Cin=%d Sum=%d Cout=%d",A,B,Cin,Sum,Cout);
A = 8'd100; B = 8'd50;  Cin = 1'b0; #10;
$display("A=%d B=%d Cin=%d Sum=%d Cout=%d",A,B,Cin,Sum,Cout);
A = 8'd200; B = 8'd100; Cin = 1'b0; #10;
$display("A=%d B=%d Cin=%d Sum=%d Cout=%d",A,B,Cin,Sum,Cout);

#100 $finish;
end

endmodule

