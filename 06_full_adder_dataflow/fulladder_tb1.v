module fulladder_tb1();
reg a,b,cin;
wire sum,carry;
integer i;

fulladder1 dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .carry(carry));

initial
begin
    {a,b,cin}=3'b000;
end

initial
begin
    $monitor("values of a=%b b=%b cin=%b and sum=%b carry=%b",a,b,cin,sum,carry);
end

initial
begin
    for(i=0;i<8;i=i+1)
    begin
        {a,b,cin}=i;
        #10;
    end
end

initial
    #90 $finish();

endmodule
