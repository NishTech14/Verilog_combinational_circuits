# Full Adder using Gates

_Gate-level model_

## Concept

The full adder is built directly from gate primitives: two XOR gates make the sum, and two AND gates plus one OR gate make the carry. It is the same logic as two half adders joined by an OR.

```
w1 = a ^ b
sum = w1 ^ cin
carry = (a & b) | (w1 & cin)
```

## Truth table

| a | b | cin | sum | carry |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Design (`fullhalf_df.v`)

```verilog
module fullhalf_df(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;

wire w1,w2,w3;

xor g1(w1,a,b);
and g2(w2,a,b);
xor g3(sum,w1,cin);
and g4(w3,w1,cin);
or g5(carry,w2,w3);

endmodule
```

## Testbench (`fullhalf_tb1.v`)

Uses tasks: `initialize` sets the inputs to 0 and `inputs` applies one combination and waits 10 ns.

```verilog
module fullhalf_tb1();
reg a,b,cin;
wire sum,carry;

fullhalf_df dut(.a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .carry(carry));

task initialize;
    begin
        a=1'b0;
        b=1'b0;
        cin=1'b0;
    end
endtask

initial
begin
    $monitor("input a=%b:b=%b:cin=%b and output sum=%b:carry=%b",a,b,cin,sum,carry);
end

task inputs(input m,input n,input k);
    begin
        a=m;
        b=n;
        cin=k;
        #10;
    end
endtask

initial
begin
    initialize;
    inputs(1'b0,1'b0,1'b0);
    inputs(1'b0,1'b0,1'b1);
    inputs(1'b0,1'b1,1'b0);
    inputs(1'b0,1'b1,1'b1);
    inputs(1'b1,1'b0,1'b0);
    inputs(1'b1,1'b0,1'b1);
    inputs(1'b1,1'b1,1'b0);
    inputs(1'b1,1'b1,1'b1);
end

initial
    #100 $finish();
endmodule
```

## Output (QuestaSim console)

```
# input a=0:b=0:cin=0 and output sum=0:carry=0
# input a=0:b=0:cin=1 and output sum=1:carry=0
# input a=0:b=1:cin=0 and output sum=1:carry=0
# input a=0:b=1:cin=1 and output sum=0:carry=1
# input a=1:b=0:cin=0 and output sum=1:carry=0
# input a=1:b=0:cin=1 and output sum=0:carry=1
# input a=1:b=1:cin=0 and output sum=0:carry=1
# input a=1:b=1:cin=1 and output sum=1:carry=1
# ** Note: $finish at 100 ns
```

## Waveform

![Waveform](waveform.png)
