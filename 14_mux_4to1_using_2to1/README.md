# 4:1 Multiplexer using 2:1 Multiplexers

_Structural model_

## Concept

A 4:1 mux can be built from three 2:1 muxes. The first two choose between (i0, i1) and (i2, i3) using s[0]. The third chooses between those two results using s[1].

```
w1 = s[0] ? i[1] : i[0]
w2 = s[0] ? i[3] : i[2]
y  = s[1] ? w2 : w1
```

## Truth table

| s[1] | s[0] | y |
|---|---|---|
| 0 | 0 | i[0] |
| 0 | 1 | i[1] |
| 1 | 0 | i[2] |
| 1 | 1 | i[3] |

## Design (`mux_41_21_df.v`)

```verilog
module mux_41_21_df(i,s,y);
input [3:0]i;
input [1:0]s;
output y;
wire w1,w2;

mux_21_df g1(.i(i[1:0]),
    .s(s[0]),
    .y(w1));
mux_21_df g2(.i(i[3:2]),
    .s(s[0]),
    .y(w2));
mux_21_df g3(.i({w2,w1}),
    .s(s[1]),
    .y(y));

endmodule
```

Also needs: `mux_21_df.v` (included in this folder).

## Testbench (`mux_41_21_tb1.v`)

Uses the 2:1 mux from the dataflow section (`mux_21_df.v`) three times.

```verilog
module mux_41_21_tb1();
reg [3:0]i;
reg [1:0]s;
wire y;

mux_41_21_df dut(.i(i),
    .s(s),
    .y(y));

initial begin
    s=2'b00;
    i=4'b0000;
end

initial
begin
    $monitor("inputs i[0]=%b:i[1]=%b:i[2]=%b:i[3]=%b:s[0]=%b:s[1]=%b and output y=%b",i[0],i[1],i[2],i[3],s[0],s[1],y);
end

initial begin
    i=4'b0001;
    s=2'b00;
    #10;
    i=4'b0000;
    s=2'b01;
    #10;
    i=4'b0100;
    s=2'b10;
    #10;
    i=4'b1000;
    s=2'b11;
    #10;
end


initial
    #700 $finish();
endmodule
```

## Output (QuestaSim console)

```
# inputs i[0]=1:i[1]=0:i[2]=0:i[3]=0:s[0]=0:s[1]=0 and output y=1
# inputs i[0]=0:i[1]=0:i[2]=0:i[3]=0:s[0]=1:s[1]=0 and output y=0
# inputs i[0]=0:i[1]=0:i[2]=1:i[3]=0:s[0]=0:s[1]=1 and output y=1
# inputs i[0]=0:i[1]=0:i[2]=0:i[3]=1:s[0]=1:s[1]=1 and output y=1
```

## Waveform

![Waveform](waveform.png)
