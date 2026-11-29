# Half Adder

_Dataflow model_

## Concept

A half adder adds two 1-bit numbers, **a** and **b**. It gives a 1-bit **sum** (a XOR b) and a 1-bit **carry** (a AND b). It has no carry-in, so it cannot be chained directly; that is what the full adder is for.

```
sum   = a ^ b
carry = a & b
```

## Truth table

| a | b | sum | carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## Design (`halfadder.v`)

```verilog
module halfadder(a,b,sum,carry);
input a,b;
output sum,carry;

assign sum=a^b;
assign carry=a&b;
endmodule
```

## Testbench (`halfadder_tb1.v`)

The testbench applies all 4 input combinations, 10 ns apart.

```verilog
module halfadder_tb1();
reg a,b;
wire sum,carry;

halfadder dut (
    .a(a),
    .b(b),
    .sum(sum),
    .carry(carry)
);
initial
begin
    a=0;b=0;#10;
    a=0;b=1;#10;
    a=1;b=0;#10;
    a=1;b=1;#10;

    $finish();
end
endmodule
```

## Output (QuestaSim console)

```
# Simulation finished at 40 ns ($finish).
# This testbench has no $monitor, so the result is read from the waveform below.
```

## Waveform

![Waveform](waveform.png)
