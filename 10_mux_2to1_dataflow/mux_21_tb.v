module mux_21_tb();
reg [1:0]i;
reg s;
wire y;
integer j;

mux_21_df dut(.i(i),
    .s(s),
    .y(y));
initial
begin
    s=1'b0;
    i=2'b01;
end


initial
begin
    $monitor("inputs s=%b and output y=%b",s,y);
end

initial
begin
    for(j=0;j<2;j=j+1)
    begin
        s=j;
        #10;
    end
end

initial
    #40 $finish();
endmodule
