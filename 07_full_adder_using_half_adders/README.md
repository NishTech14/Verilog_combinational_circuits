# Full Adder using Half Adders

_Structural model_

## Concept

A full adder can be built from two half adders and one OR gate. The first half adder adds **a** and **b**. The second half adder adds that result to **cin**. The final carry is the OR of the two half-adder carries.

```
h1: (w1, w2) = a + b
h2: (sum, w3) = w1 + cin
carry = w2 | w3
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

## Design (`fullbyhalf.v`)

```verilog
module fullbyhalf(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;
wire w1,w2,w3;

halfadder h1(a,b,w1,w2);
halfadder h2(w1,cin,sum,w3);

assign carry= w2|w3;
endmodule
```

Also needs: `halfadder.v` (included in this folder).

## Testbench (`fullbyhalf_tb.v`)

Uses the half adder module (`halfadder.v`) twice. The `$monitor` format prints all 5 values.

```verilog
module fullbyhalf_tb();
reg a,b,cin;
wire sum,carry;
integer i;

fullbyhalf g1(.a(a),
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

The waveform was captured on the first run, before the $monitor format was corrected; the signal values are the same.
