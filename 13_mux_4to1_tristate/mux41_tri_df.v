module mux41_tri_df(i,s,y);
input[3:0]i;
input[1:0]s;
output y;
wire[3:0]w;

dec_24_df g1(.a(s[1]),
    .b(s[0]),
    .i(w));
bufif1 p1(y,i[3],w[3]);
bufif1 p2(y,i[2],w[2]);
bufif1 p3(y,i[1],w[1]);
bufif1 p4(y,i[0],w[0]);

endmodule
