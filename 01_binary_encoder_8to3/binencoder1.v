module binencoder1(i,y);
input [7:0]i;
output [2:0]y;

or g1(y[2],i[4],i[5],i[6],i[7]);
or g2(y[1],i[2],i[3],i[6],i[7]);
or g3(y[0],i[1],i[3],i[5],i[7]);

endmodule
