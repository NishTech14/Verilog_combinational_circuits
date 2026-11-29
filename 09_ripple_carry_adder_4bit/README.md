# 4-bit Ripple Carry Adder

_Structural model_

## Concept

A 4-bit ripple carry adder chains four full adders. The carry-out of each stage feeds the carry-in of the next, so the carry ripples from bit 0 to bit 3. It adds two 4-bit numbers **a** and **b** and gives a 4-bit sum **s** and a final carry **c**.

```
stage k: (s[k], w[k+1]) = a[k] + b[k] + w[k]
w[0] = cin, c = w[4]
```

## Truth table

| a | b | cin | s | c |
|---|---|---|---|---|
| 0101 | 1010 | 0 | 1111 | 0 |
| 0001 | 0011 | 0 | 0100 | 0 |
| 1000 | 1001 | 0 | 0001 | 1 |

## Design (`rca_df.v`)

```verilog
module rca_df(a,b,cin,s,c);
input [3:0]a;
input [3:0]b;
input cin;
output [3:0]s;
output c;

wire w1,w2,w3;

fulladder1 g1(.a(a[0]),
    .b(b[0]),
    .cin(cin),
    .sum(s[0]),
    .carry(w1));
fulladder1 g2(.a(a[1]),
    .b(b[1]),
    .cin(w1),
    .sum(s[1]),
    .carry(w2));
fulladder1 g3(.a(a[2]),
    .b(b[2]),
    .cin(w2),
    .sum(s[2]),
    .carry(w3));
fulladder1 g4(.a(a[3]),
    .b(b[3]),
    .cin(w3),
    .sum(s[3]),
    .carry(c));
endmodule
```

Also needs: `fulladder1.v` (included in this folder).

## Testbench (`rca_tb1.v`)

Three test additions: 5+10, 1+3 and 8+9.

```verilog
module rca_tb1();
reg [3:0]a;
reg [3:0]b;
reg cin;
wire [3:0]s;
wire c;

rca_df dut(.a(a),
    .b(b),
    .cin(cin),
    .s(s),
    .c(c));

task initialize;
    begin
        a=4'b0;
        b=4'b0;
        cin=1'b0;
    end
endtask

initial
begin
    $monitor("input a=%b:b=%b:cin=%b and sum=%b:carry=%b",a,b,cin,s,c);
end

task inputs(input[3:0]m,input[3:0]n,input k);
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
    inputs(4'b0101,4'b1010,1'b0);
    inputs(4'b0001,4'b0011,1'b0);
    inputs(4'b1000,4'b1001,1'b0);
end
initial
    #100 $finish();
endmodule
```

## Output (QuestaSim console)

```
# input a=0101:b=1010:cin=0 and sum=1111:carry=0
# input a=0001:b=0011:cin=0 and sum=0100:carry=0
# input a=1000:b=1001:cin=0 and sum=0001:carry=1
# ** Note: $finish at 100 ns
```

## Waveform

![Waveform](waveform.png)
