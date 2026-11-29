module mux41_tri_tb1();
reg[3:0]i;
reg[1:0]s;
wire y;

mux41_tri_df dut(.i(i),
    .s(s),
    .y(y));
task initialize;
    begin
      i=4'b0000;
      s=2'b00;
    end
endtask

initial
begin
    $monitor("inputs i[0]=%b:i[1]=%b:i[2]=%b:i[3]=%b:s[0]=%b:s[1]=%b and output y",i[0],i[1],i[2],i[3],s[0],s[1],y);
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
    inputs(4'b0001,2'b00);
    inputs(4'b0000,2'b01);
    inputs(4'b0100,2'b10);
    inputs(4'b0000,2'b11);
end
initial
    #100 $finish();
endmodule
