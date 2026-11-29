module dec_38_tb();
reg a,b,c,E;
wire [7:0]y;
integer j;

dec_38_df dut(.a(a),
    .b(b),
    .c(c),
    .E(E),
    .y(y));
task initialize;
    begin
        {a,b,c}=3'b000;
    end
endtask

initial
begin
    $monitor("values of a=%b and b=%b and c=%b and output y=%b",a,b,c,y);
end

task inputs(input [2:0]sel);
    begin
        {a,b,c}=sel;
        E=1;

        #10;
    end
endtask

initial begin
    initialize;
    for(j=0;j<8;j=j+1)
        inputs(j);
end

initial
    #90 $finish();
endmodule
