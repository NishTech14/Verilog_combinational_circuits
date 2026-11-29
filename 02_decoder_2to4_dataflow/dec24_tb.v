module dec24_tb();
reg a,b;
wire [3:0]i;

dec_24_df dut(.a(a),
    .b(b),
    .i(i));
task initialize;
    begin
        {a,b}=2'b00;
    end
endtask

initial
begin
    $monitor("values of a=%b and b=%b and output i=%b ",a,b,i);
end

task inputs(input m,input n);
    begin
        a=m;
        b=n;
        #10;
    end
endtask

initial
begin
    initialize;
    inputs(1'b0,1'b0);
    inputs(1'b0,1'b1);
    inputs(1'b1,1'b0);
    inputs(1'b1,1'b1);
end

initial
    #70 $finish();
endmodule
