transcript on

# Cria/limpa a library de trabalho
vlib work

# 1) Compila o VHDL do FloPoCo
vcom flopoco_fp.vhd

# 2) Compila os Verilog/SystemVerilog
#    design.sv e testbench.sv são wrappers gerados pelo EDA
vlog -timescale 1ns/1ns design.sv testbench.sv

# 3) Elabora e roda o testbench top (tb_cpu)
vsim +access+r work.tb_cpu

run -all

quit
