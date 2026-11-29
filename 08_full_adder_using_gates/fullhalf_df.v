module fullhalf_df(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;

wire w1,w2,w3;

xor g1(w1,a,b);
and g2(w2,a,b);
xor g3(sum,w1,cin);
and g4(w3,w1,cin);
or g5(carry,w2,w3);

endmodule
