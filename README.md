# Combinational Circuits using Verilog

By **Nishanth**. Every circuit has the design, a testbench, the QuestaSim console output and the waveform. Each folder compiles on its own.

Full write-up: [`Combinational_Circuits_using_Verilog.pdf`](Combinational_Circuits_using_Verilog.pdf)

| No. | Circuit | Model | Folder |
|---|---|---|---|
| 1 | 8:3 Binary Encoder | Gate-level model | [`01_binary_encoder_8to3`](01_binary_encoder_8to3/) |
| 2 | 2:4 Decoder (Dataflow Model) | Dataflow model | [`02_decoder_2to4_dataflow`](02_decoder_2to4_dataflow/) |
| 3 | 2:4 Decoder with Enable (Behavioural Model) | Behavioural model | [`03_decoder_2to4_behavioural`](03_decoder_2to4_behavioural/) |
| 4 | 3:8 Decoder (Dataflow Model) | Dataflow model | [`04_decoder_3to8`](04_decoder_3to8/) |
| 5 | Half Adder | Dataflow model | [`05_half_adder`](05_half_adder/) |
| 6 | Full Adder (Dataflow Model) | Dataflow model | [`06_full_adder_dataflow`](06_full_adder_dataflow/) |
| 7 | Full Adder using Half Adders | Structural model | [`07_full_adder_using_half_adders`](07_full_adder_using_half_adders/) |
| 8 | Full Adder using Gates | Gate-level model | [`08_full_adder_using_gates`](08_full_adder_using_gates/) |
| 9 | 4-bit Ripple Carry Adder | Structural model | [`09_ripple_carry_adder_4bit`](09_ripple_carry_adder_4bit/) |
| 10 | 2:1 Multiplexer (Dataflow Model) | Dataflow model | [`10_mux_2to1_dataflow`](10_mux_2to1_dataflow/) |
| 11 | 2:1 Multiplexer using Tri-state Buffers | Tri-state (bufif1) model | [`11_mux_2to1_tristate`](11_mux_2to1_tristate/) |
| 12 | 4:1 Multiplexer (Dataflow Model) | Dataflow model | [`12_mux_4to1_dataflow`](12_mux_4to1_dataflow/) |
| 13 | 4:1 Multiplexer using Decoder and Tri-state Buffers | Structural + tri-state model | [`13_mux_4to1_tristate`](13_mux_4to1_tristate/) |
| 14 | 4:1 Multiplexer using 2:1 Multiplexers | Structural model | [`14_mux_4to1_using_2to1`](14_mux_4to1_using_2to1/) |

## How to simulate (QuestaSim / ModelSim)

```
vlog *.v
vsim work.<testbench_module> -voptargs=+acc
add wave -r /*
run -all
```
