module fullbyhalf(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;
wire w1,w2,w3;

halfadder h1(a,b,w1,w2);
halfadder h2(w1,cin,sum,w3);

assign carry= w2|w3;
endmodule
