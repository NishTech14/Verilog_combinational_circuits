# 2:1 Multiplexer using Tri-state Buffers

_Tri-state (bufif1) model_

## Concept

A tri-state buffer passes its input to the output only when its enable is 1; otherwise the output floats (high-Z). Two `bufif1` buffers drive the same output **y**: one is enabled by **s** and the other by **~s**, so only one of them drives y at any time.

```
bufif1(y, a, s)    // drives y when s = 1
bufif1(y, b, ~s)   // drives y when s = 0
```

## Truth table

| s | y |
|---|---|
| 0 | b |
| 1 | a |

## Design (`mux21_tri_df.v`)

```verilog
module mux21_tri_df(a,b,s,y);
input a,b,s;
output y;

bufif1(y,a,s);
bufif1(y,b,(~s));
endmodule
```

## Testbench (`mux21_tri_tb1.v`)

With a=1 and b=0, y follows a when s=1 and follows b when s=0.

```verilog
module mux21_tri_tb1();
reg a,b,s;
wire y;

mux21_tri_df dut(.a(a),
    .b(b),
    .s(s),
    .y(y));
initial
begin
    a=1'b0;
    b=1'b0;
    s=1'b0;
end

initial
begin
    $monitor("input a=%b:b=%b:s=%b and output y=%b",a,b,s,y);
end

initial
begin
    a=1'b1;b=1'b0;s=1'b1;
    #10;
    a=1'b1;b=1'b0;s=1'b0;
    #10;
    a=1'b1;b=1'b0;s=1'b1;
    #10;
    a=1'b1;b=1'b0;s=1'b0;
    #10;
end
initial
    #60 $finish();
endmodule
```

## Output (QuestaSim console)

```
# input a=1:b=0:s=1 and output y=1
# input a=1:b=0:s=0 and output y=0
# input a=1:b=0:s=1 and output y=1
# input a=1:b=0:s=0 and output y=0
# ** Note: $finish at 60 ns
```

## Waveform

![Waveform](waveform.png)
