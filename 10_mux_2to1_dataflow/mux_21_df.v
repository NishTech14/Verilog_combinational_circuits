module mux_21_df(i,s,y);
input [1:0]i;
input s;
output y;

assign y=(s==1)?i[1]:i[0];
endmodule
