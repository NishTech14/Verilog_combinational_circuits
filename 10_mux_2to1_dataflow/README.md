# 2:1 Multiplexer (Dataflow Model)

_Dataflow model_

## Concept

A multiplexer (mux) selects one of its inputs and passes it to the output. The 2:1 mux has two data bits **i[1:0]** and one select line **s**. If s=0 the output is i[0], and if s=1 it is i[1].

```
y = s ? i[1] : i[0]
```

## Truth table

| s | y |
|---|---|
| 0 | i[0] |
| 1 | i[1] |

## Design (`mux_21_df.v`)

```verilog
module mux_21_df(i,s,y);
input [1:0]i;
input s;
output y;

assign y=(s==1)?i[1]:i[0];
endmodule
```

## Testbench (`mux_21_tb.v`)

The data input is fixed at `i = 01` and the select line **s** is switched 0, 1. So y = i[0] = 1 for s=0, and y = i[1] = 0 for s=1.

```verilog
module mux_21_tb();
reg [1:0]i;
reg s;
wire y;
integer j;

mux_21_df dut(.i(i),
    .s(s),
    .y(y));
initial
begin
    s=1'b0;
    i=2'b01;
end


initial
begin
    $monitor("inputs s=%b and output y=%b",s,y);
end

initial
begin
    for(j=0;j<2;j=j+1)
    begin
        s=j;
        #10;
    end
end

initial
    #40 $finish();
endmodule
```

## Output (QuestaSim console)

```
# inputs s=0 and output y=1
# inputs s=1 and output y=0
# ** Note: $finish at 40 ns
```

## Waveform

![Waveform](waveform.png)
