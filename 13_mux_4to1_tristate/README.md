# 4:1 Multiplexer using Decoder and Tri-state Buffers

_Structural + tri-state model_

## Concept

A 2:4 decoder turns the select bits **s** into four enable lines **w**. Each enable switches on one `bufif1` buffer, which passes one input **i[k]** to the shared output **y**. Only one buffer is on at a time.

```
w = decoder(s[1], s[0])
bufif1(y, i[k], w[k])   for k = 0..3
```

## Truth table

| s[1] | s[0] | enabled | y |
|---|---|---|---|
| 0 | 0 | w[0] | i[0] |
| 0 | 1 | w[1] | i[1] |
| 1 | 0 | w[2] | i[2] |
| 1 | 1 | w[3] | i[3] |

## Design (`mux41_tri_df.v`)

```verilog
module mux41_tri_df(i,s,y);
input[3:0]i;
input[1:0]s;
output y;
wire[3:0]w;

dec_24_df g1(.a(s[1]),
    .b(s[0]),
    .i(w));
bufif1 p1(y,i[3],w[3]);
bufif1 p2(y,i[2],w[2]);
bufif1 p3(y,i[1],w[1]);
bufif1 p4(y,i[0],w[0]);

endmodule
```

Also needs: `dec_24_df.v` (included in this folder).

## Testbench (`mux41_tri_tb1.v`)

Uses the decoder from the 2:4 decoder section (`dec_24_df.v`). The format string has no `%b` for y, so the output value is printed right after the letter y (y1 means y=1, y0 means y=0).

```verilog
module mux41_tri_tb1();
reg[3:0]i;
reg[1:0]s;
wire y;

mux41_tri_df dut(.i(i),
    .s(s),
    .y(y));
task initialize;
    begin
      i=4'b0000;
      s=2'b00;
    end
endtask

initial
begin
    $monitor("inputs i[0]=%b:i[1]=%b:i[2]=%b:i[3]=%b:s[0]=%b:s[1]=%b and output y",i[0],i[1],i[2],i[3],s[0],s[1],y);
end

task inputs(input [3:0]m,input [1:0]n);
    begin
        i=m;
        s=n;
        #10;
    end
endtask

initial
begin
    initialize;
    inputs(4'b0001,2'b00);
    inputs(4'b0000,2'b01);
    inputs(4'b0100,2'b10);
    inputs(4'b0000,2'b11);
end
initial
    #100 $finish();
endmodule
```

## Output (QuestaSim console)

```
# inputs i[0]=1:i[1]=0:i[2]=0:i[3]=0:s[0]=0:s[1]=0 and output y1
# inputs i[0]=0:i[1]=0:i[2]=0:i[3]=0:s[0]=1:s[1]=0 and output y0
# inputs i[0]=0:i[1]=0:i[2]=1:i[3]=0:s[0]=0:s[1]=1 and output y1
# inputs i[0]=0:i[1]=0:i[2]=0:i[3]=0:s[0]=1:s[1]=1 and output y0
# ** Note: $finish at 100 ns
```

## Waveform

![Waveform](waveform.png)
