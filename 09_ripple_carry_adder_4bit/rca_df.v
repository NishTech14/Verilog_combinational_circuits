module rca_df(a,b,cin,s,c);
input [3:0]a;
input [3:0]b;
input cin;
output [3:0]s;
output c;

wire w1,w2,w3;

fulladder1 g1(.a(a[0]),
    .b(b[0]),
    .cin(cin),
    .sum(s[0]),
    .carry(w1));
fulladder1 g2(.a(a[1]),
    .b(b[1]),
    .cin(w1),
    .sum(s[1]),
    .carry(w2));
fulladder1 g3(.a(a[2]),
    .b(b[2]),
    .cin(w2),
    .sum(s[2]),
    .carry(w3));
fulladder1 g4(.a(a[3]),
    .b(b[3]),
    .cin(w3),
    .sum(s[3]),
    .carry(c));
endmodule
