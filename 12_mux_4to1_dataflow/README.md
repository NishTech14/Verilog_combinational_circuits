# 4:1 Multiplexer (Dataflow Model)

_Dataflow model_

## Concept

The 4:1 mux has four data inputs **i[3:0]** and a 2-bit select **s**. The select value decides which input reaches the output y. Each AND term below is true for exactly one value of s.

```
y = (~s1 & ~s0 & i0) | (~s1 & s0 & i1) | (s1 & ~s0 & i2) | (s1 & s0 & i3)
```

## Truth table

| s[1] | s[0] | y |
|---|---|---|
| 0 | 0 | i[0] |
| 0 | 1 | i[1] |
| 1 | 0 | i[2] |
| 1 | 1 | i[3] |

## Design (`mux_41_df1.v`)

```verilog
module mux_41_df1(i,s,y);
input [3:0]i;
input [1:0]s;
output y;

assign y= ((~s[1])&(~s[0])&(i[0])|
           (~s[1])&(s[0])&(i[1])|
           (s[1])&(~s[0])&(i[2])|
           (s[1])&(s[0])&(i[3]));
endmodule
```

## Testbench (`mux_41_tb.v`)

Four tests, one for each select value. The commented-out nested loops would test all 16 x 4 combinations.

```verilog
module mux_41_tb();
reg[3:0]i;
reg[1:0]s;
wire y;
integer k,j;

mux_41_df1 dut(.i(i),
    .s(s),
    .y(y));

task initialize;
    begin
    s=2'b00;
    i=4'b0000;
end
endtask

initial
begin
    $monitor("inputs i[0]=%b,i[1]=%b,i[2]=%b,i[3]=%b,s[0]=%b,s[1]=%b and output y=%b",i[0],i[1],i[2],i[3],s[0],s[1],y);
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
    //for(k=0;k<16;k=k+1)
    //begin
    //for(j=0;j<4;j=j+1)
    //begin
        //inputs(k,j);
    //end
    //end
    inputs(4'b0001,2'b00);
    inputs(4'b0000,2'b01);
    inputs(4'b0100,2'b10);
    inputs(4'b0000,2'b11);
end

initial
    #660 $finish();
endmodule
```

## Output (QuestaSim console)

```
# inputs i[0]=1,i[1]=0,i[2]=0,i[3]=0,s[0]=0,s[1]=0 and output y=1
# inputs i[0]=0,i[1]=0,i[2]=0,i[3]=0,s[0]=1,s[1]=0 and output y=0
# inputs i[0]=0,i[1]=0,i[2]=1,i[3]=0,s[0]=0,s[1]=1 and output y=1
# inputs i[0]=0,i[1]=0,i[2]=0,i[3]=0,s[0]=1,s[1]=1 and output y=0
```

## Waveform

![Waveform](waveform.png)
