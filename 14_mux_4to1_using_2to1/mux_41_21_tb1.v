module mux_41_21_tb1();
reg [3:0]i;
reg [1:0]s;
wire y;

mux_41_21_df dut(.i(i),
    .s(s),
    .y(y));

initial begin
    s=2'b00;
    i=4'b0000;
end

initial
begin
    $monitor("inputs i[0]=%b:i[1]=%b:i[2]=%b:i[3]=%b:s[0]=%b:s[1]=%b and output y=%b",i[0],i[1],i[2],i[3],s[0],s[1],y);
end

initial begin
    i=4'b0001;
    s=2'b00;
    #10;
    i=4'b0000;
    s=2'b01;
    #10;
    i=4'b0100;
    s=2'b10;
    #10;
    i=4'b1000;
    s=2'b11;
    #10;
end


initial
    #700 $finish();
endmodule
