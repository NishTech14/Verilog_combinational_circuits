# 2:4 Decoder (Dataflow Model)

_Dataflow model_

## Concept

A decoder does the opposite of an encoder. The 2:4 decoder takes a 2-bit input **a b** and makes exactly one of its 4 outputs **i** high, the one whose number matches the input.

```
i[0] = ~a & ~b
i[1] = ~a &  b
i[2] =  a & ~b
i[3] =  a &  b
```

## Truth table

| a | b | i (4-bit) |
|---|---|---|
| 0 | 0 | 0001 |
| 0 | 1 | 0010 |
| 1 | 0 | 0100 |
| 1 | 1 | 1000 |

## Design (`dec_24_df.v`)

```verilog
module dec_24_df(a,b,i);
input a,b;
output [3:0]i;

assign i[0]= (~a)&(~b);
assign i[1]= (~a)&(b);
assign i[2]= (a)&(~b);
assign i[3]= (a)&(b);
endmodule
```

## Testbench (`dec24_tb.v`)

All 4 input combinations are applied with the `inputs` task.

```verilog
module dec24_tb();
reg a,b;
wire [3:0]i;

dec_24_df dut(.a(a),
    .b(b),
    .i(i));
task initialize;
    begin
        {a,b}=2'b00;
    end
endtask

initial
begin
    $monitor("values of a=%b and b=%b and output i=%b ",a,b,i);
end

task inputs(input m,input n);
    begin
        a=m;
        b=n;
        #10;
    end
endtask

initial
begin
    initialize;
    inputs(1'b0,1'b0);
    inputs(1'b0,1'b1);
    inputs(1'b1,1'b0);
    inputs(1'b1,1'b1);
end

initial
    #70 $finish();
endmodule
```

## Output (QuestaSim console)

```
# values of a=0 and b=0 and output i=0001
# values of a=0 and b=1 and output i=0010
# values of a=1 and b=0 and output i=0100
# values of a=1 and b=1 and output i=1000
# ** Note: $finish at 70 ns
```

## Waveform

![Waveform](waveform.png)
