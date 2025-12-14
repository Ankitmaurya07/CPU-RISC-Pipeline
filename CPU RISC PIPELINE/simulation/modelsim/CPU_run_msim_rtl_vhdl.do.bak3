transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/x2_shifter.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/mux_4x1_16_bit.vhd}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/mux_2x1_16_bit.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/mux_2x1_2_bit.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/demux8.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/jk_ff.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/mux8to1.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/SE9.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/SE6.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/Gates.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/CPU.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/PR1.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/PR2.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/PR3.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/PR4.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/PR5.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/mat_pak.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/controller.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/decoder.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/Alu_Multi.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/C.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/Z.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/Adder.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/comparator.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/hazard1.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/hazard2.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/hazard3_lw.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/mux_4x1_3_bit.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/mux_4x1_1_bit.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/Register16bit.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/d_ff.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/reg_f.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/ins_memory.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/data_memory.vhdl}
vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/comparator_4.vhdl}

vcom -93 -work work {C:/Users/berse/OneDrive/Desktop/CPU RISC PIPELINE/Testbench.vhdl}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L fiftyfivenm -L rtl_work -L work -voptargs="+acc"  Testbench

add wave *
view structure
view signals
run -all
