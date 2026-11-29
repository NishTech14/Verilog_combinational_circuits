module dec_24_df(a,b,i);
input a,b;
output [3:0]i;

assign i[0]= (~a)&(~b);
assign i[1]= (~a)&(b);
assign i[2]= (a)&(~b);
assign i[3]= (a)&(b);
endmodule
