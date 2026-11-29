module rca_tb1();
reg [3:0]a;
reg [3:0]b;
reg cin;
wire [3:0]s;
wire c;

rca_df dut(.a(a),
    .b(b),
    .cin(cin),
    .s(s),
    .c(c));

task initialize;
    begin
        a=4'b0;
        b=4'b0;
        cin=1'b0;
    end
endtask

initial
begin
    $monitor("input a=%b:b=%b:cin=%b and sum=%b:carry=%b",a,b,cin,s,c);
end

task inputs(input[3:0]m,input[3:0]n,input k);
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
    inputs(4'b0101,4'b1010,1'b0);
    inputs(4'b0001,4'b0011,1'b0);
    inputs(4'b1000,4'b1001,1'b0);
end
initial
    #100 $finish();
endmodule
