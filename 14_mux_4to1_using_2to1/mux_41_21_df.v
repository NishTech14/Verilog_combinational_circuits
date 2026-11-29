module mux_41_21_df(i,s,y);
input [3:0]i;
input [1:0]s;
output y;
wire w1,w2;

mux_21_df g1(.i(i[1:0]),
    .s(s[0]),
    .y(w1));
mux_21_df g2(.i(i[3:2]),
    .s(s[0]),
    .y(w2));
mux_21_df g3(.i({w2,w1}),
    .s(s[1]),
    .y(y));

endmodule
