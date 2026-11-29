module fullhalf_tb1();
reg a,b,cin;
wire sum,carry;

fullhalf_df dut(.a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .carry(carry));

task initialize;
    begin
        a=1'b0;
        b=1'b0;
        cin=1'b0;
    end
endtask

initial
begin
    $monitor("input a=%b:b=%b:cin=%b and output sum=%b:carry=%b",a,b,cin,sum,carry);
end

task inputs(input m,input n,input k);
    begin
        a=m;
        b=n;
        cin=k;
        #10;
    end
endtask

initial
begin
    initialize;
    inputs(1'b0,1'b0,1'b0);
    inputs(1'b0,1'b0,1'b1);
    inputs(1'b0,1'b1,1'b0);
    inputs(1'b0,1'b1,1'b1);
    inputs(1'b1,1'b0,1'b0);
    inputs(1'b1,1'b0,1'b1);
    inputs(1'b1,1'b1,1'b0);
    inputs(1'b1,1'b1,1'b1);
end

initial
    #100 $finish();
endmodule
