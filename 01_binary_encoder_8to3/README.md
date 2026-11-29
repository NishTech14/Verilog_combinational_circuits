# 8:3 Binary Encoder

_Gate-level model_

## Concept

A binary encoder turns a one-hot input into a binary code. The 8:3 encoder has 8 input lines **i**; only one is high at a time. The 3-bit output **y** is the number of the line that is high. Each output bit is the OR of the inputs whose index has that bit set.

```
y[2] = i4 | i5 | i6 | i7
y[1] = i2 | i3 | i6 | i7
y[0] = i1 | i3 | i5 | i7
```

## Truth table

| i (8-bit) | y (3-bit) |
|---|---|
| 10000000 | 111 |
| 01000000 | 110 |
| 00100000 | 101 |
| 00010000 | 100 |
| 00001000 | 011 |
| 00000100 | 010 |
| 00000010 | 001 |
| 00000001 | 000 |

## Design (`binencoder1.v`)

```verilog
module binencoder1(i,y);
input [7:0]i;
output [2:0]y;

or g1(y[2],i[4],i[5],i[6],i[7]);
or g2(y[1],i[2],i[3],i[6],i[7]);
or g3(y[0],i[1],i[3],i[5],i[7]);

endmodule
```

## Testbench (`binenc_tb1.v`)

Each of the 8 one-hot inputs is applied for 10 ns.

```verilog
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
```

## Output (QuestaSim console)

```
# input i=10000000 and output y=111
# input i=01000000 and output y=110
# input i=00100000 and output y=101
# input i=00010000 and output y=100
# input i=00001000 and output y=011
# input i=00000100 and output y=010
# input i=00000010 and output y=001
# input i=00000001 and output y=000
# ** Note: $finish at 100 ns
```

## Waveform

![Waveform](waveform.png)
