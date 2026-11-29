# Full Adder (Dataflow Model)

_Dataflow model_

## Concept

A full adder adds three 1-bit inputs: **a**, **b** and the carry-in **cin**. It gives a 1-bit **sum** and a 1-bit carry-out **carry**. The sum is 1 when an odd number of inputs are 1, and the carry is 1 when at least two inputs are 1.

```
sum   = a ^ b ^ cin
carry = (a & b) | (b & cin) | (a & cin)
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

## Design (`fulladder1.v`)

```verilog
module fulladder1(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;

assign sum=a^b^cin;
assign carry=a&b | b&cin | a&cin;
endmodule
```

## Testbench (`fulladder_tb1.v`)

A `for` loop applies all 8 input combinations, 10 ns apart.

```verilog
module fulladder_tb1();
reg a,b,cin;
wire sum,carry;
integer i;

fulladder1 dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .carry(carry));

initial
begin
    {a,b,cin}=3'b000;
end

initial
begin
    $monitor("values of a=%b b=%b cin=%b and sum=%b carry=%b",a,b,cin,sum,carry);
end

initial
begin
    for(i=0;i<8;i=i+1)
    begin
        {a,b,cin}=i;
        #10;
    end
end

initial
    #90 $finish();

endmodule
```

## Output (QuestaSim console)

```
# values of a=0 b=0 cin=0 and sum=0 carry=0
# values of a=0 b=0 cin=1 and sum=1 carry=0
# values of a=0 b=1 cin=0 and sum=1 carry=0
# values of a=0 b=1 cin=1 and sum=0 carry=1
# values of a=1 b=0 cin=0 and sum=1 carry=0
# values of a=1 b=0 cin=1 and sum=0 carry=1
# values of a=1 b=1 cin=0 and sum=0 carry=1
# values of a=1 b=1 cin=1 and sum=1 carry=1
# ** Note: $finish at 90 ns
```

## Waveform

![Waveform](waveform.png)
