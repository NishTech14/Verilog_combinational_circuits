# 2:4 Decoder with Enable (Behavioural Model)

_Behavioural model_

## Concept

Same 2:4 decoder, written with an `always` block and `if / else if`. It also has an enable input **E**: when E=1 the decoder works normally, and when E=0 the outputs are unknown (x).

```
E = 1 : i = one-hot of {a,b}
E = 0 : i = xxxx
```

## Truth table

| E | a | b | i (4-bit) |
|---|---|---|---|
| 1 | 0 | 0 | 0001 |
| 1 | 0 | 1 | 0010 |
| 1 | 1 | 0 | 0100 |
| 1 | 1 | 1 | 1000 |
| 0 | x | x | xxxx |

## Design (`dec_24.v`)

```verilog
module dec_24(a,b,E,i);
input a,b,E;
output reg[3:0]i;

always@(a or b or E)
begin
    if(E)
    begin
        if({a,b}==2'b00)
        begin
            i=4'b0001;
        end

        else if({a,b}==2'b01)
        begin
            i=4'b0010;
        end

        else if({a,b}==2'b10)
        begin
            i=4'b0100;
        end

        else if({a,b}==2'b11)
        begin
            i=4'b1000;
        end
    end

    else
    begin
        i=4'bxxxx;
    end
end
endmodule
```

## Testbench (`dec_24_tb.v`)

Enable E is kept at 1 for all four tests.

```verilog
module dec_24_tb();
reg a,b,E;
wire [3:0]i;

dec_24 dut(.a(a),
    .b(b),
    .E(E),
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

task inputs(input m,input n,input k);
    begin
        a=m;
        b=n;
        E=k;
        #10;
    end
endtask

initial
begin
    initialize;
    inputs(1'b0,1'b0,1'b1);
    inputs(1'b0,1'b1,1'b1);
    inputs(1'b1,1'b0,1'b1);
    inputs(1'b1,1'b1,1'b1);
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

The source screenshot ended just before the last line, so `endmodule` is added here.
