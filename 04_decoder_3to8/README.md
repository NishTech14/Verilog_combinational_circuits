# 3:8 Decoder (Dataflow Model)

_Dataflow model_

## Concept

The 3:8 decoder takes a 3-bit input **a b c** and an enable **E**. It makes exactly one of the 8 outputs **y** high, the one whose number matches the input, when E=1.

```
y[k] = (minterm k of a,b,c) & E
```

## Truth table

| a | b | c | y (8-bit) |
|---|---|---|---|
| 0 | 0 | 0 | 00000001 |
| 0 | 0 | 1 | 00000010 |
| 0 | 1 | 0 | 00000100 |
| 0 | 1 | 1 | 00001000 |
| 1 | 0 | 0 | 00010000 |
| 1 | 0 | 1 | 00100000 |
| 1 | 1 | 0 | 01000000 |
| 1 | 1 | 1 | 10000000 |

## Design (`dec_38_df.v`)

```verilog
module dec_38_df(a,b,c,E,y);
input a,b,c,E;
output [7:0]y;

assign y[0]= (~a)&(~b)&(~c)&(E);
assign y[1]= (~a)&(~b)&(c)&(E);
assign y[2]= (~a)&(b)&(~c)&(E);
assign y[3]= (~a)&(b)&(c)&(E);
assign y[4]= (a)&(~b)&(~c)&(E);
assign y[5]= (a)&(~b)&(c)&(E);
assign y[6]= (a)&(b)&(~c)&(E);
assign y[7]= (a)&(b)&(c)&(E);
endmodule
```

## Testbench (`dec_38_tb.v`)

A `for` loop calls the `inputs` task for all 8 values.

```verilog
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
```

## Output (QuestaSim console)

```
# values of a=0 and b=0 and c=0 and output y=00000001
# values of a=0 and b=0 and c=1 and output y=00000010
# values of a=0 and b=1 and c=0 and output y=00000100
# values of a=0 and b=1 and c=1 and output y=00001000
# values of a=1 and b=0 and c=0 and output y=00010000
# values of a=1 and b=0 and c=1 and output y=00100000
# values of a=1 and b=1 and c=0 and output y=01000000
# values of a=1 and b=1 and c=1 and output y=10000000
# ** Note: $finish at 90 ns
```

## Waveform

![Waveform](waveform.png)
