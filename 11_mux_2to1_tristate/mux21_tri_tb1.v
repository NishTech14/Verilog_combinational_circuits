module mux21_tri_tb1();
reg a,b,s;
wire y;

mux21_tri_df dut(.a(a),
    .b(b),
    .s(s),
    .y(y));
initial
begin
    a=1'b0;
    b=1'b0;
    s=1'b0;
end

initial
begin
    $monitor("input a=%b:b=%b:s=%b and output y=%b",a,b,s,y);
end

initial
begin
    a=1'b1;b=1'b0;s=1'b1;
    #10;
    a=1'b1;b=1'b0;s=1'b0;
    #10;
    a=1'b1;b=1'b0;s=1'b1;
    #10;
    a=1'b1;b=1'b0;s=1'b0;
    #10;
end
initial
    #60 $finish();
endmodule
