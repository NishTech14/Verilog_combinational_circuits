module binenc_tb1();
reg [7:0]i;
wire [2:0]y;

binencoder1 dut(.i(i),
    .y(y));

task initialize;
    begin
        i=8'b0;
    end
endtask

initial
begin
    $monitor("input i=%b and output y=%b",i,y);
end

task inputs(input[7:0]n);
    begin
        i=n;
        #10;
    end
endtask

initial
begin
    initialize;
    inputs(8'b10000000);
    inputs(8'b01000000);
    inputs(8'b00100000);
    inputs(8'b00010000);
    inputs(8'b00001000);
    inputs(8'b00000100);
    inputs(8'b00000010);
    inputs(8'b00000001);
end
initial
    #100 $finish();
endmodule
