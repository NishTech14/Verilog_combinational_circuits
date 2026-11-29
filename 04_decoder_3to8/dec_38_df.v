module dec_38_df(a,b,c,E,y);
input a,b,c,E;
output [7:0]y;

assign y[0]= (~a)&(~b)&(~c)&(E);
assign y[1]= (~a)&(~b)&(c)&(E);
assign y[2]= (~a)&(b)&(~c)&(E);
assign y[3]= (~a)&(b)&(c)&(E);
assign y[4]= (a)&(~b)&(~c)&(E);
assign y[5]= (a)&(~b)&(c)&(E);
assign y[6]= (a)&(b)&(~c)&(E);
assign y[7]= (a)&(b)&(c)&(E);
endmodule
