module mux21_tri_df(a,b,s,y);
input a,b,s;
output y;

bufif1(y,a,s);
bufif1(y,b,(~s));
endmodule
