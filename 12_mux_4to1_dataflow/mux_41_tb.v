module mux_41_tb();
reg[3:0]i;
reg[1:0]s;
wire y;
integer k,j;

mux_41_df1 dut(.i(i),
    .s(s),
    .y(y));

task initialize;
    begin
    s=2'b00;
    i=4'b0000;
end
endtask

initial
begin
    $monitor("inputs i[0]=%b,i[1]=%b,i[2]=%b,i[3]=%b,s[0]=%b,s[1]=%b and output y=%b",i[0],i[1],i[2],i[3],s[0],s[1],y);
end

task inputs(input [3:0]m,input [1:0]n);
    begin
        i=m;
        s=n;
        #10;
    end
endtask

initial
begin
    initialize;
    //for(k=0;k<16;k=k+1)
    //begin
    //for(j=0;j<4;j=j+1)
    //begin
        //inputs(k,j);
    //end
    //end
    inputs(4'b0001,2'b00);
    inputs(4'b0000,2'b01);
    inputs(4'b0100,2'b10);
    inputs(4'b0000,2'b11);
end

initial
    #660 $finish();
endmodule
