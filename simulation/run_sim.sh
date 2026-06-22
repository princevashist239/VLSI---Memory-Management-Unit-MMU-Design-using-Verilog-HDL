iverilog -o mmu_sim \
rtl/*.v \
tb/mmu_tb.v

vvp mmu_sim

gtkwave mmu.vcd