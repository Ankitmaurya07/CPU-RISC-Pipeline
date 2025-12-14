-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Lite Edition"

-- DATE "05/11/2024 19:19:24"

-- 
-- Device: Altera 10M25SAE144C8G Package EQFP144
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_TMS~	=>  Location: PIN_16,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TCK~	=>  Location: PIN_18,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDI~	=>  Location: PIN_19,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDO~	=>  Location: PIN_20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_CONFIG_SEL~	=>  Location: PIN_126,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCONFIG~	=>  Location: PIN_129,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_nSTATUS~	=>  Location: PIN_136,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_CONF_DONE~	=>  Location: PIN_138,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_TMS~~padout\ : std_logic;
SIGNAL \~ALTERA_TCK~~padout\ : std_logic;
SIGNAL \~ALTERA_TDI~~padout\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~ALTERA_TMS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TCK~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TDI~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	CPU IS
    PORT (
	Reset : IN std_logic;
	Clk : IN std_logic;
	aluout : OUT std_logic_vector(15 DOWNTO 0)
	);
END CPU;

-- Design Ports Information
-- aluout[0]	=>  Location: PIN_102,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[1]	=>  Location: PIN_97,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[2]	=>  Location: PIN_100,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[3]	=>  Location: PIN_81,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[4]	=>  Location: PIN_93,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[5]	=>  Location: PIN_88,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[6]	=>  Location: PIN_89,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[7]	=>  Location: PIN_91,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[8]	=>  Location: PIN_65,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[9]	=>  Location: PIN_101,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[10]	=>  Location: PIN_84,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[11]	=>  Location: PIN_87,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[12]	=>  Location: PIN_90,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[13]	=>  Location: PIN_92,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[14]	=>  Location: PIN_99,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- aluout[15]	=>  Location: PIN_96,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Clk	=>  Location: PIN_28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Reset	=>  Location: PIN_98,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF CPU IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_Reset : std_logic;
SIGNAL ww_Clk : std_logic;
SIGNAL ww_aluout : std_logic_vector(15 DOWNTO 0);
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTADATAIN_bus\ : std_logic_vector(35 DOWNTO 0);
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTAADDR_bus\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBADDR_bus\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\ : std_logic_vector(35 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC2~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \i6|mux1|Y[15]~8clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i16|LessThan0~3clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i14|func_op[17]~12clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i1|LessThan0~3clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i6|mux2|Y[15]~8clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC2~~eoc\ : std_logic;
SIGNAL \aluout[0]~output_o\ : std_logic;
SIGNAL \aluout[1]~output_o\ : std_logic;
SIGNAL \aluout[2]~output_o\ : std_logic;
SIGNAL \aluout[3]~output_o\ : std_logic;
SIGNAL \aluout[4]~output_o\ : std_logic;
SIGNAL \aluout[5]~output_o\ : std_logic;
SIGNAL \aluout[6]~output_o\ : std_logic;
SIGNAL \aluout[7]~output_o\ : std_logic;
SIGNAL \aluout[8]~output_o\ : std_logic;
SIGNAL \aluout[9]~output_o\ : std_logic;
SIGNAL \aluout[10]~output_o\ : std_logic;
SIGNAL \aluout[11]~output_o\ : std_logic;
SIGNAL \aluout[12]~output_o\ : std_logic;
SIGNAL \aluout[13]~output_o\ : std_logic;
SIGNAL \aluout[14]~output_o\ : std_logic;
SIGNAL \aluout[15]~output_o\ : std_logic;
SIGNAL \Clk~input_o\ : std_logic;
SIGNAL \Clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \Reset~input_o\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~1\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~3\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~2_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[1]~1_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~0_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[0]~0_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|dffe3a[0]~feeder_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|dffe3a[1]~0_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|dffe3a[1]~_wirecell_combout\ : std_logic;
SIGNAL \i1|Mux8~1_combout\ : std_logic;
SIGNAL \i1|mem_out[15]~61_combout\ : std_logic;
SIGNAL \i1|mem_out[15]~62_combout\ : std_logic;
SIGNAL \i1|Mux10~0_combout\ : std_logic;
SIGNAL \i1|mem_out[10]~41_combout\ : std_logic;
SIGNAL \i1|mem_out[10]~42_combout\ : std_logic;
SIGNAL \i6|mux1|Y[10]~1_combout\ : std_logic;
SIGNAL \i6|mux1|Y[10]~3_combout\ : std_logic;
SIGNAL \i1|Mux6~0_combout\ : std_logic;
SIGNAL \i1|mem_out[6]~25_combout\ : std_logic;
SIGNAL \i1|mem_out[6]~26_combout\ : std_logic;
SIGNAL \i32|Add0~20_combout\ : std_logic;
SIGNAL \i30|process_0~0_combout\ : std_logic;
SIGNAL \i30|output~0_combout\ : std_logic;
SIGNAL \i18|opcode_s[3]~feeder_combout\ : std_logic;
SIGNAL \i30|process_0~2_combout\ : std_logic;
SIGNAL \i30|process_0~1_combout\ : std_logic;
SIGNAL \i30|output~1_combout\ : std_logic;
SIGNAL \i32|Add0~38_combout\ : std_logic;
SIGNAL \i1|Mux7~0_combout\ : std_logic;
SIGNAL \i1|mem_out[7]~29_combout\ : std_logic;
SIGNAL \i1|mem_out[7]~30_combout\ : std_logic;
SIGNAL \i5|instr_8_0_s[7]~feeder_combout\ : std_logic;
SIGNAL \i32|Add0~22_combout\ : std_logic;
SIGNAL \i33|Y[15]~0_combout\ : std_logic;
SIGNAL \i32|Add0~23_combout\ : std_logic;
SIGNAL \i1|Mux11~0_combout\ : std_logic;
SIGNAL \i1|mem_out[11]~45_combout\ : std_logic;
SIGNAL \i1|mem_out[11]~46_combout\ : std_logic;
SIGNAL \i8|process_0~6_combout\ : std_logic;
SIGNAL \i7|instr_11_9_s[1]~feeder_combout\ : std_logic;
SIGNAL \i7|instr_11_9_s[0]~feeder_combout\ : std_logic;
SIGNAL \i15|instr_11_9_s[1]~feeder_combout\ : std_logic;
SIGNAL \i8|process_0~5_combout\ : std_logic;
SIGNAL \i8|process_0~7_combout\ : std_logic;
SIGNAL \i8|process_0~2_combout\ : std_logic;
SIGNAL \i1|Mux1~0_combout\ : std_logic;
SIGNAL \i1|mem_out[1]~5_combout\ : std_logic;
SIGNAL \i1|mem_out[1]~6_combout\ : std_logic;
SIGNAL \i1|Mux2~0_combout\ : std_logic;
SIGNAL \i1|mem_out[2]~9_combout\ : std_logic;
SIGNAL \i1|mem_out[2]~10_combout\ : std_logic;
SIGNAL \i1|Mux3~0_combout\ : std_logic;
SIGNAL \i1|mem_out[3]~13_combout\ : std_logic;
SIGNAL \i1|mem_out[3]~14_combout\ : std_logic;
SIGNAL \i1|Mux4~0_combout\ : std_logic;
SIGNAL \i1|mem_out[4]~17_combout\ : std_logic;
SIGNAL \i1|mem_out[4]~18_combout\ : std_logic;
SIGNAL \i1|Mux5~0_combout\ : std_logic;
SIGNAL \i1|mem_out[5]~21_combout\ : std_logic;
SIGNAL \i1|mem_out[5]~22_combout\ : std_logic;
SIGNAL \i6|mux1|Y[10]~0_combout\ : std_logic;
SIGNAL \i2|sel[11]~8_combout\ : std_logic;
SIGNAL \i2|sel[4]~4_combout\ : std_logic;
SIGNAL \i2|sel[11]~5_combout\ : std_logic;
SIGNAL \i2|comb~10_combout\ : std_logic;
SIGNAL \i2|comb~11_combout\ : std_logic;
SIGNAL \i2|sel[4]~14_combout\ : std_logic;
SIGNAL \i2|sel[15]~15_combout\ : std_logic;
SIGNAL \i2|sel[14]~16_combout\ : std_logic;
SIGNAL \i2|sel[14]~18_combout\ : std_logic;
SIGNAL \i2|sel[14]~24_combout\ : std_logic;
SIGNAL \i2|sel[14]~19_combout\ : std_logic;
SIGNAL \i2|comb~26_combout\ : std_logic;
SIGNAL \i2|comb~27_combout\ : std_logic;
SIGNAL \i2|sel[15]~13_combout\ : std_logic;
SIGNAL \i2|sel[15]~23_combout\ : std_logic;
SIGNAL \i2|sel[15]~17_combout\ : std_logic;
SIGNAL \i2|comb~24_combout\ : std_logic;
SIGNAL \i2|comb~25_combout\ : std_logic;
SIGNAL \i2|sel[4]~22_combout\ : std_logic;
SIGNAL \i2|comb~23_combout\ : std_logic;
SIGNAL \i2|comb~22_combout\ : std_logic;
SIGNAL \i2|sel[2]~20_combout\ : std_logic;
SIGNAL \i2|comb~17_combout\ : std_logic;
SIGNAL \i2|comb~16_combout\ : std_logic;
SIGNAL \i2|sel[15]~12_combout\ : std_logic;
SIGNAL \i2|comb~21_combout\ : std_logic;
SIGNAL \i2|comb~20_combout\ : std_logic;
SIGNAL \i2|sel[1]~21_combout\ : std_logic;
SIGNAL \i2|comb~19_combout\ : std_logic;
SIGNAL \i2|comb~18_combout\ : std_logic;
SIGNAL \i2|sel[12]~11_combout\ : std_logic;
SIGNAL \i2|comb~14_combout\ : std_logic;
SIGNAL \i2|comb~15_combout\ : std_logic;
SIGNAL \i2|sel[13]~9_combout\ : std_logic;
SIGNAL \i2|sel[13]~10_combout\ : std_logic;
SIGNAL \i2|comb~12_combout\ : std_logic;
SIGNAL \i2|comb~13_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a21\ : std_logic;
SIGNAL \i32|Add0~36_combout\ : std_logic;
SIGNAL \i32|Add0~37_combout\ : std_logic;
SIGNAL \i1|Mux8~0_combout\ : std_logic;
SIGNAL \i1|mem_out[8]~33_combout\ : std_logic;
SIGNAL \i1|mem_out[8]~34_combout\ : std_logic;
SIGNAL \i5|instr_8_0_s[8]~feeder_combout\ : std_logic;
SIGNAL \i32|Add0~25_combout\ : std_logic;
SIGNAL \i32|Add0~39_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a5\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\ : std_logic;
SIGNAL \i12|Y[2]~21_combout\ : std_logic;
SIGNAL \i18|instr_5_3_s[2]~feeder_combout\ : std_logic;
SIGNAL \i8|Equal5~0_combout\ : std_logic;
SIGNAL \i8|process_0~0_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\ : std_logic;
SIGNAL \i8|process_0~1_combout\ : std_logic;
SIGNAL \i12|Y[12]~4_combout\ : std_logic;
SIGNAL \i8|process_0~8_combout\ : std_logic;
SIGNAL \i8|process_0~9_combout\ : std_logic;
SIGNAL \i8|process_0~10_combout\ : std_logic;
SIGNAL \i12|Y[12]~5_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a22\ : std_logic;
SIGNAL \i16|Mux2~0_combout\ : std_logic;
SIGNAL \i16|LessThan0~3clkctrl_outclk\ : std_logic;
SIGNAL \i16|mem_out[2]~9_combout\ : std_logic;
SIGNAL \i16|mem_out[2]~10_combout\ : std_logic;
SIGNAL \i17|Y[2]~2_combout\ : std_logic;
SIGNAL \i12|Y[2]~19_combout\ : std_logic;
SIGNAL \i12|Y[2]~20_combout\ : std_logic;
SIGNAL \i12|Y[2]~22_combout\ : std_logic;
SIGNAL \i9|process_0~0_combout\ : std_logic;
SIGNAL \i9|process_0~1_combout\ : std_logic;
SIGNAL \i9|process_0~3_combout\ : std_logic;
SIGNAL \i9|process_0~2_combout\ : std_logic;
SIGNAL \i9|process_0~4_combout\ : std_logic;
SIGNAL \i9|process_0~6_combout\ : std_logic;
SIGNAL \i9|process_0~7_combout\ : std_logic;
SIGNAL \i9|process_0~5_combout\ : std_logic;
SIGNAL \i9|process_0~8_combout\ : std_logic;
SIGNAL \i9|process_0~9_combout\ : std_logic;
SIGNAL \i13|Y[9]~2_combout\ : std_logic;
SIGNAL \i13|Y[9]~3_combout\ : std_logic;
SIGNAL \i13|Y[9]~0_combout\ : std_logic;
SIGNAL \i13|Y[9]~1_combout\ : std_logic;
SIGNAL \i13|Y[9]~4_combout\ : std_logic;
SIGNAL \i13|Y[9]~5_combout\ : std_logic;
SIGNAL \i13|Y[9]~6_combout\ : std_logic;
SIGNAL \i6|mux2|Y[15]~8_combout\ : std_logic;
SIGNAL \i6|mux2|Y[15]~8clkctrl_outclk\ : std_logic;
SIGNAL \i6|R8|F3|F1|B~0_combout\ : std_logic;
SIGNAL \i16|Mux5~0_combout\ : std_logic;
SIGNAL \i16|mem_out[5]~21_combout\ : std_logic;
SIGNAL \i16|mem_out[5]~22_combout\ : std_logic;
SIGNAL \i6|R8|F6|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F6|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a30\ : std_logic;
SIGNAL \i15|sel_lines_s[12]~feeder_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a31\ : std_logic;
SIGNAL \i21|Y[1]~0_combout\ : std_logic;
SIGNAL \i21|Y[1]~1_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\ : std_logic;
SIGNAL \i21|Y[0]~4_combout\ : std_logic;
SIGNAL \i21|Y[0]~5_combout\ : std_logic;
SIGNAL \i21|Y[2]~2_combout\ : std_logic;
SIGNAL \i15|instr_2_0_s[2]~feeder_combout\ : std_logic;
SIGNAL \i21|Y[2]~3_combout\ : std_logic;
SIGNAL \i6|generate_enf:7:and1|Y~0_combout\ : std_logic;
SIGNAL \i6|R8|F6|F1|B~q\ : std_logic;
SIGNAL \i6|generate_enf:4:and1|Y~combout\ : std_logic;
SIGNAL \i6|R5|F6|F1|B~q\ : std_logic;
SIGNAL \i6|generate_enf:3:and1|Y~combout\ : std_logic;
SIGNAL \i6|R4|F6|F1|B~q\ : std_logic;
SIGNAL \i6|generate_enf:1:and1|Y~combout\ : std_logic;
SIGNAL \i6|R2|F6|F1|B~q\ : std_logic;
SIGNAL \i6|generate_enf:5:and1|Y~combout\ : std_logic;
SIGNAL \i6|R6|F6|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[5]~25_combout\ : std_logic;
SIGNAL \i6|mux1|Y[5]~26_combout\ : std_logic;
SIGNAL \i6|mux1|Y[5]~27_combout\ : std_logic;
SIGNAL \i6|generate_enf:2:and1|Y~combout\ : std_logic;
SIGNAL \i6|R3|F6|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[5]~28_combout\ : std_logic;
SIGNAL \i6|mux1|Y[15]~8_combout\ : std_logic;
SIGNAL \i6|mux1|Y[15]~8clkctrl_outclk\ : std_logic;
SIGNAL \i12|Y[5]~30_combout\ : std_logic;
SIGNAL \i12|Y[5]~31_combout\ : std_logic;
SIGNAL \i12|Y[5]~32_combout\ : std_logic;
SIGNAL \i12|Y[5]~33_combout\ : std_logic;
SIGNAL \i6|R3|F5|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[2]~1_combout\ : std_logic;
SIGNAL \i6|mux2|Y[2]~3_combout\ : std_logic;
SIGNAL \i6|mux2|Y[2]~2_combout\ : std_logic;
SIGNAL \i6|R6|F5|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F5|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[4]~4_combout\ : std_logic;
SIGNAL \i6|R4|F5|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F5|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[4]~5_combout\ : std_logic;
SIGNAL \i6|R8|F5|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[2]~0_combout\ : std_logic;
SIGNAL \i6|mux2|Y[4]~6_combout\ : std_logic;
SIGNAL \i6|mux2|Y[4]~7_combout\ : std_logic;
SIGNAL \i7|D2_output_s[4]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[4]~7_combout\ : std_logic;
SIGNAL \i13|Y[4]~8_combout\ : std_logic;
SIGNAL \i13|Y[4]~9_combout\ : std_logic;
SIGNAL \i16|Mux3~0_combout\ : std_logic;
SIGNAL \i16|mem_out[3]~13_combout\ : std_logic;
SIGNAL \i16|mem_out[3]~14_combout\ : std_logic;
SIGNAL \i17|Y[3]~1_combout\ : std_logic;
SIGNAL \i6|R8|F4|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R3|F4|F1|B~q\ : std_logic;
SIGNAL \i6|R4|F4|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F4|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F4|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[3]~66_combout\ : std_logic;
SIGNAL \i6|R6|F4|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[3]~67_combout\ : std_logic;
SIGNAL \i6|mux2|Y[3]~68_combout\ : std_logic;
SIGNAL \i6|R7|F4|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R7|F4|F1|B~q\ : std_logic;
SIGNAL \i6|R8|F4|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[3]~69_combout\ : std_logic;
SIGNAL \i13|Y[3]~10_combout\ : std_logic;
SIGNAL \i13|Y[3]~11_combout\ : std_logic;
SIGNAL \i13|Y[3]~12_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a2\ : std_logic;
SIGNAL \i6|mux1|Y[3]~9_combout\ : std_logic;
SIGNAL \i6|mux1|Y[3]~10_combout\ : std_logic;
SIGNAL \i6|mux1|Y[3]~11_combout\ : std_logic;
SIGNAL \i6|mux1|Y[3]~12_combout\ : std_logic;
SIGNAL \i12|Y[3]~15_combout\ : std_logic;
SIGNAL \i12|Y[3]~16_combout\ : std_logic;
SIGNAL \i12|Y[3]~17_combout\ : std_logic;
SIGNAL \i12|Y[3]~18_combout\ : std_logic;
SIGNAL \i16|Mux1~0_combout\ : std_logic;
SIGNAL \i16|mem_out[1]~1_combout\ : std_logic;
SIGNAL \i16|mem_out[1]~2_combout\ : std_logic;
SIGNAL \i17|Y[1]~3_combout\ : std_logic;
SIGNAL \i6|R8|F2|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F2|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R7|F2|F1|B~q\ : std_logic;
SIGNAL \i6|R8|F2|F1|B~q\ : std_logic;
SIGNAL \i6|R3|F2|F1|B~q\ : std_logic;
SIGNAL \i6|R4|F2|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F2|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F2|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F2|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[1]~58_combout\ : std_logic;
SIGNAL \i6|mux2|Y[1]~59_combout\ : std_logic;
SIGNAL \i6|mux2|Y[1]~60_combout\ : std_logic;
SIGNAL \i6|mux2|Y[1]~61_combout\ : std_logic;
SIGNAL \i13|Y[1]~16_combout\ : std_logic;
SIGNAL \i13|Y[1]~17_combout\ : std_logic;
SIGNAL \i13|Y[1]~18_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a9\ : std_logic;
SIGNAL \i12|Y[0]~26_combout\ : std_logic;
SIGNAL \i16|Mux0~0_combout\ : std_logic;
SIGNAL \i16|mem_out[0]~5_combout\ : std_logic;
SIGNAL \i16|mem_out[0]~6_combout\ : std_logic;
SIGNAL \i17|Y[0]~4_combout\ : std_logic;
SIGNAL \i6|R8|F1|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R3|F1|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F1|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F1|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F1|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[0]~21_combout\ : std_logic;
SIGNAL \i6|R4|F1|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[0]~22_combout\ : std_logic;
SIGNAL \i6|mux1|Y[0]~23_combout\ : std_logic;
SIGNAL \i6|R8|F1|F1|B~q\ : std_logic;
SIGNAL \i6|R7|F1|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[0]~24_combout\ : std_logic;
SIGNAL \i12|Y[0]~27_combout\ : std_logic;
SIGNAL \i12|Y[0]~28_combout\ : std_logic;
SIGNAL \i12|Y[0]~68_combout\ : std_logic;
SIGNAL \i14|Add1~1\ : std_logic;
SIGNAL \i14|Add1~3\ : std_logic;
SIGNAL \i14|Add1~5\ : std_logic;
SIGNAL \i14|Add1~7\ : std_logic;
SIGNAL \i14|Add1~8_combout\ : std_logic;
SIGNAL \i14|Add1~6_combout\ : std_logic;
SIGNAL \i14|Add1~4_combout\ : std_logic;
SIGNAL \i14|Add1~2_combout\ : std_logic;
SIGNAL \i14|func_op[4]~3_combout\ : std_logic;
SIGNAL \i14|func_op[4]~4_combout\ : std_logic;
SIGNAL \i15|ALU_output_s[14]~feeder_combout\ : std_logic;
SIGNAL \i16|Mux14~0_combout\ : std_logic;
SIGNAL \i16|mem_out[14]~57_combout\ : std_logic;
SIGNAL \i16|mem_out[14]~58_combout\ : std_logic;
SIGNAL \i17|Y[14]~14_combout\ : std_logic;
SIGNAL \i6|R8|F15|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F15|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R7|F15|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F15|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F15|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[14]~46_combout\ : std_logic;
SIGNAL \i6|R4|F15|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F15|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[14]~47_combout\ : std_logic;
SIGNAL \i6|R3|F15|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[14]~48_combout\ : std_logic;
SIGNAL \i6|R8|F15|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[14]~49_combout\ : std_logic;
SIGNAL \i13|Y[14]~49_combout\ : std_logic;
SIGNAL \i13|Y[14]~50_combout\ : std_logic;
SIGNAL \i13|Y[14]~51_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a19\ : std_logic;
SIGNAL \i12|Y[13]~58_combout\ : std_logic;
SIGNAL \i14|func_op[17]~12_combout\ : std_logic;
SIGNAL \i14|func_op[17]~12clkctrl_outclk\ : std_logic;
SIGNAL \i6|R7|F14|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R7|F14|F1|B~q\ : std_logic;
SIGNAL \i6|R3|F14|F1|B~q\ : std_logic;
SIGNAL \i6|R4|F14|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F14|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F14|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[13]~42_combout\ : std_logic;
SIGNAL \i6|R5|F14|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[13]~43_combout\ : std_logic;
SIGNAL \i6|mux2|Y[13]~44_combout\ : std_logic;
SIGNAL \i6|mux2|Y[13]~45_combout\ : std_logic;
SIGNAL \i7|D2_output_s[13]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[13]~46_combout\ : std_logic;
SIGNAL \i13|Y[13]~47_combout\ : std_logic;
SIGNAL \i13|Y[13]~48_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a18\ : std_logic;
SIGNAL \i6|R4|F13|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F13|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F13|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[12]~38_combout\ : std_logic;
SIGNAL \i6|R6|F13|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[12]~39_combout\ : std_logic;
SIGNAL \i6|R3|F13|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[12]~40_combout\ : std_logic;
SIGNAL \i6|R8|F13|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[12]~41_combout\ : std_logic;
SIGNAL \i7|D2_output_s[12]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[12]~43_combout\ : std_logic;
SIGNAL \i13|Y[12]~44_combout\ : std_logic;
SIGNAL \i13|Y[12]~45_combout\ : std_logic;
SIGNAL \i14|func_op[17]~49_combout\ : std_logic;
SIGNAL \i16|Mux11~0_combout\ : std_logic;
SIGNAL \i16|mem_out[11]~45_combout\ : std_logic;
SIGNAL \i16|mem_out[11]~46_combout\ : std_logic;
SIGNAL \i15|ALU_output_s[11]~feeder_combout\ : std_logic;
SIGNAL \i17|Y[11]~11_combout\ : std_logic;
SIGNAL \i6|R8|F12|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F12|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R7|F12|F1|B~q\ : std_logic;
SIGNAL \i6|R3|F12|F1|B~q\ : std_logic;
SIGNAL \i6|R4|F12|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R4|F12|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F12|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F12|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[11]~33_combout\ : std_logic;
SIGNAL \i6|mux2|Y[11]~34_combout\ : std_logic;
SIGNAL \i6|R5|F12|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R5|F12|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[11]~35_combout\ : std_logic;
SIGNAL \i6|R8|F12|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[11]~36_combout\ : std_logic;
SIGNAL \i6|mux2|Y[11]~37_combout\ : std_logic;
SIGNAL \i7|D2_output_s[11]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[11]~40_combout\ : std_logic;
SIGNAL \i13|Y[11]~41_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~24_combout\ : std_logic;
SIGNAL \i14|func_op[17]~45_combout\ : std_logic;
SIGNAL \i13|Y[11]~42_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a16\ : std_logic;
SIGNAL \i6|R7|F11|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F11|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F11|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[10]~29_combout\ : std_logic;
SIGNAL \i6|R4|F11|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F11|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[10]~30_combout\ : std_logic;
SIGNAL \i6|R3|F11|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[10]~31_combout\ : std_logic;
SIGNAL \i6|mux2|Y[10]~32_combout\ : std_logic;
SIGNAL \i7|D2_output_s[10]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[10]~37_combout\ : std_logic;
SIGNAL \i13|Y[10]~38_combout\ : std_logic;
SIGNAL \i13|Y[10]~39_combout\ : std_logic;
SIGNAL \i6|R4|F10|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F10|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F10|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[9]~25_combout\ : std_logic;
SIGNAL \i6|R6|F10|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[9]~26_combout\ : std_logic;
SIGNAL \i6|mux2|Y[9]~27_combout\ : std_logic;
SIGNAL \i6|R8|F10|F1|B~q\ : std_logic;
SIGNAL \i6|R7|F10|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[9]~28_combout\ : std_logic;
SIGNAL \i7|D2_output_s[9]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[9]~34_combout\ : std_logic;
SIGNAL \i13|Y[9]~35_combout\ : std_logic;
SIGNAL \i13|Y[9]~36_combout\ : std_logic;
SIGNAL \i6|R8|F9|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F9|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F9|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[8]~21_combout\ : std_logic;
SIGNAL \i6|R4|F9|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F9|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[8]~22_combout\ : std_logic;
SIGNAL \i6|mux2|Y[8]~23_combout\ : std_logic;
SIGNAL \i6|R3|F9|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[8]~24_combout\ : std_logic;
SIGNAL \i7|D2_output_s[8]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[8]~31_combout\ : std_logic;
SIGNAL \i13|Y[8]~32_combout\ : std_logic;
SIGNAL \i13|Y[8]~33_combout\ : std_logic;
SIGNAL \i16|Mux7~0_combout\ : std_logic;
SIGNAL \i16|mem_out[7]~29_combout\ : std_logic;
SIGNAL \i16|mem_out[7]~30_combout\ : std_logic;
SIGNAL \i6|R2|F8|F1|B~q\ : std_logic;
SIGNAL \i6|R5|F8|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[7]~17_combout\ : std_logic;
SIGNAL \i6|R4|F8|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F8|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[7]~18_combout\ : std_logic;
SIGNAL \i6|R3|F8|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[7]~19_combout\ : std_logic;
SIGNAL \i6|R8|F8|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[7]~20_combout\ : std_logic;
SIGNAL \i13|Y[7]~28_combout\ : std_logic;
SIGNAL \i13|Y[7]~29_combout\ : std_logic;
SIGNAL \i13|Y[7]~30_combout\ : std_logic;
SIGNAL \i14|func_op[4]~82_combout\ : std_logic;
SIGNAL \i6|R6|F7|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F7|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[6]~13_combout\ : std_logic;
SIGNAL \i6|R5|F7|F1|B~q\ : std_logic;
SIGNAL \i6|R4|F7|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[6]~14_combout\ : std_logic;
SIGNAL \i6|mux2|Y[6]~15_combout\ : std_logic;
SIGNAL \i6|R3|F7|F1|B~q\ : std_logic;
SIGNAL \i6|R7|F7|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R7|F7|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[6]~16_combout\ : std_logic;
SIGNAL \i7|D2_output_s[6]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[6]~25_combout\ : std_logic;
SIGNAL \i13|Y[6]~26_combout\ : std_logic;
SIGNAL \i13|Y[6]~27_combout\ : std_logic;
SIGNAL \i14|func_op[4]~6_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~20_combout\ : std_logic;
SIGNAL \i14|func_op[17]~7_combout\ : std_logic;
SIGNAL \i14|Add3~11\ : std_logic;
SIGNAL \i14|Add3~12_combout\ : std_logic;
SIGNAL \i14|Add3~1\ : std_logic;
SIGNAL \i14|Add3~3\ : std_logic;
SIGNAL \i14|Add3~5\ : std_logic;
SIGNAL \i14|Add3~7\ : std_logic;
SIGNAL \i14|Add3~8_combout\ : std_logic;
SIGNAL \i14|Add3~6_combout\ : std_logic;
SIGNAL \i14|Add3~0_combout\ : std_logic;
SIGNAL \i14|Add0~1\ : std_logic;
SIGNAL \i14|Add0~3\ : std_logic;
SIGNAL \i14|Add0~5\ : std_logic;
SIGNAL \i14|Add0~7\ : std_logic;
SIGNAL \i14|Add0~9\ : std_logic;
SIGNAL \i14|Add0~11\ : std_logic;
SIGNAL \i14|Add0~12_combout\ : std_logic;
SIGNAL \i14|func_op[8]~33_combout\ : std_logic;
SIGNAL \i14|func_op[8]~34_combout\ : std_logic;
SIGNAL \i14|Add1~9\ : std_logic;
SIGNAL \i14|Add1~11\ : std_logic;
SIGNAL \i14|Add1~12_combout\ : std_logic;
SIGNAL \i14|func_op[8]~35_combout\ : std_logic;
SIGNAL \i14|Add2~9\ : std_logic;
SIGNAL \i14|Add2~11\ : std_logic;
SIGNAL \i14|Add2~12_combout\ : std_logic;
SIGNAL \i14|func_op[8]~36_combout\ : std_logic;
SIGNAL \i12|Y[6]~35_combout\ : std_logic;
SIGNAL \i12|Y[6]~36_combout\ : std_logic;
SIGNAL \i12|Y[6]~34_combout\ : std_logic;
SIGNAL \i12|Y[6]~37_combout\ : std_logic;
SIGNAL \i14|Add1~13\ : std_logic;
SIGNAL \i14|Add1~14_combout\ : std_logic;
SIGNAL \i14|func_op[9]~37_combout\ : std_logic;
SIGNAL \i14|Add3~13\ : std_logic;
SIGNAL \i14|Add3~14_combout\ : std_logic;
SIGNAL \i14|Add0~13\ : std_logic;
SIGNAL \i14|Add0~14_combout\ : std_logic;
SIGNAL \i14|func_op[9]~38_combout\ : std_logic;
SIGNAL \i14|func_op[9]~39_combout\ : std_logic;
SIGNAL \i14|Add2~13\ : std_logic;
SIGNAL \i14|Add2~14_combout\ : std_logic;
SIGNAL \i14|func_op[9]~40_combout\ : std_logic;
SIGNAL \i17|Y[7]~7_combout\ : std_logic;
SIGNAL \i6|R8|F8|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F8|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[7]~33_combout\ : std_logic;
SIGNAL \i6|mux1|Y[7]~34_combout\ : std_logic;
SIGNAL \i6|mux1|Y[7]~35_combout\ : std_logic;
SIGNAL \i6|mux1|Y[7]~36_combout\ : std_logic;
SIGNAL \i12|Y[7]~39_combout\ : std_logic;
SIGNAL \i12|Y[7]~40_combout\ : std_logic;
SIGNAL \i12|Y[7]~38_combout\ : std_logic;
SIGNAL \i12|Y[7]~41_combout\ : std_logic;
SIGNAL \i14|Add3~15\ : std_logic;
SIGNAL \i14|Add3~17\ : std_logic;
SIGNAL \i14|Add3~19\ : std_logic;
SIGNAL \i14|Add3~20_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~23_combout\ : std_logic;
SIGNAL \i14|Add3~18_combout\ : std_logic;
SIGNAL \i14|Add3~16_combout\ : std_logic;
SIGNAL \i14|Add0~15\ : std_logic;
SIGNAL \i14|Add0~17\ : std_logic;
SIGNAL \i14|Add0~19\ : std_logic;
SIGNAL \i14|Add0~20_combout\ : std_logic;
SIGNAL \i14|func_op[17]~46_combout\ : std_logic;
SIGNAL \i14|func_op[12]~52_combout\ : std_logic;
SIGNAL \i14|Add1~15\ : std_logic;
SIGNAL \i14|Add1~17\ : std_logic;
SIGNAL \i14|Add1~19\ : std_logic;
SIGNAL \i14|Add1~20_combout\ : std_logic;
SIGNAL \i14|Add1~18_combout\ : std_logic;
SIGNAL \i14|Add2~15\ : std_logic;
SIGNAL \i14|Add2~17\ : std_logic;
SIGNAL \i14|Add2~19\ : std_logic;
SIGNAL \i14|Add2~20_combout\ : std_logic;
SIGNAL \i14|func_op[12]~53_combout\ : std_logic;
SIGNAL \i14|func_op[12]~54_combout\ : std_logic;
SIGNAL \i14|func_op[12]~55_combout\ : std_logic;
SIGNAL \i12|Y[10]~49_combout\ : std_logic;
SIGNAL \i12|Y[10]~50_combout\ : std_logic;
SIGNAL \i12|Y[10]~51_combout\ : std_logic;
SIGNAL \i14|Add3~21\ : std_logic;
SIGNAL \i14|Add3~22_combout\ : std_logic;
SIGNAL \i14|Add0~21\ : std_logic;
SIGNAL \i14|Add0~22_combout\ : std_logic;
SIGNAL \i14|func_op[13]~56_combout\ : std_logic;
SIGNAL \i14|Add1~21\ : std_logic;
SIGNAL \i14|Add1~22_combout\ : std_logic;
SIGNAL \i14|Add2~21\ : std_logic;
SIGNAL \i14|Add2~22_combout\ : std_logic;
SIGNAL \i14|func_op[13]~57_combout\ : std_logic;
SIGNAL \i14|Z~41_combout\ : std_logic;
SIGNAL \i14|func_op[13]~58_combout\ : std_logic;
SIGNAL \i14|func_op[13]~59_combout\ : std_logic;
SIGNAL \i6|mux1|Y[11]~49_combout\ : std_logic;
SIGNAL \i6|mux1|Y[11]~50_combout\ : std_logic;
SIGNAL \i6|mux1|Y[11]~51_combout\ : std_logic;
SIGNAL \i6|mux1|Y[11]~52_combout\ : std_logic;
SIGNAL \i12|Y[11]~52_combout\ : std_logic;
SIGNAL \i12|Y[11]~53_combout\ : std_logic;
SIGNAL \i12|Y[11]~54_combout\ : std_logic;
SIGNAL \i14|Add3~23\ : std_logic;
SIGNAL \i14|Add3~24_combout\ : std_logic;
SIGNAL \i14|Add0~23\ : std_logic;
SIGNAL \i14|Add0~24_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~19_combout\ : std_logic;
SIGNAL \i14|func_op[14]~60_combout\ : std_logic;
SIGNAL \i14|Add1~23\ : std_logic;
SIGNAL \i14|Add1~24_combout\ : std_logic;
SIGNAL \i14|Add2~23\ : std_logic;
SIGNAL \i14|Add2~24_combout\ : std_logic;
SIGNAL \i14|func_op[14]~61_combout\ : std_logic;
SIGNAL \i14|func_op[14]~62_combout\ : std_logic;
SIGNAL \i14|func_op[14]~63_combout\ : std_logic;
SIGNAL \i12|Y[12]~55_combout\ : std_logic;
SIGNAL \i12|Y[12]~56_combout\ : std_logic;
SIGNAL \i12|Y[12]~57_combout\ : std_logic;
SIGNAL \i14|Add3~25\ : std_logic;
SIGNAL \i14|Add3~26_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~25_combout\ : std_logic;
SIGNAL \i14|Add0~25\ : std_logic;
SIGNAL \i14|Add0~26_combout\ : std_logic;
SIGNAL \i14|func_op[15]~64_combout\ : std_logic;
SIGNAL \i14|Add1~25\ : std_logic;
SIGNAL \i14|Add1~26_combout\ : std_logic;
SIGNAL \i14|Add2~25\ : std_logic;
SIGNAL \i14|Add2~26_combout\ : std_logic;
SIGNAL \i14|func_op[15]~65_combout\ : std_logic;
SIGNAL \i14|func_op[15]~66_combout\ : std_logic;
SIGNAL \i14|func_op[15]~67_combout\ : std_logic;
SIGNAL \i12|Y[13]~59_combout\ : std_logic;
SIGNAL \i12|Y[13]~60_combout\ : std_logic;
SIGNAL \i14|Add1~27\ : std_logic;
SIGNAL \i14|Add1~28_combout\ : std_logic;
SIGNAL \i14|Add3~27\ : std_logic;
SIGNAL \i14|Add3~28_combout\ : std_logic;
SIGNAL \i14|Add0~27\ : std_logic;
SIGNAL \i14|Add0~28_combout\ : std_logic;
SIGNAL \i14|func_op[16]~68_combout\ : std_logic;
SIGNAL \i14|Add2~27\ : std_logic;
SIGNAL \i14|Add2~28_combout\ : std_logic;
SIGNAL \i14|func_op[16]~69_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_notB~0_combout\ : std_logic;
SIGNAL \i14|func_op[16]~70_combout\ : std_logic;
SIGNAL \i14|func_op[16]~71_combout\ : std_logic;
SIGNAL \i12|Y[14]~61_combout\ : std_logic;
SIGNAL \i6|mux1|Y[14]~61_combout\ : std_logic;
SIGNAL \i6|mux1|Y[14]~62_combout\ : std_logic;
SIGNAL \i6|mux1|Y[14]~63_combout\ : std_logic;
SIGNAL \i6|mux1|Y[14]~64_combout\ : std_logic;
SIGNAL \i12|Y[14]~62_combout\ : std_logic;
SIGNAL \i12|Y[14]~63_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~26_combout\ : std_logic;
SIGNAL \i12|Y[15]~64_combout\ : std_logic;
SIGNAL \i12|Y[15]~65_combout\ : std_logic;
SIGNAL \i12|Y[15]~66_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~16_combout\ : std_logic;
SIGNAL \i12|Y[2]~29_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~17_combout\ : std_logic;
SIGNAL \i14|Carry~8_combout\ : std_logic;
SIGNAL \i14|Carry~9_combout\ : std_logic;
SIGNAL \i14|Carry~10_combout\ : std_logic;
SIGNAL \i14|Carry~11_combout\ : std_logic;
SIGNAL \i14|Carry~12_combout\ : std_logic;
SIGNAL \i14|Carry~13_combout\ : std_logic;
SIGNAL \i14|Carry~14_combout\ : std_logic;
SIGNAL \i14|Carry~15_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~21_combout\ : std_logic;
SIGNAL \i14|Carry~16_combout\ : std_logic;
SIGNAL \i14|Carry~17_combout\ : std_logic;
SIGNAL \i14|Carry~18_combout\ : std_logic;
SIGNAL \i14|Carry~19_combout\ : std_logic;
SIGNAL \i14|Carry~20_combout\ : std_logic;
SIGNAL \i14|Carry~21_combout\ : std_logic;
SIGNAL \i14|Carry~22_combout\ : std_logic;
SIGNAL \i14|Carry~79_combout\ : std_logic;
SIGNAL \i14|Carry~78_combout\ : std_logic;
SIGNAL \i14|Carry~77_combout\ : std_logic;
SIGNAL \i14|Carry~76_combout\ : std_logic;
SIGNAL \i14|Carry~61_combout\ : std_logic;
SIGNAL \i14|Carry~52_combout\ : std_logic;
SIGNAL \i14|Carry~50_combout\ : std_logic;
SIGNAL \i14|Carry~67_combout\ : std_logic;
SIGNAL \i14|Carry~62_combout\ : std_logic;
SIGNAL \i14|Carry~64_combout\ : std_logic;
SIGNAL \i14|Carry~63_combout\ : std_logic;
SIGNAL \i14|Carry~65_combout\ : std_logic;
SIGNAL \i14|Carry~66_combout\ : std_logic;
SIGNAL \i14|Carry~68_combout\ : std_logic;
SIGNAL \i14|Carry~69_combout\ : std_logic;
SIGNAL \i14|Carry~70_combout\ : std_logic;
SIGNAL \i14|Carry~71_combout\ : std_logic;
SIGNAL \i14|Carry~72_combout\ : std_logic;
SIGNAL \i14|Carry~73_combout\ : std_logic;
SIGNAL \i14|Carry~74_combout\ : std_logic;
SIGNAL \i14|Carry~75_combout\ : std_logic;
SIGNAL \i14|Carry~48_combout\ : std_logic;
SIGNAL \i14|Carry~49_combout\ : std_logic;
SIGNAL \i14|Carry~51_combout\ : std_logic;
SIGNAL \i14|Carry~53_combout\ : std_logic;
SIGNAL \i14|Carry~54_combout\ : std_logic;
SIGNAL \i14|Carry~55_combout\ : std_logic;
SIGNAL \i14|Carry~56_combout\ : std_logic;
SIGNAL \i14|Carry~57_combout\ : std_logic;
SIGNAL \i14|Carry~58_combout\ : std_logic;
SIGNAL \i14|Carry~59_combout\ : std_logic;
SIGNAL \i14|Carry~60_combout\ : std_logic;
SIGNAL \i14|func_op[1]~76_combout\ : std_logic;
SIGNAL \i14|Carry~23_combout\ : std_logic;
SIGNAL \i14|Carry~24_combout\ : std_logic;
SIGNAL \i14|Carry~25_combout\ : std_logic;
SIGNAL \i14|Carry~26_combout\ : std_logic;
SIGNAL \i14|Carry~27_combout\ : std_logic;
SIGNAL \i14|Carry~28_combout\ : std_logic;
SIGNAL \i14|Carry~29_combout\ : std_logic;
SIGNAL \i14|Carry~30_combout\ : std_logic;
SIGNAL \i14|Carry~31_combout\ : std_logic;
SIGNAL \i14|Carry~32_combout\ : std_logic;
SIGNAL \i14|Carry~33_combout\ : std_logic;
SIGNAL \i14|Carry~34_combout\ : std_logic;
SIGNAL \i14|Carry~35_combout\ : std_logic;
SIGNAL \i14|Carry~36_combout\ : std_logic;
SIGNAL \i14|Carry~37_combout\ : std_logic;
SIGNAL \i14|Carry~38_combout\ : std_logic;
SIGNAL \i14|Carry~39_combout\ : std_logic;
SIGNAL \i14|Carry~40_combout\ : std_logic;
SIGNAL \i14|Carry~41_combout\ : std_logic;
SIGNAL \i14|Carry~42_combout\ : std_logic;
SIGNAL \i14|Carry~43_combout\ : std_logic;
SIGNAL \i14|Carry~44_combout\ : std_logic;
SIGNAL \i14|Carry~45_combout\ : std_logic;
SIGNAL \i14|Carry~46_combout\ : std_logic;
SIGNAL \i14|Carry~47_combout\ : std_logic;
SIGNAL \i14|func_op[1]~77_combout\ : std_logic;
SIGNAL \i14|func_op[1]~83_combout\ : std_logic;
SIGNAL \i14|func_op[1]~84_combout\ : std_logic;
SIGNAL \i15|cs~q\ : std_logic;
SIGNAL \i14|Add2~1\ : std_logic;
SIGNAL \i14|Add2~3\ : std_logic;
SIGNAL \i14|Add2~5\ : std_logic;
SIGNAL \i14|Add2~7\ : std_logic;
SIGNAL \i14|Add2~8_combout\ : std_logic;
SIGNAL \i14|Add0~8_combout\ : std_logic;
SIGNAL \i14|func_op[6]~8_combout\ : std_logic;
SIGNAL \i14|func_op[6]~9_combout\ : std_logic;
SIGNAL \i14|func_op[6]~10_combout\ : std_logic;
SIGNAL \i14|func_op[6]~11_combout\ : std_logic;
SIGNAL \i15|ALU_output_s[4]~feeder_combout\ : std_logic;
SIGNAL \i16|Mux4~0_combout\ : std_logic;
SIGNAL \i16|mem_out[4]~17_combout\ : std_logic;
SIGNAL \i16|mem_out[4]~18_combout\ : std_logic;
SIGNAL \i17|Y[4]~0_combout\ : std_logic;
SIGNAL \i6|R8|F5|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F5|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[4]~4_combout\ : std_logic;
SIGNAL \i6|mux1|Y[4]~5_combout\ : std_logic;
SIGNAL \i6|mux1|Y[4]~6_combout\ : std_logic;
SIGNAL \i6|mux1|Y[4]~7_combout\ : std_logic;
SIGNAL \i7|D1_output_s[4]~feeder_combout\ : std_logic;
SIGNAL \i12|Y[4]~11_combout\ : std_logic;
SIGNAL \i12|Y[4]~12_combout\ : std_logic;
SIGNAL \i12|Y[4]~13_combout\ : std_logic;
SIGNAL \i12|Y[4]~14_combout\ : std_logic;
SIGNAL \i14|Add3~9\ : std_logic;
SIGNAL \i14|Add3~10_combout\ : std_logic;
SIGNAL \i14|func_op[7]~29_combout\ : std_logic;
SIGNAL \i14|Add0~10_combout\ : std_logic;
SIGNAL \i14|func_op[7]~30_combout\ : std_logic;
SIGNAL \i14|func_op[7]~31_combout\ : std_logic;
SIGNAL \i14|Add2~10_combout\ : std_logic;
SIGNAL \i14|func_op[7]~32_combout\ : std_logic;
SIGNAL \i15|ALU_output_s[5]~feeder_combout\ : std_logic;
SIGNAL \i17|Y[5]~5_combout\ : std_logic;
SIGNAL \i6|mux2|Y[5]~9_combout\ : std_logic;
SIGNAL \i6|mux2|Y[5]~10_combout\ : std_logic;
SIGNAL \i6|mux2|Y[5]~11_combout\ : std_logic;
SIGNAL \i6|mux2|Y[5]~12_combout\ : std_logic;
SIGNAL \i13|Y[5]~22_combout\ : std_logic;
SIGNAL \i13|Y[5]~23_combout\ : std_logic;
SIGNAL \i13|Y[5]~24_combout\ : std_logic;
SIGNAL \i14|Add1~10_combout\ : std_logic;
SIGNAL \i14|Z~3_combout\ : std_logic;
SIGNAL \i14|Add1~29\ : std_logic;
SIGNAL \i14|Add1~30_combout\ : std_logic;
SIGNAL \i14|Z~5_combout\ : std_logic;
SIGNAL \i14|Z~4_combout\ : std_logic;
SIGNAL \i14|Z~2_combout\ : std_logic;
SIGNAL \i14|Z~6_combout\ : std_logic;
SIGNAL \i14|Add2~2_combout\ : std_logic;
SIGNAL \i14|Add2~4_combout\ : std_logic;
SIGNAL \i14|Add2~6_combout\ : std_logic;
SIGNAL \i14|Z~36_combout\ : std_logic;
SIGNAL \i14|Z~37_combout\ : std_logic;
SIGNAL \i14|Add2~29\ : std_logic;
SIGNAL \i14|Add2~30_combout\ : std_logic;
SIGNAL \i14|Z~39_combout\ : std_logic;
SIGNAL \i14|Add2~18_combout\ : std_logic;
SIGNAL \i14|Z~38_combout\ : std_logic;
SIGNAL \i14|Z~40_combout\ : std_logic;
SIGNAL \i14|Z~33_combout\ : std_logic;
SIGNAL \i14|Z~34_combout\ : std_logic;
SIGNAL \i14|Z~35_combout\ : std_logic;
SIGNAL \i14|Z~25_combout\ : std_logic;
SIGNAL \i14|Z~23_combout\ : std_logic;
SIGNAL \i14|Z~24_combout\ : std_logic;
SIGNAL \i14|Z~17_combout\ : std_logic;
SIGNAL \i14|Z~18_combout\ : std_logic;
SIGNAL \i14|Z~21_combout\ : std_logic;
SIGNAL \i14|Z~19_combout\ : std_logic;
SIGNAL \i14|Z~20_combout\ : std_logic;
SIGNAL \i14|Z~22_combout\ : std_logic;
SIGNAL \i14|Z~26_combout\ : std_logic;
SIGNAL \i6|R4|F16|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F16|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F16|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[15]~50_combout\ : std_logic;
SIGNAL \i6|mux2|Y[15]~51_combout\ : std_logic;
SIGNAL \i6|R8|F16|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[15]~52_combout\ : std_logic;
SIGNAL \i6|R7|F16|F1|B~q\ : std_logic;
SIGNAL \i6|R3|F16|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[15]~53_combout\ : std_logic;
SIGNAL \i7|D2_output_s[15]~feeder_combout\ : std_logic;
SIGNAL \i13|Y[15]~52_combout\ : std_logic;
SIGNAL \i13|Y[15]~53_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~27_combout\ : std_logic;
SIGNAL \i14|Z~31_combout\ : std_logic;
SIGNAL \i14|Z~30_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~18_combout\ : std_logic;
SIGNAL \i14|Z~29_combout\ : std_logic;
SIGNAL \i14|NotAnd_A_B~22_combout\ : std_logic;
SIGNAL \i14|Z~27_combout\ : std_logic;
SIGNAL \i14|Z~28_combout\ : std_logic;
SIGNAL \i14|Z~32_combout\ : std_logic;
SIGNAL \i14|func_op[0]~78_combout\ : std_logic;
SIGNAL \i14|Add0~29\ : std_logic;
SIGNAL \i14|Add0~30_combout\ : std_logic;
SIGNAL \i14|Add0~16_combout\ : std_logic;
SIGNAL \i14|Add0~18_combout\ : std_logic;
SIGNAL \i14|Add0~2_combout\ : std_logic;
SIGNAL \i14|Add0~4_combout\ : std_logic;
SIGNAL \i14|Add0~6_combout\ : std_logic;
SIGNAL \i14|Z~12_combout\ : std_logic;
SIGNAL \i14|Add0~0_combout\ : std_logic;
SIGNAL \i14|Z~13_combout\ : std_logic;
SIGNAL \i14|Z~14_combout\ : std_logic;
SIGNAL \i14|Z~15_combout\ : std_logic;
SIGNAL \i14|Z~16_combout\ : std_logic;
SIGNAL \i14|func_op[0]~79_combout\ : std_logic;
SIGNAL \i14|Z~10_combout\ : std_logic;
SIGNAL \i14|Z~8_combout\ : std_logic;
SIGNAL \i14|Z~7_combout\ : std_logic;
SIGNAL \i14|Z~9_combout\ : std_logic;
SIGNAL \i14|Z~11_combout\ : std_logic;
SIGNAL \i14|func_op[0]~80_combout\ : std_logic;
SIGNAL \i14|func_op[0]~81_combout\ : std_logic;
SIGNAL \i15|zs~feeder_combout\ : std_logic;
SIGNAL \i15|zs~q\ : std_logic;
SIGNAL \i18|zs~feeder_combout\ : std_logic;
SIGNAL \i18|zs~q\ : std_logic;
SIGNAL \i20|Zs~feeder_combout\ : std_logic;
SIGNAL \i20|Zs~q\ : std_logic;
SIGNAL \i18|cs~feeder_combout\ : std_logic;
SIGNAL \i18|cs~q\ : std_logic;
SIGNAL \i19|Cs~feeder_combout\ : std_logic;
SIGNAL \i19|Cs~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a23\ : std_logic;
SIGNAL \i15|sel_lines_s[14]~feeder_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a24\ : std_logic;
SIGNAL \i18|sel_lines_s[15]~feeder_combout\ : std_logic;
SIGNAL \i22|Y~0_combout\ : std_logic;
SIGNAL \i6|generate_enf:6:and1|Y~combout\ : std_logic;
SIGNAL \i6|R7|F3|F1|B~q\ : std_logic;
SIGNAL \i6|R3|F3|F1|B~q\ : std_logic;
SIGNAL \i6|R8|F3|F1|B~q\ : std_logic;
SIGNAL \i6|R6|F3|F1|B~q\ : std_logic;
SIGNAL \i6|R2|F3|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[2]~54_combout\ : std_logic;
SIGNAL \i6|R5|F3|F1|B~q\ : std_logic;
SIGNAL \i6|R4|F3|F1|B~q\ : std_logic;
SIGNAL \i6|mux2|Y[2]~55_combout\ : std_logic;
SIGNAL \i6|mux2|Y[2]~56_combout\ : std_logic;
SIGNAL \i6|mux2|Y[2]~57_combout\ : std_logic;
SIGNAL \i13|Y[2]~13_combout\ : std_logic;
SIGNAL \i13|Y[2]~14_combout\ : std_logic;
SIGNAL \i13|Y[2]~15_combout\ : std_logic;
SIGNAL \i14|Add3~4_combout\ : std_logic;
SIGNAL \i14|func_op[4]~17_combout\ : std_logic;
SIGNAL \i14|func_op[4]~18_combout\ : std_logic;
SIGNAL \i14|func_op[4]~19_combout\ : std_logic;
SIGNAL \i14|func_op[4]~20_combout\ : std_logic;
SIGNAL \i16|Mux6~0_combout\ : std_logic;
SIGNAL \i16|mem_out[6]~25_combout\ : std_logic;
SIGNAL \i16|mem_out[6]~26_combout\ : std_logic;
SIGNAL \i15|ALU_output_s[6]~feeder_combout\ : std_logic;
SIGNAL \i17|Y[6]~6_combout\ : std_logic;
SIGNAL \i6|R8|F7|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R8|F7|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[6]~29_combout\ : std_logic;
SIGNAL \i6|mux1|Y[6]~30_combout\ : std_logic;
SIGNAL \i6|mux1|Y[6]~31_combout\ : std_logic;
SIGNAL \i6|mux1|Y[6]~32_combout\ : std_logic;
SIGNAL \i32|Add0~17_combout\ : std_logic;
SIGNAL \i32|Add0~16_combout\ : std_logic;
SIGNAL \i32|Add0~5_combout\ : std_logic;
SIGNAL \i32|Add0~7_combout\ : std_logic;
SIGNAL \i32|Add0~9_combout\ : std_logic;
SIGNAL \i32|Add0~11_combout\ : std_logic;
SIGNAL \i32|Add0~13_combout\ : std_logic;
SIGNAL \i32|Add0~14_combout\ : std_logic;
SIGNAL \i6|R1|F1|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F2|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F3|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F4|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F5|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F6|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F7|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F8|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F9|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F10|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F11|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F12|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F13|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F14|F1|B~2\ : std_logic;
SIGNAL \i6|R1|F15|F1|B~3\ : std_logic;
SIGNAL \i6|R1|F16|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F16|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F15|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F16|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a20\ : std_logic;
SIGNAL \i32|Add0~34_combout\ : std_logic;
SIGNAL \i32|Add0~35_combout\ : std_logic;
SIGNAL \i6|R1|F15|F1|B~2_combout\ : std_logic;
SIGNAL \i6|R1|F15|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F15|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ : std_logic;
SIGNAL \i12|Y[1]~23_combout\ : std_logic;
SIGNAL \i6|mux1|Y[1]~17_combout\ : std_logic;
SIGNAL \i6|mux1|Y[1]~18_combout\ : std_logic;
SIGNAL \i6|mux1|Y[1]~19_combout\ : std_logic;
SIGNAL \i6|mux1|Y[1]~20_combout\ : std_logic;
SIGNAL \i12|Y[1]~24_combout\ : std_logic;
SIGNAL \i12|Y[1]~25_combout\ : std_logic;
SIGNAL \i12|Y[1]~67_combout\ : std_logic;
SIGNAL \i14|Add3~2_combout\ : std_logic;
SIGNAL \i14|func_op[3]~21_combout\ : std_logic;
SIGNAL \i14|func_op[3]~22_combout\ : std_logic;
SIGNAL \i14|func_op[3]~23_combout\ : std_logic;
SIGNAL \i14|func_op[3]~24_combout\ : std_logic;
SIGNAL \i16|Mux12~0_combout\ : std_logic;
SIGNAL \i16|mem_out[12]~49_combout\ : std_logic;
SIGNAL \i16|mem_out[12]~50_combout\ : std_logic;
SIGNAL \i17|Y[12]~12_combout\ : std_logic;
SIGNAL \i6|R8|F13|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F13|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[12]~53_combout\ : std_logic;
SIGNAL \i6|mux1|Y[12]~54_combout\ : std_logic;
SIGNAL \i6|mux1|Y[12]~55_combout\ : std_logic;
SIGNAL \i6|mux1|Y[12]~56_combout\ : std_logic;
SIGNAL \i7|D1_output_s[12]~feeder_combout\ : std_logic;
SIGNAL \i32|Add0~30_combout\ : std_logic;
SIGNAL \i32|Add0~31_combout\ : std_logic;
SIGNAL \i6|R1|F13|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F13|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F13|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a17\ : std_logic;
SIGNAL \i32|Add0~28_combout\ : std_logic;
SIGNAL \i32|Add0~29_combout\ : std_logic;
SIGNAL \i6|R1|F12|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F12|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F12|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ : std_logic;
SIGNAL \i6|mux2|Y[0]~62_combout\ : std_logic;
SIGNAL \i6|mux2|Y[0]~63_combout\ : std_logic;
SIGNAL \i6|mux2|Y[0]~64_combout\ : std_logic;
SIGNAL \i6|mux2|Y[0]~65_combout\ : std_logic;
SIGNAL \i13|Y[0]~19_combout\ : std_logic;
SIGNAL \i13|Y[0]~20_combout\ : std_logic;
SIGNAL \i13|Y[0]~21_combout\ : std_logic;
SIGNAL \i14|Add1~0_combout\ : std_logic;
SIGNAL \i14|Add2~0_combout\ : std_logic;
SIGNAL \i14|func_op[2]~25_combout\ : std_logic;
SIGNAL \i14|func_op[2]~26_combout\ : std_logic;
SIGNAL \i14|func_op[2]~27_combout\ : std_logic;
SIGNAL \i14|func_op[2]~28_combout\ : std_logic;
SIGNAL \i16|Mux10~0_combout\ : std_logic;
SIGNAL \i16|mem_out[10]~41_combout\ : std_logic;
SIGNAL \i16|mem_out[10]~42_combout\ : std_logic;
SIGNAL \i17|Y[10]~10_combout\ : std_logic;
SIGNAL \i6|R8|F11|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R8|F11|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[10]~45_combout\ : std_logic;
SIGNAL \i6|mux1|Y[10]~46_combout\ : std_logic;
SIGNAL \i6|mux1|Y[10]~47_combout\ : std_logic;
SIGNAL \i6|mux1|Y[10]~48_combout\ : std_logic;
SIGNAL \i7|D1_output_s[10]~feeder_combout\ : std_logic;
SIGNAL \i32|Add0~26_combout\ : std_logic;
SIGNAL \i32|Add0~27_combout\ : std_logic;
SIGNAL \i6|R1|F11|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F11|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F11|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\ : std_logic;
SIGNAL \i8|process_0~3_combout\ : std_logic;
SIGNAL \i8|process_0~4_combout\ : std_logic;
SIGNAL \i8|output[15]~0_combout\ : std_logic;
SIGNAL \i12|Y[12]~6_combout\ : std_logic;
SIGNAL \i12|Y[12]~7_combout\ : std_logic;
SIGNAL \i12|Y[12]~8_combout\ : std_logic;
SIGNAL \i12|Y[12]~9_combout\ : std_logic;
SIGNAL \i12|Y[12]~10_combout\ : std_logic;
SIGNAL \i12|Y[9]~46_combout\ : std_logic;
SIGNAL \i12|Y[9]~47_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a8\ : std_logic;
SIGNAL \i12|Y[9]~48_combout\ : std_logic;
SIGNAL \i14|func_op[11]~47_combout\ : std_logic;
SIGNAL \i14|func_op[11]~48_combout\ : std_logic;
SIGNAL \i14|func_op[11]~50_combout\ : std_logic;
SIGNAL \i14|func_op[11]~51_combout\ : std_logic;
SIGNAL \i15|ALU_output_s[9]~feeder_combout\ : std_logic;
SIGNAL \i16|Mux9~0_combout\ : std_logic;
SIGNAL \i16|mem_out[9]~37_combout\ : std_logic;
SIGNAL \i16|mem_out[9]~38_combout\ : std_logic;
SIGNAL \i17|Y[9]~9_combout\ : std_logic;
SIGNAL \i6|R8|F10|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R3|F10|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[9]~41_combout\ : std_logic;
SIGNAL \i6|mux1|Y[9]~42_combout\ : std_logic;
SIGNAL \i6|mux1|Y[9]~43_combout\ : std_logic;
SIGNAL \i6|mux1|Y[9]~44_combout\ : std_logic;
SIGNAL \i32|Add0~24_combout\ : std_logic;
SIGNAL \i6|R1|F10|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F10|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F10|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a7\ : std_logic;
SIGNAL \i12|Y[8]~42_combout\ : std_logic;
SIGNAL \i12|Y[8]~43_combout\ : std_logic;
SIGNAL \i12|Y[8]~44_combout\ : std_logic;
SIGNAL \i12|Y[8]~45_combout\ : std_logic;
SIGNAL \i14|Add1~16_combout\ : std_logic;
SIGNAL \i14|Add2~16_combout\ : std_logic;
SIGNAL \i14|func_op[10]~41_combout\ : std_logic;
SIGNAL \i14|func_op[10]~42_combout\ : std_logic;
SIGNAL \i14|func_op[10]~43_combout\ : std_logic;
SIGNAL \i14|func_op[10]~44_combout\ : std_logic;
SIGNAL \i16|Mux8~0_combout\ : std_logic;
SIGNAL \i16|mem_out[8]~33_combout\ : std_logic;
SIGNAL \i16|mem_out[8]~34_combout\ : std_logic;
SIGNAL \i17|Y[8]~8_combout\ : std_logic;
SIGNAL \i6|R8|F9|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R7|F9|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R7|F9|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[8]~37_combout\ : std_logic;
SIGNAL \i6|mux1|Y[8]~38_combout\ : std_logic;
SIGNAL \i6|mux1|Y[8]~39_combout\ : std_logic;
SIGNAL \i6|mux1|Y[8]~40_combout\ : std_logic;
SIGNAL \i32|Add0~21_combout\ : std_logic;
SIGNAL \i6|R1|F9|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F9|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F9|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a6\ : std_logic;
SIGNAL \i32|Add0~19_combout\ : std_logic;
SIGNAL \i6|R1|F8|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F8|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F8|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\ : std_logic;
SIGNAL \i14|func_op[4]~2_combout\ : std_logic;
SIGNAL \i14|func_op[4]~5_combout\ : std_logic;
SIGNAL \i14|func_op[5]~13_combout\ : std_logic;
SIGNAL \i14|func_op[5]~14_combout\ : std_logic;
SIGNAL \i14|func_op[5]~15_combout\ : std_logic;
SIGNAL \i14|func_op[5]~16_combout\ : std_logic;
SIGNAL \i16|Mux15~0_combout\ : std_logic;
SIGNAL \i16|mem_out[15]~61_combout\ : std_logic;
SIGNAL \i16|mem_out[15]~62_combout\ : std_logic;
SIGNAL \i17|Y[15]~15_combout\ : std_logic;
SIGNAL \i6|R8|F16|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R5|F16|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[15]~65_combout\ : std_logic;
SIGNAL \i6|mux1|Y[15]~66_combout\ : std_logic;
SIGNAL \i6|mux1|Y[15]~67_combout\ : std_logic;
SIGNAL \i6|mux1|Y[15]~68_combout\ : std_logic;
SIGNAL \i7|D1_output_s[15]~feeder_combout\ : std_logic;
SIGNAL \i23|LessThan1~1_cout\ : std_logic;
SIGNAL \i23|LessThan1~3_cout\ : std_logic;
SIGNAL \i23|LessThan1~5_cout\ : std_logic;
SIGNAL \i23|LessThan1~7_cout\ : std_logic;
SIGNAL \i23|LessThan1~9_cout\ : std_logic;
SIGNAL \i23|LessThan1~11_cout\ : std_logic;
SIGNAL \i23|LessThan1~13_cout\ : std_logic;
SIGNAL \i23|LessThan1~15_cout\ : std_logic;
SIGNAL \i23|LessThan1~17_cout\ : std_logic;
SIGNAL \i23|LessThan1~19_cout\ : std_logic;
SIGNAL \i23|LessThan1~21_cout\ : std_logic;
SIGNAL \i23|LessThan1~23_cout\ : std_logic;
SIGNAL \i23|LessThan1~25_cout\ : std_logic;
SIGNAL \i23|LessThan1~27_cout\ : std_logic;
SIGNAL \i23|LessThan1~29_cout\ : std_logic;
SIGNAL \i23|LessThan1~30_combout\ : std_logic;
SIGNAL \i23|LessThan0~1_cout\ : std_logic;
SIGNAL \i23|LessThan0~3_cout\ : std_logic;
SIGNAL \i23|LessThan0~5_cout\ : std_logic;
SIGNAL \i23|LessThan0~7_cout\ : std_logic;
SIGNAL \i23|LessThan0~9_cout\ : std_logic;
SIGNAL \i23|LessThan0~11_cout\ : std_logic;
SIGNAL \i23|LessThan0~13_cout\ : std_logic;
SIGNAL \i23|LessThan0~15_cout\ : std_logic;
SIGNAL \i23|LessThan0~17_cout\ : std_logic;
SIGNAL \i23|LessThan0~19_cout\ : std_logic;
SIGNAL \i23|LessThan0~21_cout\ : std_logic;
SIGNAL \i23|LessThan0~23_cout\ : std_logic;
SIGNAL \i23|LessThan0~25_cout\ : std_logic;
SIGNAL \i23|LessThan0~27_cout\ : std_logic;
SIGNAL \i23|LessThan0~29_cout\ : std_logic;
SIGNAL \i23|LessThan0~30_combout\ : std_logic;
SIGNAL \i23|outp[0]~0_combout\ : std_logic;
SIGNAL \i23|Equal0~6_combout\ : std_logic;
SIGNAL \i23|Equal0~8_combout\ : std_logic;
SIGNAL \i23|Equal0~7_combout\ : std_logic;
SIGNAL \i23|Equal0~9_combout\ : std_logic;
SIGNAL \i23|Equal0~5_combout\ : std_logic;
SIGNAL \i23|Equal0~2_combout\ : std_logic;
SIGNAL \i23|Equal0~3_combout\ : std_logic;
SIGNAL \i23|Equal0~0_combout\ : std_logic;
SIGNAL \i23|Equal0~1_combout\ : std_logic;
SIGNAL \i23|Equal0~4_combout\ : std_logic;
SIGNAL \i23|Equal0~10_combout\ : std_logic;
SIGNAL \i23|comb~0_combout\ : std_logic;
SIGNAL \i23|Mux2~0_combout\ : std_logic;
SIGNAL \i23|Mux2~1_combout\ : std_logic;
SIGNAL \i32|Add0~18_combout\ : std_logic;
SIGNAL \i6|R1|F7|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F7|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F7|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a4\ : std_logic;
SIGNAL \i32|Add0~15_combout\ : std_logic;
SIGNAL \i6|R1|F6|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F6|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F6|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a3\ : std_logic;
SIGNAL \i32|Add0~4_combout\ : std_logic;
SIGNAL \i6|R1|F5|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F5|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F5|F1|B~q\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0~portbdataout\ : std_logic;
SIGNAL \i32|Add0~10_combout\ : std_logic;
SIGNAL \i6|R1|F2|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F2|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F2|F1|B~q\ : std_logic;
SIGNAL \i1|Mux13~0_combout\ : std_logic;
SIGNAL \i1|mem_out[13]~53_combout\ : std_logic;
SIGNAL \i1|mem_out[13]~54_combout\ : std_logic;
SIGNAL \i7|opcode_s[1]~feeder_combout\ : std_logic;
SIGNAL \i23|Mux0~0_combout\ : std_logic;
SIGNAL \i32|Add0~6_combout\ : std_logic;
SIGNAL \i6|R1|F4|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F4|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F4|F1|B~q\ : std_logic;
SIGNAL \i1|Mux12~0_combout\ : std_logic;
SIGNAL \i1|mem_out[12]~49_combout\ : std_logic;
SIGNAL \i1|mem_out[12]~50_combout\ : std_logic;
SIGNAL \i2|sel[15]~6_combout\ : std_logic;
SIGNAL \i2|sel[10]~7_combout\ : std_logic;
SIGNAL \i2|comb~9_combout\ : std_logic;
SIGNAL \i2|comb~8_combout\ : std_logic;
SIGNAL \i32|Add0~12_combout\ : std_logic;
SIGNAL \i6|R1|F1|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F1|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F1|F1|B~q\ : std_logic;
SIGNAL \i1|Mux14~0_combout\ : std_logic;
SIGNAL \i1|mem_out[14]~57_combout\ : std_logic;
SIGNAL \i1|mem_out[14]~58_combout\ : std_logic;
SIGNAL \i5|opcode_s[2]~feeder_combout\ : std_logic;
SIGNAL \i95|Equal0~0_combout\ : std_logic;
SIGNAL \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ : std_logic;
SIGNAL \i13|Y[15]~54_combout\ : std_logic;
SIGNAL \i14|Add3~29\ : std_logic;
SIGNAL \i14|Add3~30_combout\ : std_logic;
SIGNAL \i14|func_op[17]~72_combout\ : std_logic;
SIGNAL \i14|func_op[17]~73_combout\ : std_logic;
SIGNAL \i14|func_op[17]~74_combout\ : std_logic;
SIGNAL \i14|func_op[17]~75_combout\ : std_logic;
SIGNAL \i15|ALU_output_s[13]~feeder_combout\ : std_logic;
SIGNAL \i16|LessThan0~2_combout\ : std_logic;
SIGNAL \i16|LessThan0~0_combout\ : std_logic;
SIGNAL \i16|LessThan0~1_combout\ : std_logic;
SIGNAL \i16|LessThan0~3_combout\ : std_logic;
SIGNAL \i16|Mux13~0_combout\ : std_logic;
SIGNAL \i16|mem_out[13]~53_combout\ : std_logic;
SIGNAL \i16|mem_out[13]~54_combout\ : std_logic;
SIGNAL \i17|Y[13]~13_combout\ : std_logic;
SIGNAL \i6|R8|F14|F1|B~0_combout\ : std_logic;
SIGNAL \i6|R8|F14|F1|B~q\ : std_logic;
SIGNAL \i6|mux1|Y[13]~57_combout\ : std_logic;
SIGNAL \i6|mux1|Y[13]~58_combout\ : std_logic;
SIGNAL \i6|mux1|Y[13]~59_combout\ : std_logic;
SIGNAL \i6|mux1|Y[13]~60_combout\ : std_logic;
SIGNAL \i32|Add0~32_combout\ : std_logic;
SIGNAL \i32|Add0~33_combout\ : std_logic;
SIGNAL \i6|R1|F14|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F14|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F14|F1|B~q\ : std_logic;
SIGNAL \i1|LessThan0~2_combout\ : std_logic;
SIGNAL \i1|LessThan0~0_combout\ : std_logic;
SIGNAL \i1|LessThan0~1_combout\ : std_logic;
SIGNAL \i1|LessThan0~3_combout\ : std_logic;
SIGNAL \i1|LessThan0~3clkctrl_outclk\ : std_logic;
SIGNAL \i1|Mux9~0_combout\ : std_logic;
SIGNAL \i1|mem_out[9]~37_combout\ : std_logic;
SIGNAL \i1|mem_out[9]~38_combout\ : std_logic;
SIGNAL \i5|instr_11_9_s[0]~feeder_combout\ : std_logic;
SIGNAL \i6|mux1|Y[10]~2_combout\ : std_logic;
SIGNAL \i6|mux1|Y[2]~13_combout\ : std_logic;
SIGNAL \i6|mux1|Y[2]~14_combout\ : std_logic;
SIGNAL \i6|mux1|Y[2]~15_combout\ : std_logic;
SIGNAL \i6|mux1|Y[2]~16_combout\ : std_logic;
SIGNAL \i32|Add0~8_combout\ : std_logic;
SIGNAL \i6|R1|F3|F1|B~1_combout\ : std_logic;
SIGNAL \i6|R1|F3|F1|B~feeder_combout\ : std_logic;
SIGNAL \i6|R1|F3|F1|B~q\ : std_logic;
SIGNAL \i1|Mux0~0_combout\ : std_logic;
SIGNAL \i1|mem_out[0]~1_combout\ : std_logic;
SIGNAL \i1|mem_out[0]~2_combout\ : std_logic;
SIGNAL \i18|instr_11_9_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i7|D1_output_s\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i18|mux_output_s\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i7|opcode_s\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i5|opcode_s\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i3|pcs_rtl_0|auto_generated|dffe3a\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \i18|opcode_s\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i15|opcode_s\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \i18|instr_2_0_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i7|D2_output_s\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \i18|instr_8_6_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i5|instr_8_0_s\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \i7|instr_8_0_s\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \i3|inss\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i18|instr_5_3_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i7|instr_11_9_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i5|instr_11_9_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i18|sel_lines_s\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i15|ALU_output_s\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i15|sel_lines_s\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i15|instr_11_9_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i15|instr_8_6_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i15|instr_2_0_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i15|instr_5_3_s\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \i2|sel\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i23|outp\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \i6|mux1|Y\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i6|mux2|Y\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \i14|func_op\ : std_logic_vector(17 DOWNTO 0);
SIGNAL \ALT_INV_Clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \ALT_INV_Clk~input_o\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_Reset <= Reset;
ww_Clk <= Clk;
aluout <= ww_aluout;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTADATAIN_bus\ <= (gnd & gnd & gnd & gnd & \i2|sel\(13) & \i2|sel\(12) & \i2|sel\(1) & \i2|sel\(0) & \i2|sel\(3) & \i2|sel\(2) & \i2|sel\(4) & \i2|sel\(15) & \i2|sel\(14) & 
\i2|sel\(11) & \i6|R1|F16|F1|B~q\ & \i6|R1|F15|F1|B~q\ & \i6|R1|F14|F1|B~q\ & \i6|R1|F13|F1|B~q\ & \i6|R1|F12|F1|B~q\ & \i6|R1|F11|F1|B~q\ & \i1|mem_out[5]~22_combout\ & \i1|mem_out[4]~18_combout\ & \i1|mem_out[3]~14_combout\ & \i1|mem_out[2]~10_combout\
& \i1|mem_out[1]~6_combout\ & \i1|mem_out[0]~2_combout\ & \i6|R1|F1|F1|B~q\ & \i6|R1|F10|F1|B~q\ & \i6|R1|F9|F1|B~q\ & \i6|R1|F8|F1|B~q\ & \i6|R1|F7|F1|B~q\ & \i6|R1|F6|F1|B~q\ & \i6|R1|F5|F1|B~q\ & \i6|R1|F4|F1|B~q\ & \i6|R1|F3|F1|B~q\ & 
\i6|R1|F2|F1|B~q\);

\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTAADDR_bus\ <= (\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1) & \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0));

\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBADDR_bus\ <= (\i3|pcs_rtl_0|auto_generated|dffe3a[1]~_wirecell_combout\ & \i3|pcs_rtl_0|auto_generated|dffe3a\(0));

\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0~portbdataout\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(0);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(1);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a2\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(2);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a3\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(3);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a4\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(4);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a5\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(5);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a6\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(6);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a7\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(7);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a8\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(8);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a9\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(9);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(10);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(11);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(12);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(13);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(14);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(15);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a16\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(16);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a17\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(17);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a18\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(18);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a19\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(19);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a20\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(20);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a21\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(21);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a22\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(22);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a23\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(23);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a24\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(24);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(25);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(26);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(27);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(28);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(29);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a30\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(30);
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a31\ <= \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\(31);

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\~QUARTUS_CREATED_ADC2~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\i6|mux1|Y[15]~8clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \i6|mux1|Y[15]~8_combout\);

\i16|LessThan0~3clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \i16|LessThan0~3_combout\);

\i14|func_op[17]~12clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \i14|func_op[17]~12_combout\);

\Clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \Clk~input_o\);

\i1|LessThan0~3clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \i1|LessThan0~3_combout\);

\i6|mux2|Y[15]~8clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \i6|mux2|Y[15]~8_combout\);
\ALT_INV_Clk~inputclkctrl_outclk\ <= NOT \Clk~inputclkctrl_outclk\;
\ALT_INV_Clk~input_o\ <= NOT \Clk~input_o\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: LCCOMB_X26_Y23_N24
\~QUARTUS_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QUARTUS_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QUARTUS_CREATED_GND~I_combout\);

-- Location: IOOBUF_X60_Y23_N2
\aluout[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[0]~2_combout\,
	devoe => ww_devoe,
	o => \aluout[0]~output_o\);

-- Location: IOOBUF_X60_Y22_N9
\aluout[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[1]~6_combout\,
	devoe => ww_devoe,
	o => \aluout[1]~output_o\);

-- Location: IOOBUF_X60_Y23_N9
\aluout[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[2]~10_combout\,
	devoe => ww_devoe,
	o => \aluout[2]~output_o\);

-- Location: IOOBUF_X60_Y8_N16
\aluout[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[3]~14_combout\,
	devoe => ww_devoe,
	o => \aluout[3]~output_o\);

-- Location: IOOBUF_X60_Y15_N16
\aluout[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[4]~18_combout\,
	devoe => ww_devoe,
	o => \aluout[4]~output_o\);

-- Location: IOOBUF_X60_Y13_N23
\aluout[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[5]~22_combout\,
	devoe => ww_devoe,
	o => \aluout[5]~output_o\);

-- Location: IOOBUF_X60_Y13_N16
\aluout[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[6]~26_combout\,
	devoe => ww_devoe,
	o => \aluout[6]~output_o\);

-- Location: IOOBUF_X60_Y14_N16
\aluout[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[7]~30_combout\,
	devoe => ww_devoe,
	o => \aluout[7]~output_o\);

-- Location: IOOBUF_X40_Y0_N23
\aluout[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[8]~34_combout\,
	devoe => ww_devoe,
	o => \aluout[8]~output_o\);

-- Location: IOOBUF_X60_Y23_N16
\aluout[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[9]~38_combout\,
	devoe => ww_devoe,
	o => \aluout[9]~output_o\);

-- Location: IOOBUF_X60_Y10_N9
\aluout[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[10]~42_combout\,
	devoe => ww_devoe,
	o => \aluout[10]~output_o\);

-- Location: IOOBUF_X60_Y10_N16
\aluout[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[11]~46_combout\,
	devoe => ww_devoe,
	o => \aluout[11]~output_o\);

-- Location: IOOBUF_X60_Y14_N23
\aluout[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[12]~50_combout\,
	devoe => ww_devoe,
	o => \aluout[12]~output_o\);

-- Location: IOOBUF_X60_Y15_N23
\aluout[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[13]~54_combout\,
	devoe => ww_devoe,
	o => \aluout[13]~output_o\);

-- Location: IOOBUF_X60_Y23_N23
\aluout[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[14]~58_combout\,
	devoe => ww_devoe,
	o => \aluout[14]~output_o\);

-- Location: IOOBUF_X60_Y22_N24
\aluout[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \i1|mem_out[15]~62_combout\,
	devoe => ww_devoe,
	o => \aluout[15]~output_o\);

-- Location: IOIBUF_X0_Y11_N15
\Clk~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Clk,
	o => \Clk~input_o\);

-- Location: CLKCTRL_G3
\Clk~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \Clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \Clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X60_Y22_N15
\Reset~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Reset,
	o => \Reset~input_o\);

-- Location: LCCOMB_X56_Y19_N8
\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~0_combout\ = \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0) $ (VCC)
-- \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~1\ = CARRY(\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0),
	datad => VCC,
	combout => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~0_combout\,
	cout => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~1\);

-- Location: LCCOMB_X56_Y19_N10
\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~2_combout\ = (\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1) & (!\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~1\)) # (!\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1) & 
-- ((\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~1\) # (GND)))
-- \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~3\ = CARRY((!\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~1\) # (!\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1),
	datad => VCC,
	cin => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~1\,
	combout => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~2_combout\,
	cout => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~3\);

-- Location: LCCOMB_X56_Y19_N12
\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4_combout\ = !\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~3\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~3\,
	combout => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4_combout\);

-- Location: LCCOMB_X56_Y19_N30
\i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[1]~1_combout\ = (!\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4_combout\ & (\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~2_combout\ & 
-- ((\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0)) # (!\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0),
	datac => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1),
	datad => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[1]~2_combout\,
	combout => \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[1]~1_combout\);

-- Location: FF_X56_Y19_N31
\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[1]~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1));

-- Location: LCCOMB_X56_Y19_N16
\i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[0]~0_combout\ = (\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~0_combout\ & (!\i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4_combout\ & 
-- ((\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0)) # (!\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1),
	datab => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[0]~0_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0),
	datad => \i3|pcs_rtl_0|auto_generated|cntr1|add_sub6_result_int[2]~4_combout\,
	combout => \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[0]~0_combout\);

-- Location: FF_X56_Y19_N17
\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i3|pcs_rtl_0|auto_generated|cntr1|trigger_mux_w[0]~0_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0));

-- Location: LCCOMB_X56_Y18_N4
\i3|pcs_rtl_0|auto_generated|dffe3a[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|dffe3a[0]~feeder_combout\ = \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(0),
	combout => \i3|pcs_rtl_0|auto_generated|dffe3a[0]~feeder_combout\);

-- Location: FF_X56_Y18_N5
\i3|pcs_rtl_0|auto_generated|dffe3a[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i3|pcs_rtl_0|auto_generated|dffe3a[0]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|pcs_rtl_0|auto_generated|dffe3a\(0));

-- Location: LCCOMB_X56_Y18_N18
\i3|pcs_rtl_0|auto_generated|dffe3a[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|dffe3a[1]~0_combout\ = !\i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i3|pcs_rtl_0|auto_generated|cntr1|counter_reg_bit\(1),
	combout => \i3|pcs_rtl_0|auto_generated|dffe3a[1]~0_combout\);

-- Location: FF_X56_Y18_N19
\i3|pcs_rtl_0|auto_generated|dffe3a[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i3|pcs_rtl_0|auto_generated|dffe3a[1]~0_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|pcs_rtl_0|auto_generated|dffe3a\(1));

-- Location: LCCOMB_X56_Y18_N16
\i3|pcs_rtl_0|auto_generated|dffe3a[1]~_wirecell\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i3|pcs_rtl_0|auto_generated|dffe3a[1]~_wirecell_combout\ = !\i3|pcs_rtl_0|auto_generated|dffe3a\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|pcs_rtl_0|auto_generated|dffe3a\(1),
	combout => \i3|pcs_rtl_0|auto_generated|dffe3a[1]~_wirecell_combout\);

-- Location: LCCOMB_X52_Y18_N14
\i1|Mux8~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux8~1_combout\ = (!\i6|R1|F4|F1|B~q\ & (\i6|R1|F1|F1|B~q\ & !\i6|R1|F2|F1|B~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F4|F1|B~q\,
	datab => \i6|R1|F1|F1|B~q\,
	datad => \i6|R1|F2|F1|B~q\,
	combout => \i1|Mux8~1_combout\);

-- Location: LCCOMB_X52_Y18_N4
\i1|mem_out[15]~61\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[15]~61_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux8~1_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[15]~61_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|mem_out[15]~61_combout\,
	datac => \i1|Mux8~1_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[15]~61_combout\);

-- Location: LCCOMB_X52_Y18_N22
\i1|mem_out[15]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[15]~62_combout\ = (\i1|LessThan0~3_combout\ & ((\i1|Mux8~1_combout\))) # (!\i1|LessThan0~3_combout\ & (\i1|mem_out[15]~61_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|mem_out[15]~61_combout\,
	datac => \i1|LessThan0~3_combout\,
	datad => \i1|Mux8~1_combout\,
	combout => \i1|mem_out[15]~62_combout\);

-- Location: FF_X52_Y18_N23
\i3|inss[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[15]~62_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(15));

-- Location: FF_X48_Y18_N25
\i5|opcode_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|inss\(15),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|opcode_s\(3));

-- Location: FF_X46_Y18_N3
\i7|opcode_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i5|opcode_s\(3),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|opcode_s\(3));

-- Location: FF_X51_Y17_N27
\i3|inss[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[12]~50_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(12));

-- Location: FF_X48_Y18_N21
\i5|opcode_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|inss\(12),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|opcode_s\(0));

-- Location: FF_X48_Y18_N27
\i7|opcode_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i5|opcode_s\(0),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|opcode_s\(0));

-- Location: LCCOMB_X49_Y17_N30
\i1|Mux10~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux10~0_combout\ = (\i6|R1|F4|F1|B~q\ & (((!\i6|R1|F1|F1|B~q\)))) # (!\i6|R1|F4|F1|B~q\ & ((\i6|R1|F1|F1|B~q\ & (!\i6|R1|F3|F1|B~q\)) # (!\i6|R1|F1|F1|B~q\ & ((\i6|R1|F2|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F3|F1|B~q\,
	datab => \i6|R1|F4|F1|B~q\,
	datac => \i6|R1|F2|F1|B~q\,
	datad => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux10~0_combout\);

-- Location: LCCOMB_X49_Y17_N4
\i1|mem_out[10]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[10]~41_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux10~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[10]~41_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|mem_out[10]~41_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|Mux10~0_combout\,
	combout => \i1|mem_out[10]~41_combout\);

-- Location: LCCOMB_X49_Y17_N22
\i1|mem_out[10]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[10]~42_combout\ = (\i1|LessThan0~3_combout\ & ((\i1|Mux10~0_combout\))) # (!\i1|LessThan0~3_combout\ & (\i1|mem_out[10]~41_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|mem_out[10]~41_combout\,
	datac => \i1|LessThan0~3_combout\,
	datad => \i1|Mux10~0_combout\,
	combout => \i1|mem_out[10]~42_combout\);

-- Location: FF_X49_Y17_N23
\i3|inss[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[10]~42_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(10));

-- Location: FF_X46_Y18_N19
\i5|instr_11_9_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i3|inss\(10),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|instr_11_9_s\(1));

-- Location: LCCOMB_X46_Y18_N26
\i6|mux1|Y[10]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~1_combout\ = (!\i5|instr_11_9_s\(0) & \i5|instr_11_9_s\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i5|instr_11_9_s\(0),
	datad => \i5|instr_11_9_s\(1),
	combout => \i6|mux1|Y[10]~1_combout\);

-- Location: LCCOMB_X46_Y16_N30
\i6|mux1|Y[10]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~3_combout\ = (\i5|instr_11_9_s\(1)) # (!\i5|instr_11_9_s\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i5|instr_11_9_s\(1),
	datad => \i5|instr_11_9_s\(0),
	combout => \i6|mux1|Y[10]~3_combout\);

-- Location: LCCOMB_X48_Y17_N8
\i1|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux6~0_combout\ = (!\i6|R1|F1|F1|B~q\ & ((\i6|R1|F2|F1|B~q\) # (\i6|R1|F4|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F2|F1|B~q\,
	datab => \i6|R1|F4|F1|B~q\,
	datac => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux6~0_combout\);

-- Location: LCCOMB_X48_Y17_N10
\i1|mem_out[6]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[6]~25_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux6~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[6]~25_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[6]~25_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|Mux6~0_combout\,
	combout => \i1|mem_out[6]~25_combout\);

-- Location: LCCOMB_X48_Y17_N14
\i1|mem_out[6]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[6]~26_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux6~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[6]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|Mux6~0_combout\,
	datac => \i1|LessThan0~3_combout\,
	datad => \i1|mem_out[6]~25_combout\,
	combout => \i1|mem_out[6]~26_combout\);

-- Location: FF_X48_Y17_N15
\i3|inss[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[6]~26_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(6));

-- Location: FF_X47_Y18_N15
\i5|instr_8_0_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|inss\(6),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|instr_8_0_s\(6));

-- Location: FF_X47_Y18_N27
\i7|instr_8_0_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i5|instr_8_0_s\(6),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|instr_8_0_s\(6));

-- Location: LCCOMB_X47_Y18_N6
\i32|Add0~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~20_combout\ = (\i23|Mux2~1_combout\) # ((\i23|Mux0~0_combout\ & \i7|instr_8_0_s\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux0~0_combout\,
	datab => \i7|instr_8_0_s\(6),
	datad => \i23|Mux2~1_combout\,
	combout => \i32|Add0~20_combout\);

-- Location: FF_X48_Y18_N5
\i15|opcode_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|opcode_s\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|opcode_s\(1));

-- Location: FF_X48_Y18_N1
\i18|opcode_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|opcode_s\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|opcode_s\(1));

-- Location: LCCOMB_X48_Y18_N30
\i30|process_0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i30|process_0~0_combout\ = (\i7|opcode_s\(1) & (((!\i5|opcode_s\(1)) # (!\i15|opcode_s\(1))) # (!\i18|opcode_s\(1)))) # (!\i7|opcode_s\(1) & ((\i18|opcode_s\(1)) # ((\i15|opcode_s\(1)) # (\i5|opcode_s\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(1),
	datab => \i18|opcode_s\(1),
	datac => \i15|opcode_s\(1),
	datad => \i5|opcode_s\(1),
	combout => \i30|process_0~0_combout\);

-- Location: FF_X48_Y18_N9
\i15|opcode_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|opcode_s\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|opcode_s\(0));

-- Location: FF_X48_Y18_N3
\i18|opcode_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|opcode_s\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|opcode_s\(0));

-- Location: LCCOMB_X48_Y18_N20
\i30|output~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i30|output~0_combout\ = (\i7|opcode_s\(0) & (((!\i18|opcode_s\(0)) # (!\i5|opcode_s\(0))) # (!\i15|opcode_s\(0)))) # (!\i7|opcode_s\(0) & ((\i15|opcode_s\(0)) # ((\i5|opcode_s\(0)) # (\i18|opcode_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(0),
	datab => \i15|opcode_s\(0),
	datac => \i5|opcode_s\(0),
	datad => \i18|opcode_s\(0),
	combout => \i30|output~0_combout\);

-- Location: FF_X48_Y18_N7
\i15|opcode_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|opcode_s\(3),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|opcode_s\(3));

-- Location: LCCOMB_X48_Y18_N14
\i18|opcode_s[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i18|opcode_s[3]~feeder_combout\ = \i15|opcode_s\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i15|opcode_s\(3),
	combout => \i18|opcode_s[3]~feeder_combout\);

-- Location: FF_X48_Y18_N15
\i18|opcode_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i18|opcode_s[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|opcode_s\(3));

-- Location: LCCOMB_X48_Y18_N6
\i30|process_0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i30|process_0~2_combout\ = (\i18|opcode_s\(3) & (((!\i5|opcode_s\(3)) # (!\i15|opcode_s\(3))) # (!\i7|opcode_s\(3)))) # (!\i18|opcode_s\(3) & ((\i7|opcode_s\(3)) # ((\i15|opcode_s\(3)) # (\i5|opcode_s\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|opcode_s\(3),
	datab => \i7|opcode_s\(3),
	datac => \i15|opcode_s\(3),
	datad => \i5|opcode_s\(3),
	combout => \i30|process_0~2_combout\);

-- Location: FF_X48_Y18_N13
\i18|opcode_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|opcode_s\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|opcode_s\(2));

-- Location: LCCOMB_X48_Y18_N16
\i30|process_0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i30|process_0~1_combout\ = (\i5|opcode_s\(2) & (((!\i7|opcode_s\(2)) # (!\i15|opcode_s\(2))) # (!\i18|opcode_s\(2)))) # (!\i5|opcode_s\(2) & ((\i18|opcode_s\(2)) # ((\i15|opcode_s\(2)) # (\i7|opcode_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|opcode_s\(2),
	datab => \i18|opcode_s\(2),
	datac => \i15|opcode_s\(2),
	datad => \i7|opcode_s\(2),
	combout => \i30|process_0~1_combout\);

-- Location: LCCOMB_X48_Y18_N28
\i30|output~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i30|output~1_combout\ = (\i30|process_0~0_combout\ & (\i30|output~0_combout\ & (\i30|process_0~2_combout\ & \i30|process_0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i30|process_0~0_combout\,
	datab => \i30|output~0_combout\,
	datac => \i30|process_0~2_combout\,
	datad => \i30|process_0~1_combout\,
	combout => \i30|output~1_combout\);

-- Location: LCCOMB_X47_Y18_N28
\i32|Add0~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~38_combout\ = (\i2|sel\(10) & (((\i32|Add0~20_combout\)))) # (!\i2|sel\(10) & ((\i30|output~1_combout\ & ((\i32|Add0~20_combout\))) # (!\i30|output~1_combout\ & (\i6|R1|F8|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel\(10),
	datab => \i6|R1|F8|F1|B~q\,
	datac => \i32|Add0~20_combout\,
	datad => \i30|output~1_combout\,
	combout => \i32|Add0~38_combout\);

-- Location: LCCOMB_X48_Y17_N28
\i1|Mux7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux7~0_combout\ = (!\i6|R1|F2|F1|B~q\ & (!\i6|R1|F4|F1|B~q\ & !\i6|R1|F1|F1|B~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F2|F1|B~q\,
	datab => \i6|R1|F4|F1|B~q\,
	datac => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux7~0_combout\);

-- Location: LCCOMB_X48_Y17_N30
\i1|mem_out[7]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[7]~29_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux7~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[7]~29_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[7]~29_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|Mux7~0_combout\,
	combout => \i1|mem_out[7]~29_combout\);

-- Location: LCCOMB_X48_Y17_N20
\i1|mem_out[7]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[7]~30_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux7~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[7]~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|Mux7~0_combout\,
	datac => \i1|mem_out[7]~29_combout\,
	datad => \i1|LessThan0~3_combout\,
	combout => \i1|mem_out[7]~30_combout\);

-- Location: FF_X48_Y17_N21
\i3|inss[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[7]~30_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(7));

-- Location: LCCOMB_X48_Y17_N0
\i5|instr_8_0_s[7]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i5|instr_8_0_s[7]~feeder_combout\ = \i3|inss\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i3|inss\(7),
	combout => \i5|instr_8_0_s[7]~feeder_combout\);

-- Location: FF_X48_Y17_N1
\i5|instr_8_0_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i5|instr_8_0_s[7]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|instr_8_0_s\(7));

-- Location: FF_X47_Y18_N31
\i7|instr_8_0_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i5|instr_8_0_s\(7),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|instr_8_0_s\(7));

-- Location: LCCOMB_X49_Y18_N26
\i32|Add0~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~22_combout\ = (\i23|Mux0~0_combout\ & \i7|instr_8_0_s\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux0~0_combout\,
	datad => \i7|instr_8_0_s\(7),
	combout => \i32|Add0~22_combout\);

-- Location: LCCOMB_X49_Y18_N0
\i33|Y[15]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i33|Y[15]~0_combout\ = (\i2|sel\(10)) # (\i30|output~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i2|sel\(10),
	datad => \i30|output~1_combout\,
	combout => \i33|Y[15]~0_combout\);

-- Location: LCCOMB_X49_Y18_N14
\i32|Add0~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~23_combout\ = (\i33|Y[15]~0_combout\ & ((\i23|Mux2~1_combout\) # ((\i32|Add0~22_combout\)))) # (!\i33|Y[15]~0_combout\ & (((\i6|R1|F9|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux2~1_combout\,
	datab => \i32|Add0~22_combout\,
	datac => \i33|Y[15]~0_combout\,
	datad => \i6|R1|F9|F1|B~q\,
	combout => \i32|Add0~23_combout\);

-- Location: LCCOMB_X52_Y18_N30
\i1|Mux11~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux11~0_combout\ = (!\i6|R1|F4|F1|B~q\ & (\i6|R1|F1|F1|B~q\ & (\i6|R1|F3|F1|B~q\ & !\i6|R1|F2|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F4|F1|B~q\,
	datab => \i6|R1|F1|F1|B~q\,
	datac => \i6|R1|F3|F1|B~q\,
	datad => \i6|R1|F2|F1|B~q\,
	combout => \i1|Mux11~0_combout\);

-- Location: LCCOMB_X52_Y18_N12
\i1|mem_out[11]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[11]~45_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux11~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[11]~45_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[11]~45_combout\,
	datac => \i1|Mux11~0_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[11]~45_combout\);

-- Location: LCCOMB_X52_Y18_N28
\i1|mem_out[11]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[11]~46_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux11~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[11]~45_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|Mux11~0_combout\,
	datac => \i1|LessThan0~3_combout\,
	datad => \i1|mem_out[11]~45_combout\,
	combout => \i1|mem_out[11]~46_combout\);

-- Location: FF_X52_Y18_N29
\i3|inss[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[11]~46_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(11));

-- Location: FF_X46_Y18_N13
\i5|instr_11_9_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i3|inss\(11),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|instr_11_9_s\(2));

-- Location: FF_X51_Y18_N11
\i7|instr_11_9_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i5|instr_11_9_s\(2),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|instr_11_9_s\(2));

-- Location: FF_X45_Y18_N21
\i15|instr_11_9_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|instr_11_9_s\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_11_9_s\(2));

-- Location: LCCOMB_X48_Y18_N22
\i8|process_0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~6_combout\ = (!\i15|opcode_s\(3) & (!\i15|opcode_s\(2) & (\i15|instr_11_9_s\(2) $ (!\i7|instr_11_9_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|instr_11_9_s\(2),
	datab => \i15|opcode_s\(3),
	datac => \i15|opcode_s\(2),
	datad => \i7|instr_11_9_s\(2),
	combout => \i8|process_0~6_combout\);

-- Location: LCCOMB_X47_Y16_N6
\i7|instr_11_9_s[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|instr_11_9_s[1]~feeder_combout\ = \i5|instr_11_9_s\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i5|instr_11_9_s\(1),
	combout => \i7|instr_11_9_s[1]~feeder_combout\);

-- Location: FF_X47_Y16_N7
\i7|instr_11_9_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|instr_11_9_s[1]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|instr_11_9_s\(1));

-- Location: LCCOMB_X47_Y16_N4
\i7|instr_11_9_s[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|instr_11_9_s[0]~feeder_combout\ = \i5|instr_11_9_s\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i5|instr_11_9_s\(0),
	combout => \i7|instr_11_9_s[0]~feeder_combout\);

-- Location: FF_X47_Y16_N5
\i7|instr_11_9_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|instr_11_9_s[0]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|instr_11_9_s\(0));

-- Location: FF_X47_Y16_N3
\i15|instr_11_9_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|instr_11_9_s\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_11_9_s\(0));

-- Location: LCCOMB_X47_Y16_N24
\i15|instr_11_9_s[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|instr_11_9_s[1]~feeder_combout\ = \i7|instr_11_9_s\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i7|instr_11_9_s\(1),
	combout => \i15|instr_11_9_s[1]~feeder_combout\);

-- Location: FF_X47_Y16_N25
\i15|instr_11_9_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i15|instr_11_9_s[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_11_9_s\(1));

-- Location: LCCOMB_X47_Y16_N2
\i8|process_0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~5_combout\ = (\i7|instr_11_9_s\(1) & (\i15|instr_11_9_s\(1) & (\i7|instr_11_9_s\(0) $ (!\i15|instr_11_9_s\(0))))) # (!\i7|instr_11_9_s\(1) & (!\i15|instr_11_9_s\(1) & (\i7|instr_11_9_s\(0) $ (!\i15|instr_11_9_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_11_9_s\(1),
	datab => \i7|instr_11_9_s\(0),
	datac => \i15|instr_11_9_s\(0),
	datad => \i15|instr_11_9_s\(1),
	combout => \i8|process_0~5_combout\);

-- Location: LCCOMB_X44_Y18_N14
\i8|process_0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~7_combout\ = (\i15|opcode_s\(0) & (\i15|opcode_s\(1) & (\i8|process_0~6_combout\ & \i8|process_0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|opcode_s\(0),
	datab => \i15|opcode_s\(1),
	datac => \i8|process_0~6_combout\,
	datad => \i8|process_0~5_combout\,
	combout => \i8|process_0~7_combout\);

-- Location: LCCOMB_X48_Y18_N4
\i8|process_0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~2_combout\ = (!\i15|opcode_s\(3) & (!\i15|opcode_s\(2) & (\i15|opcode_s\(0) $ (\i15|opcode_s\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|opcode_s\(3),
	datab => \i15|opcode_s\(0),
	datac => \i15|opcode_s\(1),
	datad => \i15|opcode_s\(2),
	combout => \i8|process_0~2_combout\);

-- Location: LCCOMB_X49_Y19_N0
\i1|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux1~0_combout\ = \i6|R1|F1|F1|B~q\ $ (((\i6|R1|F2|F1|B~q\) # ((\i6|R1|F3|F1|B~q\) # (\i6|R1|F4|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F2|F1|B~q\,
	datab => \i6|R1|F3|F1|B~q\,
	datac => \i6|R1|F4|F1|B~q\,
	datad => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux1~0_combout\);

-- Location: LCCOMB_X49_Y19_N2
\i1|mem_out[1]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[1]~5_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((!\i1|Mux1~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[1]~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|mem_out[1]~5_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|Mux1~0_combout\,
	combout => \i1|mem_out[1]~5_combout\);

-- Location: LCCOMB_X54_Y19_N12
\i1|mem_out[1]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[1]~6_combout\ = (\i1|LessThan0~3_combout\ & (!\i1|Mux1~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[1]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|Mux1~0_combout\,
	datac => \i1|LessThan0~3_combout\,
	datad => \i1|mem_out[1]~5_combout\,
	combout => \i1|mem_out[1]~6_combout\);

-- Location: LCCOMB_X51_Y17_N12
\i1|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux2~0_combout\ = (\i6|R1|F1|F1|B~q\ & (\i6|R1|F2|F1|B~q\ & (\i6|R1|F3|F1|B~q\ $ (!\i6|R1|F4|F1|B~q\)))) # (!\i6|R1|F1|F1|B~q\ & (((\i6|R1|F3|F1|B~q\) # (\i6|R1|F4|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010101011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F1|F1|B~q\,
	datab => \i6|R1|F2|F1|B~q\,
	datac => \i6|R1|F3|F1|B~q\,
	datad => \i6|R1|F4|F1|B~q\,
	combout => \i1|Mux2~0_combout\);

-- Location: LCCOMB_X51_Y17_N22
\i1|mem_out[2]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[2]~9_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (!\i1|Mux2~0_combout\)) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|mem_out[2]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|Mux2~0_combout\,
	datac => \i1|mem_out[2]~9_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[2]~9_combout\);

-- Location: LCCOMB_X51_Y17_N24
\i1|mem_out[2]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[2]~10_combout\ = (\i1|LessThan0~3_combout\ & ((!\i1|Mux2~0_combout\))) # (!\i1|LessThan0~3_combout\ & (\i1|mem_out[2]~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|LessThan0~3_combout\,
	datac => \i1|mem_out[2]~9_combout\,
	datad => \i1|Mux2~0_combout\,
	combout => \i1|mem_out[2]~10_combout\);

-- Location: LCCOMB_X48_Y17_N12
\i1|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux3~0_combout\ = (\i6|R1|F3|F1|B~q\ & (!\i6|R1|F4|F1|B~q\ & (!\i6|R1|F1|F1|B~q\ & !\i6|R1|F2|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F3|F1|B~q\,
	datab => \i6|R1|F4|F1|B~q\,
	datac => \i6|R1|F1|F1|B~q\,
	datad => \i6|R1|F2|F1|B~q\,
	combout => \i1|Mux3~0_combout\);

-- Location: LCCOMB_X48_Y17_N6
\i1|mem_out[3]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[3]~13_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux3~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[3]~13_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[3]~13_combout\,
	datac => \i1|Mux3~0_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[3]~13_combout\);

-- Location: LCCOMB_X48_Y17_N24
\i1|mem_out[3]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[3]~14_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux3~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[3]~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|LessThan0~3_combout\,
	datac => \i1|Mux3~0_combout\,
	datad => \i1|mem_out[3]~13_combout\,
	combout => \i1|mem_out[3]~14_combout\);

-- Location: LCCOMB_X49_Y17_N16
\i1|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux4~0_combout\ = (\i6|R1|F4|F1|B~q\ & (\i6|R1|F1|F1|B~q\ & ((!\i6|R1|F2|F1|B~q\) # (!\i6|R1|F3|F1|B~q\)))) # (!\i6|R1|F4|F1|B~q\ & ((\i6|R1|F2|F1|B~q\ & ((\i6|R1|F1|F1|B~q\))) # (!\i6|R1|F2|F1|B~q\ & (\i6|R1|F3|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F3|F1|B~q\,
	datab => \i6|R1|F4|F1|B~q\,
	datac => \i6|R1|F2|F1|B~q\,
	datad => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux4~0_combout\);

-- Location: LCCOMB_X49_Y17_N18
\i1|mem_out[4]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[4]~17_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|Mux4~0_combout\)) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|mem_out[4]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|Mux4~0_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|mem_out[4]~17_combout\,
	combout => \i1|mem_out[4]~17_combout\);

-- Location: LCCOMB_X49_Y17_N14
\i1|mem_out[4]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[4]~18_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux4~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[4]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|Mux4~0_combout\,
	datac => \i1|LessThan0~3_combout\,
	datad => \i1|mem_out[4]~17_combout\,
	combout => \i1|mem_out[4]~18_combout\);

-- Location: LCCOMB_X49_Y17_N6
\i1|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux5~0_combout\ = (!\i6|R1|F1|F1|B~q\ & ((\i6|R1|F4|F1|B~q\) # ((\i6|R1|F2|F1|B~q\ & \i6|R1|F3|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F4|F1|B~q\,
	datab => \i6|R1|F2|F1|B~q\,
	datac => \i6|R1|F3|F1|B~q\,
	datad => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux5~0_combout\);

-- Location: LCCOMB_X49_Y17_N28
\i1|mem_out[5]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[5]~21_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux5~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[5]~21_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i1|mem_out[5]~21_combout\,
	datac => \i1|Mux5~0_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[5]~21_combout\);

-- Location: LCCOMB_X49_Y17_N24
\i1|mem_out[5]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[5]~22_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux5~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[5]~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|LessThan0~3_combout\,
	datab => \i1|Mux5~0_combout\,
	datad => \i1|mem_out[5]~21_combout\,
	combout => \i1|mem_out[5]~22_combout\);

-- Location: LCCOMB_X46_Y18_N28
\i6|mux1|Y[10]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~0_combout\ = (\i5|instr_11_9_s\(1) & ((\i5|instr_11_9_s\(2)))) # (!\i5|instr_11_9_s\(1) & (!\i5|instr_11_9_s\(0) & !\i5|instr_11_9_s\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i5|instr_11_9_s\(1),
	datac => \i5|instr_11_9_s\(0),
	datad => \i5|instr_11_9_s\(2),
	combout => \i6|mux1|Y[10]~0_combout\);

-- Location: LCCOMB_X53_Y19_N18
\i2|sel[11]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[11]~8_combout\ = (!\i1|mem_out[13]~54_combout\ & ((\i1|mem_out[12]~50_combout\) # ((\i1|mem_out[15]~62_combout\) # (!\i1|mem_out[14]~58_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[14]~58_combout\,
	datac => \i1|mem_out[13]~54_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[11]~8_combout\);

-- Location: LCCOMB_X54_Y19_N26
\i2|sel[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[4]~4_combout\ = (\i1|mem_out[1]~6_combout\ & \i1|mem_out[0]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[1]~6_combout\,
	datad => \i1|mem_out[0]~2_combout\,
	combout => \i2|sel[4]~4_combout\);

-- Location: LCCOMB_X53_Y19_N8
\i2|sel[11]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[11]~5_combout\ = (!\i1|mem_out[14]~58_combout\ & ((\i1|mem_out[15]~62_combout\ & (!\i1|mem_out[12]~50_combout\)) # (!\i1|mem_out[15]~62_combout\ & ((\i1|mem_out[12]~50_combout\) # (!\i2|sel[4]~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[14]~58_combout\,
	datab => \i1|mem_out[15]~62_combout\,
	datac => \i1|mem_out[12]~50_combout\,
	datad => \i2|sel[4]~4_combout\,
	combout => \i2|sel[11]~5_combout\);

-- Location: LCCOMB_X53_Y19_N12
\i2|comb~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~10_combout\ = (\i2|sel[15]~6_combout\ & (!\i2|sel[11]~8_combout\ & !\i2|sel[11]~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[15]~6_combout\,
	datab => \i2|sel[11]~8_combout\,
	datac => \i2|sel[11]~5_combout\,
	combout => \i2|comb~10_combout\);

-- Location: LCCOMB_X53_Y19_N14
\i2|comb~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~11_combout\ = (\i2|sel[11]~5_combout\) # ((\i2|sel[15]~6_combout\ & \i2|sel[11]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[15]~6_combout\,
	datab => \i2|sel[11]~8_combout\,
	datac => \i2|sel[11]~5_combout\,
	combout => \i2|comb~11_combout\);

-- Location: LCCOMB_X53_Y19_N20
\i2|sel[11]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(11) = (!\i2|comb~10_combout\ & ((\i2|comb~11_combout\) # (\i2|sel\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|comb~10_combout\,
	datac => \i2|comb~11_combout\,
	datad => \i2|sel\(11),
	combout => \i2|sel\(11));

-- Location: LCCOMB_X53_Y19_N6
\i2|sel[4]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[4]~14_combout\ = (!\i1|mem_out[14]~58_combout\ & !\i1|mem_out[15]~62_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[4]~14_combout\);

-- Location: LCCOMB_X54_Y19_N16
\i2|sel[15]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[15]~15_combout\ = (\i1|mem_out[13]~54_combout\ & (\i1|mem_out[12]~50_combout\ & (!\i1|mem_out[14]~58_combout\ & !\i1|mem_out[15]~62_combout\))) # (!\i1|mem_out[13]~54_combout\ & (\i1|mem_out[14]~58_combout\ & ((\i1|mem_out[15]~62_combout\) # 
-- (!\i1|mem_out[12]~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[13]~54_combout\,
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[15]~15_combout\);

-- Location: LCCOMB_X54_Y19_N14
\i2|sel[14]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[14]~16_combout\ = (\i2|sel[4]~14_combout\ & ((\i1|mem_out[12]~50_combout\ & ((!\i2|sel[15]~15_combout\) # (!\i1|mem_out[13]~54_combout\))) # (!\i1|mem_out[12]~50_combout\ & (\i1|mem_out[13]~54_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[13]~54_combout\,
	datac => \i2|sel[4]~14_combout\,
	datad => \i2|sel[15]~15_combout\,
	combout => \i2|sel[14]~16_combout\);

-- Location: LCCOMB_X54_Y19_N22
\i2|sel[14]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[14]~18_combout\ = (\i1|mem_out[13]~54_combout\ & ((\i1|mem_out[1]~6_combout\ & ((\i1|mem_out[0]~2_combout\))) # (!\i1|mem_out[1]~6_combout\ & (\i1|mem_out[12]~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[0]~2_combout\,
	datac => \i1|mem_out[1]~6_combout\,
	datad => \i1|mem_out[13]~54_combout\,
	combout => \i2|sel[14]~18_combout\);

-- Location: LCCOMB_X54_Y19_N28
\i2|sel[14]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[14]~24_combout\ = (!\i2|sel[15]~15_combout\ & ((\i2|sel[14]~18_combout\) # ((\i1|mem_out[14]~58_combout\) # (\i1|mem_out[15]~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[14]~18_combout\,
	datab => \i2|sel[15]~15_combout\,
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[14]~24_combout\);

-- Location: LCCOMB_X54_Y19_N24
\i2|sel[14]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[14]~19_combout\ = (\i2|sel[14]~24_combout\) # ((\i1|mem_out[1]~6_combout\ & (\i2|sel[14]~16_combout\ & !\i1|mem_out[0]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[1]~6_combout\,
	datab => \i2|sel[14]~16_combout\,
	datac => \i1|mem_out[0]~2_combout\,
	datad => \i2|sel[14]~24_combout\,
	combout => \i2|sel[14]~19_combout\);

-- Location: LCCOMB_X53_Y18_N28
\i2|comb~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~26_combout\ = (!\i2|sel[14]~19_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[14]~19_combout\,
	combout => \i2|comb~26_combout\);

-- Location: LCCOMB_X53_Y18_N26
\i2|comb~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~27_combout\ = (\i2|sel[14]~19_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[14]~19_combout\,
	combout => \i2|comb~27_combout\);

-- Location: LCCOMB_X53_Y18_N10
\i2|sel[14]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(14) = (!\i2|comb~26_combout\ & ((\i2|comb~27_combout\) # (\i2|sel\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|comb~26_combout\,
	datac => \i2|comb~27_combout\,
	datad => \i2|sel\(14),
	combout => \i2|sel\(14));

-- Location: LCCOMB_X54_Y19_N10
\i2|sel[15]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[15]~13_combout\ = (\i1|mem_out[13]~54_combout\ & ((\i1|mem_out[0]~2_combout\ & ((\i1|mem_out[1]~6_combout\))) # (!\i1|mem_out[0]~2_combout\ & (\i1|mem_out[12]~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[0]~2_combout\,
	datac => \i1|mem_out[1]~6_combout\,
	datad => \i1|mem_out[13]~54_combout\,
	combout => \i2|sel[15]~13_combout\);

-- Location: LCCOMB_X54_Y19_N2
\i2|sel[15]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[15]~23_combout\ = (!\i2|sel[15]~15_combout\ & ((\i2|sel[15]~13_combout\) # ((\i1|mem_out[14]~58_combout\) # (\i1|mem_out[15]~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[15]~13_combout\,
	datab => \i2|sel[15]~15_combout\,
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[15]~23_combout\);

-- Location: LCCOMB_X54_Y19_N20
\i2|sel[15]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[15]~17_combout\ = (\i2|sel[15]~23_combout\) # ((!\i1|mem_out[1]~6_combout\ & (\i2|sel[14]~16_combout\ & \i1|mem_out[0]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[1]~6_combout\,
	datab => \i2|sel[14]~16_combout\,
	datac => \i1|mem_out[0]~2_combout\,
	datad => \i2|sel[15]~23_combout\,
	combout => \i2|sel[15]~17_combout\);

-- Location: LCCOMB_X53_Y18_N12
\i2|comb~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~24_combout\ = (!\i2|sel[15]~17_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[15]~17_combout\,
	combout => \i2|comb~24_combout\);

-- Location: LCCOMB_X53_Y18_N18
\i2|comb~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~25_combout\ = (\i2|sel[15]~17_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[15]~17_combout\,
	combout => \i2|comb~25_combout\);

-- Location: LCCOMB_X53_Y18_N20
\i2|sel[15]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(15) = (!\i2|comb~24_combout\ & ((\i2|comb~25_combout\) # (\i2|sel\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|comb~24_combout\,
	datab => \i2|comb~25_combout\,
	datad => \i2|sel\(15),
	combout => \i2|sel\(15));

-- Location: LCCOMB_X53_Y19_N28
\i2|sel[4]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[4]~22_combout\ = (\i2|sel[4]~14_combout\ & (\i2|sel[4]~4_combout\ & (!\i1|mem_out[13]~54_combout\ & \i1|mem_out[12]~50_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[4]~14_combout\,
	datab => \i2|sel[4]~4_combout\,
	datac => \i1|mem_out[13]~54_combout\,
	datad => \i1|mem_out[12]~50_combout\,
	combout => \i2|sel[4]~22_combout\);

-- Location: LCCOMB_X54_Y18_N12
\i2|comb~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~23_combout\ = (\i2|sel[4]~22_combout\ & ((\i2|sel[15]~6_combout\) # (\i2|sel[11]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[15]~6_combout\,
	datac => \i2|sel[4]~22_combout\,
	datad => \i2|sel[11]~5_combout\,
	combout => \i2|comb~23_combout\);

-- Location: LCCOMB_X54_Y18_N26
\i2|comb~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~22_combout\ = (!\i2|sel[4]~22_combout\ & ((\i2|sel[15]~6_combout\) # (\i2|sel[11]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[15]~6_combout\,
	datac => \i2|sel[4]~22_combout\,
	datad => \i2|sel[11]~5_combout\,
	combout => \i2|comb~22_combout\);

-- Location: LCCOMB_X54_Y18_N18
\i2|sel[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(4) = (!\i2|comb~22_combout\ & ((\i2|comb~23_combout\) # (\i2|sel\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|comb~23_combout\,
	datac => \i2|comb~22_combout\,
	datad => \i2|sel\(4),
	combout => \i2|sel\(4));

-- Location: LCCOMB_X54_Y19_N6
\i2|sel[2]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[2]~20_combout\ = (\i1|mem_out[13]~54_combout\ & (\i1|mem_out[12]~50_combout\ & (!\i1|mem_out[14]~58_combout\ & !\i1|mem_out[15]~62_combout\))) # (!\i1|mem_out[13]~54_combout\ & (((\i1|mem_out[14]~58_combout\ & \i1|mem_out[15]~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[13]~54_combout\,
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[2]~20_combout\);

-- Location: LCCOMB_X54_Y18_N28
\i2|comb~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~17_combout\ = (\i2|sel[2]~20_combout\ & ((\i2|sel[15]~6_combout\) # (\i2|sel[11]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[15]~6_combout\,
	datac => \i2|sel[2]~20_combout\,
	datad => \i2|sel[11]~5_combout\,
	combout => \i2|comb~17_combout\);

-- Location: LCCOMB_X54_Y18_N14
\i2|comb~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~16_combout\ = (!\i2|sel[2]~20_combout\ & ((\i2|sel[15]~6_combout\) # (\i2|sel[11]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[15]~6_combout\,
	datac => \i2|sel[2]~20_combout\,
	datad => \i2|sel[11]~5_combout\,
	combout => \i2|comb~16_combout\);

-- Location: LCCOMB_X54_Y18_N16
\i2|sel[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(2) = (!\i2|comb~16_combout\ & ((\i2|comb~17_combout\) # (\i2|sel\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|comb~17_combout\,
	datac => \i2|comb~16_combout\,
	datad => \i2|sel\(2),
	combout => \i2|sel\(2));

-- Location: LCCOMB_X53_Y19_N16
\i2|sel[15]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[15]~12_combout\ = (\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	combout => \i2|sel[15]~12_combout\);

-- Location: LCCOMB_X53_Y19_N26
\i2|comb~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~21_combout\ = (\i2|sel[4]~14_combout\ & (\i2|sel[15]~12_combout\ & (\i1|mem_out[13]~54_combout\ $ (!\i1|mem_out[12]~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[4]~14_combout\,
	datab => \i2|sel[15]~12_combout\,
	datac => \i1|mem_out[13]~54_combout\,
	datad => \i1|mem_out[12]~50_combout\,
	combout => \i2|comb~21_combout\);

-- Location: LCCOMB_X53_Y19_N4
\i2|comb~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~20_combout\ = (\i2|sel[15]~12_combout\ & ((\i1|mem_out[13]~54_combout\ $ (\i1|mem_out[12]~50_combout\)) # (!\i2|sel[4]~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[4]~14_combout\,
	datab => \i2|sel[15]~12_combout\,
	datac => \i1|mem_out[13]~54_combout\,
	datad => \i1|mem_out[12]~50_combout\,
	combout => \i2|comb~20_combout\);

-- Location: LCCOMB_X53_Y19_N10
\i2|sel[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(3) = (!\i2|comb~20_combout\ & ((\i2|comb~21_combout\) # (\i2|sel\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|comb~21_combout\,
	datac => \i2|comb~20_combout\,
	datad => \i2|sel\(3),
	combout => \i2|sel\(3));

-- Location: LCCOMB_X54_Y18_N24
\i2|sel[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(0) = (!\i2|comb~16_combout\ & ((\i2|comb~17_combout\) # (\i2|sel\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|comb~17_combout\,
	datac => \i2|comb~16_combout\,
	datad => \i2|sel\(0),
	combout => \i2|sel\(0));

-- Location: LCCOMB_X54_Y19_N4
\i2|sel[1]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[1]~21_combout\ = (!\i1|mem_out[15]~62_combout\ & ((\i1|mem_out[13]~54_combout\ & (\i1|mem_out[12]~50_combout\ & !\i1|mem_out[14]~58_combout\)) # (!\i1|mem_out[13]~54_combout\ & ((\i1|mem_out[14]~58_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[13]~54_combout\,
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[1]~21_combout\);

-- Location: LCCOMB_X54_Y18_N8
\i2|comb~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~19_combout\ = (\i2|sel[1]~21_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[1]~21_combout\,
	combout => \i2|comb~19_combout\);

-- Location: LCCOMB_X54_Y18_N22
\i2|comb~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~18_combout\ = (!\i2|sel[1]~21_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[1]~21_combout\,
	combout => \i2|comb~18_combout\);

-- Location: LCCOMB_X54_Y18_N2
\i2|sel[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(1) = (!\i2|comb~18_combout\ & ((\i2|comb~19_combout\) # (\i2|sel\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|comb~19_combout\,
	datac => \i2|comb~18_combout\,
	datad => \i2|sel\(1),
	combout => \i2|sel\(1));

-- Location: LCCOMB_X54_Y19_N8
\i2|sel[12]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[12]~11_combout\ = (\i1|mem_out[14]~58_combout\ & (((!\i1|mem_out[13]~54_combout\)))) # (!\i1|mem_out[14]~58_combout\ & (\i1|mem_out[15]~62_combout\ $ (((\i1|mem_out[12]~50_combout\ & \i1|mem_out[13]~54_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[13]~54_combout\,
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[12]~11_combout\);

-- Location: LCCOMB_X54_Y18_N6
\i2|comb~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~14_combout\ = (!\i2|sel[12]~11_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[12]~11_combout\,
	combout => \i2|comb~14_combout\);

-- Location: LCCOMB_X54_Y18_N0
\i2|comb~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~15_combout\ = (\i2|sel[12]~11_combout\ & ((\i2|sel[11]~5_combout\) # (\i2|sel[15]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[11]~5_combout\,
	datac => \i2|sel[15]~6_combout\,
	datad => \i2|sel[12]~11_combout\,
	combout => \i2|comb~15_combout\);

-- Location: LCCOMB_X54_Y18_N20
\i2|sel[12]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(12) = (!\i2|comb~14_combout\ & ((\i2|comb~15_combout\) # (\i2|sel\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|comb~14_combout\,
	datab => \i2|comb~15_combout\,
	datad => \i2|sel\(12),
	combout => \i2|sel\(12));

-- Location: LCCOMB_X54_Y19_N0
\i2|sel[13]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[13]~9_combout\ = (\i1|mem_out[13]~54_combout\ & ((\i1|mem_out[12]~50_combout\) # ((!\i1|mem_out[1]~6_combout\) # (!\i1|mem_out[0]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[0]~2_combout\,
	datac => \i1|mem_out[1]~6_combout\,
	datad => \i1|mem_out[13]~54_combout\,
	combout => \i2|sel[13]~9_combout\);

-- Location: LCCOMB_X54_Y19_N30
\i2|sel[13]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[13]~10_combout\ = (\i2|sel[13]~9_combout\ & (!\i1|mem_out[12]~50_combout\ & (!\i1|mem_out[14]~58_combout\))) # (!\i2|sel[13]~9_combout\ & ((\i1|mem_out[15]~62_combout\ & ((!\i1|mem_out[14]~58_combout\))) # (!\i1|mem_out[15]~62_combout\ & 
-- (\i1|mem_out[12]~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i2|sel[13]~9_combout\,
	datac => \i1|mem_out[14]~58_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[13]~10_combout\);

-- Location: LCCOMB_X54_Y18_N30
\i2|comb~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~12_combout\ = (!\i2|sel[13]~10_combout\ & ((\i2|sel[15]~6_combout\) # (\i2|sel[11]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[15]~6_combout\,
	datac => \i2|sel[13]~10_combout\,
	datad => \i2|sel[11]~5_combout\,
	combout => \i2|comb~12_combout\);

-- Location: LCCOMB_X54_Y18_N4
\i2|comb~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~13_combout\ = (\i2|sel[13]~10_combout\ & ((\i2|sel[15]~6_combout\) # (\i2|sel[11]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel[15]~6_combout\,
	datac => \i2|sel[13]~10_combout\,
	datad => \i2|sel[11]~5_combout\,
	combout => \i2|comb~13_combout\);

-- Location: LCCOMB_X54_Y18_N10
\i2|sel[13]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(13) = (!\i2|comb~12_combout\ & ((\i2|comb~13_combout\) # (\i2|sel\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|comb~12_combout\,
	datac => \i2|comb~13_combout\,
	datad => \i2|sel\(13),
	combout => \i2|sel\(13));

-- Location: M9K_X55_Y18_N0
\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0\ : fiftyfivenm_ram_block
-- pragma translate_off
GENERIC MAP (
	clk0_core_clock_enable => "ena0",
	clk0_input_clock_enable => "ena0",
	clk1_output_clock_enable => "ena1",
	data_interleave_offset_in_bits => 1,
	data_interleave_width_in_bits => 1,
	logical_ram_name => "PR1:i3|altshift_taps:pcs_rtl_0|shift_taps_d2m:auto_generated|altsyncram_lv21:altsyncram4|ALTSYNCRAM",
	mixed_port_feed_through_mode => "dont_care",
	operation_mode => "dual_port",
	port_a_address_clear => "none",
	port_a_address_width => 2,
	port_a_byte_enable_clock => "none",
	port_a_data_out_clear => "none",
	port_a_data_out_clock => "none",
	port_a_data_width => 36,
	port_a_first_address => 0,
	port_a_first_bit_number => 0,
	port_a_last_address => 3,
	port_a_logical_ram_depth => 3,
	port_a_logical_ram_width => 32,
	port_a_read_during_write_mode => "new_data_with_nbe_read",
	port_b_address_clear => "none",
	port_b_address_clock => "clock0",
	port_b_address_width => 2,
	port_b_data_out_clear => "none",
	port_b_data_out_clock => "clock1",
	port_b_data_width => 36,
	port_b_first_address => 0,
	port_b_first_bit_number => 0,
	port_b_last_address => 3,
	port_b_logical_ram_depth => 3,
	port_b_logical_ram_width => 32,
	port_b_read_during_write_mode => "new_data_with_nbe_read",
	port_b_read_enable_clock => "clock0",
	ram_block_type => "M9K")
-- pragma translate_on
PORT MAP (
	portawe => VCC,
	portbre => VCC,
	clk0 => \ALT_INV_Clk~inputclkctrl_outclk\,
	clk1 => \ALT_INV_Clk~inputclkctrl_outclk\,
	ena0 => \i95|Equal0~0_combout\,
	ena1 => \i95|Equal0~0_combout\,
	portadatain => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTADATAIN_bus\,
	portaaddr => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTAADDR_bus\,
	portbaddr => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBADDR_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	portbdataout => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0_PORTBDATAOUT_bus\);

-- Location: LCCOMB_X49_Y19_N6
\i32|Add0~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~36_combout\ = (\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(15)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a21\,
	datac => \i7|D1_output_s\(15),
	datad => \i23|Mux0~0_combout\,
	combout => \i32|Add0~36_combout\);

-- Location: LCCOMB_X49_Y19_N18
\i32|Add0~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~37_combout\ = (\i30|output~1_combout\ & (((\i32|Add0~36_combout\)))) # (!\i30|output~1_combout\ & ((\i2|sel\(10) & (\i32|Add0~36_combout\)) # (!\i2|sel\(10) & ((\i6|R1|F16|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i30|output~1_combout\,
	datab => \i2|sel\(10),
	datac => \i32|Add0~36_combout\,
	datad => \i6|R1|F16|F1|B~q\,
	combout => \i32|Add0~37_combout\);

-- Location: LCCOMB_X49_Y17_N8
\i1|Mux8~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux8~0_combout\ = (!\i6|R1|F4|F1|B~q\ & (!\i6|R1|F2|F1|B~q\ & (!\i6|R1|F3|F1|B~q\ & \i6|R1|F1|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F4|F1|B~q\,
	datab => \i6|R1|F2|F1|B~q\,
	datac => \i6|R1|F3|F1|B~q\,
	datad => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux8~0_combout\);

-- Location: LCCOMB_X49_Y17_N26
\i1|mem_out[8]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[8]~33_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux8~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[8]~33_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[8]~33_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|Mux8~0_combout\,
	combout => \i1|mem_out[8]~33_combout\);

-- Location: LCCOMB_X51_Y17_N30
\i1|mem_out[8]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[8]~34_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux8~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[8]~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|LessThan0~3_combout\,
	datac => \i1|Mux8~0_combout\,
	datad => \i1|mem_out[8]~33_combout\,
	combout => \i1|mem_out[8]~34_combout\);

-- Location: FF_X51_Y17_N31
\i3|inss[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[8]~34_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(8));

-- Location: LCCOMB_X47_Y15_N4
\i5|instr_8_0_s[8]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i5|instr_8_0_s[8]~feeder_combout\ = \i3|inss\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|inss\(8),
	combout => \i5|instr_8_0_s[8]~feeder_combout\);

-- Location: FF_X47_Y15_N5
\i5|instr_8_0_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i5|instr_8_0_s[8]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|instr_8_0_s\(8));

-- Location: FF_X47_Y18_N23
\i7|instr_8_0_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i5|instr_8_0_s\(8),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|instr_8_0_s\(8));

-- Location: LCCOMB_X49_Y19_N4
\i32|Add0~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~25_combout\ = (\i23|Mux2~1_combout\) # ((\i23|Mux0~0_combout\ & \i7|instr_8_0_s\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i23|Mux0~0_combout\,
	datac => \i7|instr_8_0_s\(8),
	datad => \i23|Mux2~1_combout\,
	combout => \i32|Add0~25_combout\);

-- Location: LCCOMB_X49_Y19_N14
\i32|Add0~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~39_combout\ = (\i2|sel\(10) & (((\i32|Add0~25_combout\)))) # (!\i2|sel\(10) & ((\i30|output~1_combout\ & ((\i32|Add0~25_combout\))) # (!\i30|output~1_combout\ & (\i6|R1|F10|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F10|F1|B~q\,
	datab => \i2|sel\(10),
	datac => \i32|Add0~25_combout\,
	datad => \i30|output~1_combout\,
	combout => \i32|Add0~39_combout\);

-- Location: LCCOMB_X45_Y18_N6
\i12|Y[2]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[2]~21_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & 
-- (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\,
	combout => \i12|Y[2]~21_combout\);

-- Location: LCCOMB_X51_Y18_N8
\i18|instr_5_3_s[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i18|instr_5_3_s[2]~feeder_combout\ = \i15|instr_5_3_s\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i15|instr_5_3_s\(2),
	combout => \i18|instr_5_3_s[2]~feeder_combout\);

-- Location: FF_X51_Y18_N9
\i18|instr_5_3_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i18|instr_5_3_s[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_5_3_s\(2));

-- Location: LCCOMB_X51_Y18_N12
\i8|Equal5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|Equal5~0_combout\ = \i18|instr_5_3_s\(2) $ (\i7|instr_11_9_s\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i18|instr_5_3_s\(2),
	datad => \i7|instr_11_9_s\(2),
	combout => \i8|Equal5~0_combout\);

-- Location: LCCOMB_X48_Y18_N2
\i8|process_0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~0_combout\ = (!\i18|opcode_s\(3) & (!\i18|opcode_s\(2) & (\i18|opcode_s\(1) $ (\i18|opcode_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|opcode_s\(3),
	datab => \i18|opcode_s\(1),
	datac => \i18|opcode_s\(0),
	datad => \i18|opcode_s\(2),
	combout => \i8|process_0~0_combout\);

-- Location: FF_X47_Y18_N7
\i15|instr_5_3_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_5_3_s\(1));

-- Location: FF_X47_Y18_N13
\i18|instr_5_3_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_5_3_s\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_5_3_s\(1));

-- Location: FF_X47_Y18_N19
\i15|instr_5_3_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_5_3_s\(0));

-- Location: FF_X47_Y18_N25
\i18|instr_5_3_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_5_3_s\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_5_3_s\(0));

-- Location: LCCOMB_X47_Y18_N24
\i8|process_0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~1_combout\ = (\i18|instr_5_3_s\(1) & (\i7|instr_11_9_s\(1) & (\i7|instr_11_9_s\(0) $ (!\i18|instr_5_3_s\(0))))) # (!\i18|instr_5_3_s\(1) & (!\i7|instr_11_9_s\(1) & (\i7|instr_11_9_s\(0) $ (!\i18|instr_5_3_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|instr_5_3_s\(1),
	datab => \i7|instr_11_9_s\(0),
	datac => \i18|instr_5_3_s\(0),
	datad => \i7|instr_11_9_s\(1),
	combout => \i8|process_0~1_combout\);

-- Location: LCCOMB_X44_Y18_N10
\i12|Y[12]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~4_combout\ = (\i95|Equal0~0_combout\ & ((\i8|Equal5~0_combout\) # ((!\i8|process_0~1_combout\) # (!\i8|process_0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i8|Equal5~0_combout\,
	datab => \i95|Equal0~0_combout\,
	datac => \i8|process_0~0_combout\,
	datad => \i8|process_0~1_combout\,
	combout => \i12|Y[12]~4_combout\);

-- Location: LCCOMB_X48_Y18_N12
\i8|process_0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~8_combout\ = (!\i18|opcode_s\(3) & (\i18|opcode_s\(1) & (!\i18|opcode_s\(2) & \i18|opcode_s\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|opcode_s\(3),
	datab => \i18|opcode_s\(1),
	datac => \i18|opcode_s\(2),
	datad => \i18|opcode_s\(0),
	combout => \i8|process_0~8_combout\);

-- Location: FF_X44_Y18_N9
\i18|instr_11_9_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_11_9_s\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_11_9_s\(2));

-- Location: FF_X47_Y16_N29
\i18|instr_11_9_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_11_9_s\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_11_9_s\(0));

-- Location: FF_X47_Y16_N15
\i18|instr_11_9_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_11_9_s\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_11_9_s\(1));

-- Location: LCCOMB_X47_Y16_N30
\i8|process_0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~9_combout\ = (\i7|instr_11_9_s\(1) & (\i18|instr_11_9_s\(1) & (\i18|instr_11_9_s\(0) $ (!\i7|instr_11_9_s\(0))))) # (!\i7|instr_11_9_s\(1) & (!\i18|instr_11_9_s\(1) & (\i18|instr_11_9_s\(0) $ (!\i7|instr_11_9_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_11_9_s\(1),
	datab => \i18|instr_11_9_s\(0),
	datac => \i18|instr_11_9_s\(1),
	datad => \i7|instr_11_9_s\(0),
	combout => \i8|process_0~9_combout\);

-- Location: LCCOMB_X44_Y18_N8
\i8|process_0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~10_combout\ = (\i8|process_0~8_combout\ & (\i8|process_0~9_combout\ & (\i7|instr_11_9_s\(2) $ (!\i18|instr_11_9_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_11_9_s\(2),
	datab => \i8|process_0~8_combout\,
	datac => \i18|instr_11_9_s\(2),
	datad => \i8|process_0~9_combout\,
	combout => \i8|process_0~10_combout\);

-- Location: LCCOMB_X44_Y18_N0
\i12|Y[12]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~5_combout\ = (\i12|Y[12]~4_combout\ & (!\i8|process_0~10_combout\ & (!\i8|process_0~7_combout\ & !\i8|process_0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~4_combout\,
	datab => \i8|process_0~10_combout\,
	datac => \i8|process_0~7_combout\,
	datad => \i8|process_0~4_combout\,
	combout => \i12|Y[12]~5_combout\);

-- Location: FF_X42_Y18_N19
\i15|sel_lines_s[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a22\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|sel_lines_s\(11));

-- Location: LCCOMB_X41_Y17_N14
\i16|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux2~0_combout\ = (\i15|ALU_output_s\(3)) # ((\i15|ALU_output_s\(0) & ((\i15|ALU_output_s\(1)) # (!\i15|ALU_output_s\(2)))) # (!\i15|ALU_output_s\(0) & ((\i15|ALU_output_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|ALU_output_s\(3),
	datac => \i15|ALU_output_s\(0),
	datad => \i15|ALU_output_s\(2),
	combout => \i16|Mux2~0_combout\);

-- Location: CLKCTRL_G10
\i16|LessThan0~3clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \i16|LessThan0~3clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \i16|LessThan0~3clkctrl_outclk\);

-- Location: LCCOMB_X41_Y18_N12
\i16|mem_out[2]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[2]~9_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((!\i16|Mux2~0_combout\))) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|mem_out[2]~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|mem_out[2]~9_combout\,
	datac => \i16|Mux2~0_combout\,
	datad => \i16|LessThan0~3clkctrl_outclk\,
	combout => \i16|mem_out[2]~9_combout\);

-- Location: LCCOMB_X41_Y18_N30
\i16|mem_out[2]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[2]~10_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux2~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[2]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux2~0_combout\,
	datac => \i16|LessThan0~3_combout\,
	datad => \i16|mem_out[2]~9_combout\,
	combout => \i16|mem_out[2]~10_combout\);

-- Location: LCCOMB_X45_Y18_N10
\i17|Y[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[2]~2_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(2))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[2]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(2),
	datac => \i15|sel_lines_s\(11),
	datad => \i16|mem_out[2]~10_combout\,
	combout => \i17|Y[2]~2_combout\);

-- Location: FF_X45_Y18_N15
\i18|mux_output_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[2]~2_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(2));

-- Location: LCCOMB_X45_Y18_N24
\i12|Y[2]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[2]~19_combout\ = (\i12|Y[12]~5_combout\ & (\i12|Y[12]~10_combout\)) # (!\i12|Y[12]~5_combout\ & ((\i12|Y[12]~10_combout\ & (\i14|func_op\(4))) # (!\i12|Y[12]~10_combout\ & ((\i17|Y[2]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i12|Y[12]~10_combout\,
	datac => \i14|func_op\(4),
	datad => \i17|Y[2]~2_combout\,
	combout => \i12|Y[2]~19_combout\);

-- Location: LCCOMB_X45_Y18_N0
\i12|Y[2]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[2]~20_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[2]~19_combout\ & (\i18|mux_output_s\(2))) # (!\i12|Y[2]~19_combout\ & ((\i7|D1_output_s\(2)))))) # (!\i12|Y[12]~5_combout\ & (((\i12|Y[2]~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i18|mux_output_s\(2),
	datac => \i7|D1_output_s\(2),
	datad => \i12|Y[2]~19_combout\,
	combout => \i12|Y[2]~20_combout\);

-- Location: LCCOMB_X45_Y18_N8
\i12|Y[2]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[2]~22_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i12|Y[2]~21_combout\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & (\i12|Y[2]~21_combout\)) 
-- # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i12|Y[2]~20_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[2]~21_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datad => \i12|Y[2]~20_combout\,
	combout => \i12|Y[2]~22_combout\);

-- Location: LCCOMB_X47_Y18_N8
\i9|process_0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~0_combout\ = (\i15|instr_5_3_s\(1) & (\i7|instr_8_0_s\(7) & (\i7|instr_8_0_s\(6) $ (!\i15|instr_5_3_s\(0))))) # (!\i15|instr_5_3_s\(1) & (!\i7|instr_8_0_s\(7) & (\i7|instr_8_0_s\(6) $ (!\i15|instr_5_3_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|instr_5_3_s\(1),
	datab => \i7|instr_8_0_s\(6),
	datac => \i7|instr_8_0_s\(7),
	datad => \i15|instr_5_3_s\(0),
	combout => \i9|process_0~0_combout\);

-- Location: LCCOMB_X48_Y18_N18
\i9|process_0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~1_combout\ = (\i8|process_0~2_combout\ & (\i9|process_0~0_combout\ & (\i7|instr_8_0_s\(8) $ (!\i15|instr_5_3_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i8|process_0~2_combout\,
	datab => \i7|instr_8_0_s\(8),
	datac => \i15|instr_5_3_s\(2),
	datad => \i9|process_0~0_combout\,
	combout => \i9|process_0~1_combout\);

-- Location: LCCOMB_X48_Y18_N10
\i9|process_0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~3_combout\ = (!\i15|opcode_s\(2) & (!\i15|opcode_s\(0) & (!\i15|opcode_s\(1) & !\i15|opcode_s\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|opcode_s\(2),
	datab => \i15|opcode_s\(0),
	datac => \i15|opcode_s\(1),
	datad => \i15|opcode_s\(3),
	combout => \i9|process_0~3_combout\);

-- Location: FF_X47_Y18_N5
\i15|instr_8_6_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|instr_8_0_s\(8),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_8_6_s\(2));

-- Location: FF_X47_Y18_N9
\i15|instr_8_6_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|instr_8_0_s\(7),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_8_6_s\(1));

-- Location: FF_X47_Y18_N1
\i15|instr_8_6_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|instr_8_0_s\(6),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_8_6_s\(0));

-- Location: LCCOMB_X47_Y18_N0
\i9|process_0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~2_combout\ = (\i7|instr_8_0_s\(6) & (\i15|instr_8_6_s\(0) & (\i15|instr_8_6_s\(1) $ (!\i7|instr_8_0_s\(7))))) # (!\i7|instr_8_0_s\(6) & (!\i15|instr_8_6_s\(0) & (\i15|instr_8_6_s\(1) $ (!\i7|instr_8_0_s\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_8_0_s\(6),
	datab => \i15|instr_8_6_s\(1),
	datac => \i15|instr_8_6_s\(0),
	datad => \i7|instr_8_0_s\(7),
	combout => \i9|process_0~2_combout\);

-- Location: LCCOMB_X47_Y18_N4
\i9|process_0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~4_combout\ = (\i9|process_0~3_combout\ & (\i9|process_0~2_combout\ & (\i7|instr_8_0_s\(8) $ (!\i15|instr_8_6_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_8_0_s\(8),
	datab => \i9|process_0~3_combout\,
	datac => \i15|instr_8_6_s\(2),
	datad => \i9|process_0~2_combout\,
	combout => \i9|process_0~4_combout\);

-- Location: LCCOMB_X47_Y18_N12
\i9|process_0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~6_combout\ = (\i7|instr_8_0_s\(7) & (\i18|instr_5_3_s\(1) & (\i18|instr_5_3_s\(0) $ (!\i7|instr_8_0_s\(6))))) # (!\i7|instr_8_0_s\(7) & (!\i18|instr_5_3_s\(1) & (\i18|instr_5_3_s\(0) $ (!\i7|instr_8_0_s\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_8_0_s\(7),
	datab => \i18|instr_5_3_s\(0),
	datac => \i18|instr_5_3_s\(1),
	datad => \i7|instr_8_0_s\(6),
	combout => \i9|process_0~6_combout\);

-- Location: LCCOMB_X51_Y18_N14
\i9|process_0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~7_combout\ = (\i8|process_0~0_combout\ & (\i9|process_0~6_combout\ & (\i7|instr_8_0_s\(8) $ (!\i18|instr_5_3_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_8_0_s\(8),
	datab => \i18|instr_5_3_s\(2),
	datac => \i8|process_0~0_combout\,
	datad => \i9|process_0~6_combout\,
	combout => \i9|process_0~7_combout\);

-- Location: FF_X47_Y18_N3
\i18|instr_8_6_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_8_6_s\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_8_6_s\(2));

-- Location: LCCOMB_X48_Y18_N0
\i9|process_0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~5_combout\ = (!\i18|opcode_s\(3) & (!\i18|opcode_s\(2) & (!\i18|opcode_s\(1) & !\i18|opcode_s\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|opcode_s\(3),
	datab => \i18|opcode_s\(2),
	datac => \i18|opcode_s\(1),
	datad => \i18|opcode_s\(0),
	combout => \i9|process_0~5_combout\);

-- Location: FF_X47_Y18_N11
\i18|instr_8_6_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_8_6_s\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_8_6_s\(1));

-- Location: FF_X47_Y18_N21
\i18|instr_8_6_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_8_6_s\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_8_6_s\(0));

-- Location: LCCOMB_X47_Y18_N10
\i9|process_0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~8_combout\ = (\i7|instr_8_0_s\(7) & (\i18|instr_8_6_s\(1) & (\i7|instr_8_0_s\(6) $ (!\i18|instr_8_6_s\(0))))) # (!\i7|instr_8_0_s\(7) & (!\i18|instr_8_6_s\(1) & (\i7|instr_8_0_s\(6) $ (!\i18|instr_8_6_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_8_0_s\(7),
	datab => \i7|instr_8_0_s\(6),
	datac => \i18|instr_8_6_s\(1),
	datad => \i18|instr_8_6_s\(0),
	combout => \i9|process_0~8_combout\);

-- Location: LCCOMB_X47_Y18_N22
\i9|process_0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i9|process_0~9_combout\ = (\i9|process_0~5_combout\ & (\i9|process_0~8_combout\ & (\i18|instr_8_6_s\(2) $ (!\i7|instr_8_0_s\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|instr_8_6_s\(2),
	datab => \i9|process_0~5_combout\,
	datac => \i7|instr_8_0_s\(8),
	datad => \i9|process_0~8_combout\,
	combout => \i9|process_0~9_combout\);

-- Location: LCCOMB_X47_Y18_N20
\i13|Y[9]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~2_combout\ = (\i5|instr_8_0_s\(7) & (\i18|instr_8_6_s\(1) & (\i18|instr_8_6_s\(0) $ (!\i5|instr_8_0_s\(6))))) # (!\i5|instr_8_0_s\(7) & (!\i18|instr_8_6_s\(1) & (\i18|instr_8_6_s\(0) $ (!\i5|instr_8_0_s\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_8_0_s\(7),
	datab => \i18|instr_8_6_s\(1),
	datac => \i18|instr_8_6_s\(0),
	datad => \i5|instr_8_0_s\(6),
	combout => \i13|Y[9]~2_combout\);

-- Location: LCCOMB_X47_Y18_N2
\i13|Y[9]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~3_combout\ = (\i9|process_0~5_combout\ & (\i13|Y[9]~2_combout\ & (\i5|instr_8_0_s\(8) $ (!\i18|instr_8_6_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_8_0_s\(8),
	datab => \i9|process_0~5_combout\,
	datac => \i18|instr_8_6_s\(2),
	datad => \i13|Y[9]~2_combout\,
	combout => \i13|Y[9]~3_combout\);

-- Location: LCCOMB_X47_Y18_N26
\i13|Y[9]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~0_combout\ = (\i18|instr_5_3_s\(1) & (\i5|instr_8_0_s\(7) & (\i18|instr_5_3_s\(0) $ (!\i5|instr_8_0_s\(6))))) # (!\i18|instr_5_3_s\(1) & (!\i5|instr_8_0_s\(7) & (\i18|instr_5_3_s\(0) $ (!\i5|instr_8_0_s\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|instr_5_3_s\(1),
	datab => \i18|instr_5_3_s\(0),
	datac => \i5|instr_8_0_s\(6),
	datad => \i5|instr_8_0_s\(7),
	combout => \i13|Y[9]~0_combout\);

-- Location: LCCOMB_X47_Y18_N16
\i13|Y[9]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~1_combout\ = (\i8|process_0~0_combout\ & (\i13|Y[9]~0_combout\ & (\i18|instr_5_3_s\(2) $ (!\i5|instr_8_0_s\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|instr_5_3_s\(2),
	datab => \i8|process_0~0_combout\,
	datac => \i13|Y[9]~0_combout\,
	datad => \i5|instr_8_0_s\(8),
	combout => \i13|Y[9]~1_combout\);

-- Location: LCCOMB_X43_Y18_N18
\i13|Y[9]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~4_combout\ = (!\i9|process_0~7_combout\ & (!\i9|process_0~9_combout\ & ((\i13|Y[9]~3_combout\) # (\i13|Y[9]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i9|process_0~7_combout\,
	datab => \i9|process_0~9_combout\,
	datac => \i13|Y[9]~3_combout\,
	datad => \i13|Y[9]~1_combout\,
	combout => \i13|Y[9]~4_combout\);

-- Location: LCCOMB_X43_Y18_N12
\i13|Y[9]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~5_combout\ = (\i9|process_0~1_combout\) # ((\i9|process_0~4_combout\) # (\i13|Y[9]~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i9|process_0~1_combout\,
	datac => \i9|process_0~4_combout\,
	datad => \i13|Y[9]~4_combout\,
	combout => \i13|Y[9]~5_combout\);

-- Location: LCCOMB_X43_Y18_N22
\i13|Y[9]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~6_combout\ = (\i9|process_0~7_combout\) # ((\i9|process_0~9_combout\) # ((\i9|process_0~4_combout\) # (\i9|process_0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i9|process_0~7_combout\,
	datab => \i9|process_0~9_combout\,
	datac => \i9|process_0~4_combout\,
	datad => \i9|process_0~1_combout\,
	combout => \i13|Y[9]~6_combout\);

-- Location: LCCOMB_X47_Y18_N14
\i6|mux2|Y[15]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[15]~8_combout\ = (\i5|instr_8_0_s\(8)) # ((\i5|instr_8_0_s\(6)) # (\i5|instr_8_0_s\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_8_0_s\(8),
	datac => \i5|instr_8_0_s\(6),
	datad => \i5|instr_8_0_s\(7),
	combout => \i6|mux2|Y[15]~8_combout\);

-- Location: CLKCTRL_G8
\i6|mux2|Y[15]~8clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \i6|mux2|Y[15]~8clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \i6|mux2|Y[15]~8clkctrl_outclk\);

-- Location: LCCOMB_X45_Y18_N14
\i6|R8|F3|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F3|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Reset~input_o\,
	datac => \i18|mux_output_s\(2),
	combout => \i6|R8|F3|F1|B~0_combout\);

-- Location: LCCOMB_X41_Y18_N22
\i16|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux5~0_combout\ = (\i15|ALU_output_s\(3)) # ((\i15|ALU_output_s\(2)) # (\i15|ALU_output_s\(1) $ (\i15|ALU_output_s\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(3),
	datab => \i15|ALU_output_s\(1),
	datac => \i15|ALU_output_s\(2),
	datad => \i15|ALU_output_s\(0),
	combout => \i16|Mux5~0_combout\);

-- Location: LCCOMB_X41_Y18_N2
\i16|mem_out[5]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[5]~21_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (!\i16|Mux5~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[5]~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux5~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[5]~21_combout\,
	combout => \i16|mem_out[5]~21_combout\);

-- Location: LCCOMB_X41_Y18_N6
\i16|mem_out[5]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[5]~22_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux5~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[5]~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~3_combout\,
	datac => \i16|Mux5~0_combout\,
	datad => \i16|mem_out[5]~21_combout\,
	combout => \i16|mem_out[5]~22_combout\);

-- Location: FF_X41_Y18_N19
\i18|mux_output_s[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[5]~5_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(5));

-- Location: LCCOMB_X42_Y21_N16
\i6|R8|F6|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F6|F1|B~0_combout\ = (\i18|mux_output_s\(5) & !\Reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i18|mux_output_s\(5),
	datac => \Reset~input_o\,
	combout => \i6|R8|F6|F1|B~0_combout\);

-- Location: FF_X42_Y16_N3
\i6|R7|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F6|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F6|F1|B~q\);

-- Location: LCCOMB_X47_Y16_N26
\i15|sel_lines_s[12]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|sel_lines_s[12]~feeder_combout\ = \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a30\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a30\,
	combout => \i15|sel_lines_s[12]~feeder_combout\);

-- Location: FF_X47_Y16_N27
\i15|sel_lines_s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i15|sel_lines_s[12]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|sel_lines_s\(12));

-- Location: FF_X47_Y16_N19
\i18|sel_lines_s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|sel_lines_s\(12),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|sel_lines_s\(12));

-- Location: FF_X51_Y18_N13
\i15|instr_2_0_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_2_0_s\(1));

-- Location: FF_X47_Y16_N9
\i18|instr_2_0_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_2_0_s\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_2_0_s\(1));

-- Location: FF_X54_Y18_N21
\i15|sel_lines_s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a31\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|sel_lines_s\(13));

-- Location: FF_X47_Y16_N11
\i18|sel_lines_s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|sel_lines_s\(13),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|sel_lines_s\(13));

-- Location: LCCOMB_X47_Y16_N14
\i21|Y[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i21|Y[1]~0_combout\ = (!\i18|sel_lines_s\(12) & ((\i18|sel_lines_s\(13) & (\i18|instr_11_9_s\(1))) # (!\i18|sel_lines_s\(13) & ((\i18|instr_8_6_s\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|sel_lines_s\(13),
	datab => \i18|sel_lines_s\(12),
	datac => \i18|instr_11_9_s\(1),
	datad => \i18|instr_8_6_s\(1),
	combout => \i21|Y[1]~0_combout\);

-- Location: LCCOMB_X47_Y16_N8
\i21|Y[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i21|Y[1]~1_combout\ = (\i21|Y[1]~0_combout\) # ((\i18|sel_lines_s\(12) & \i18|instr_2_0_s\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i18|sel_lines_s\(12),
	datac => \i18|instr_2_0_s\(1),
	datad => \i21|Y[1]~0_combout\,
	combout => \i21|Y[1]~1_combout\);

-- Location: FF_X47_Y16_N13
\i15|instr_2_0_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_2_0_s\(0));

-- Location: FF_X47_Y16_N23
\i18|instr_2_0_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_2_0_s\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_2_0_s\(0));

-- Location: LCCOMB_X47_Y16_N10
\i21|Y[0]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i21|Y[0]~4_combout\ = (!\i18|sel_lines_s\(12) & ((\i18|sel_lines_s\(13) & ((\i18|instr_11_9_s\(0)))) # (!\i18|sel_lines_s\(13) & (\i18|instr_8_6_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|instr_8_6_s\(0),
	datab => \i18|sel_lines_s\(12),
	datac => \i18|sel_lines_s\(13),
	datad => \i18|instr_11_9_s\(0),
	combout => \i21|Y[0]~4_combout\);

-- Location: LCCOMB_X47_Y16_N22
\i21|Y[0]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i21|Y[0]~5_combout\ = (\i21|Y[0]~4_combout\) # ((\i18|sel_lines_s\(12) & \i18|instr_2_0_s\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i18|sel_lines_s\(12),
	datac => \i18|instr_2_0_s\(0),
	datad => \i21|Y[0]~4_combout\,
	combout => \i21|Y[0]~5_combout\);

-- Location: LCCOMB_X47_Y16_N18
\i21|Y[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i21|Y[2]~2_combout\ = (!\i18|sel_lines_s\(12) & ((\i18|sel_lines_s\(13) & ((\i18|instr_11_9_s\(2)))) # (!\i18|sel_lines_s\(13) & (\i18|instr_8_6_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|instr_8_6_s\(2),
	datab => \i18|sel_lines_s\(13),
	datac => \i18|sel_lines_s\(12),
	datad => \i18|instr_11_9_s\(2),
	combout => \i21|Y[2]~2_combout\);

-- Location: LCCOMB_X47_Y16_N20
\i15|instr_2_0_s[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|instr_2_0_s[2]~feeder_combout\ = \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\,
	combout => \i15|instr_2_0_s[2]~feeder_combout\);

-- Location: FF_X47_Y16_N21
\i15|instr_2_0_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i15|instr_2_0_s[2]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_2_0_s\(2));

-- Location: FF_X47_Y16_N1
\i18|instr_2_0_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|instr_2_0_s\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|instr_2_0_s\(2));

-- Location: LCCOMB_X47_Y16_N0
\i21|Y[2]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i21|Y[2]~3_combout\ = (\i21|Y[2]~2_combout\) # ((\i18|instr_2_0_s\(2) & \i18|sel_lines_s\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i21|Y[2]~2_combout\,
	datac => \i18|instr_2_0_s\(2),
	datad => \i18|sel_lines_s\(12),
	combout => \i21|Y[2]~3_combout\);

-- Location: LCCOMB_X47_Y17_N16
\i6|generate_enf:7:and1|Y~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|generate_enf:7:and1|Y~0_combout\ = (\i22|Y~0_combout\ & (\i21|Y[1]~1_combout\ & (\i21|Y[0]~5_combout\ & \i21|Y[2]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i22|Y~0_combout\,
	datab => \i21|Y[1]~1_combout\,
	datac => \i21|Y[0]~5_combout\,
	datad => \i21|Y[2]~3_combout\,
	combout => \i6|generate_enf:7:and1|Y~0_combout\);

-- Location: FF_X42_Y16_N5
\i6|R8|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F6|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F6|F1|B~q\);

-- Location: LCCOMB_X47_Y17_N14
\i6|generate_enf:4:and1|Y\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|generate_enf:4:and1|Y~combout\ = (\i22|Y~0_combout\ & (!\i21|Y[1]~1_combout\ & (!\i21|Y[0]~5_combout\ & \i21|Y[2]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i22|Y~0_combout\,
	datab => \i21|Y[1]~1_combout\,
	datac => \i21|Y[0]~5_combout\,
	datad => \i21|Y[2]~3_combout\,
	combout => \i6|generate_enf:4:and1|Y~combout\);

-- Location: FF_X45_Y17_N31
\i6|R5|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F6|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F6|F1|B~q\);

-- Location: LCCOMB_X47_Y17_N30
\i6|generate_enf:3:and1|Y\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|generate_enf:3:and1|Y~combout\ = (\i22|Y~0_combout\ & (!\i21|Y[2]~3_combout\ & (\i21|Y[0]~5_combout\ & \i21|Y[1]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i22|Y~0_combout\,
	datab => \i21|Y[2]~3_combout\,
	datac => \i21|Y[0]~5_combout\,
	datad => \i21|Y[1]~1_combout\,
	combout => \i6|generate_enf:3:and1|Y~combout\);

-- Location: FF_X45_Y16_N27
\i6|R4|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F6|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F6|F1|B~q\);

-- Location: LCCOMB_X47_Y17_N28
\i6|generate_enf:1:and1|Y\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|generate_enf:1:and1|Y~combout\ = (\i22|Y~0_combout\ & (!\i21|Y[1]~1_combout\ & (\i21|Y[0]~5_combout\ & !\i21|Y[2]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i22|Y~0_combout\,
	datab => \i21|Y[1]~1_combout\,
	datac => \i21|Y[0]~5_combout\,
	datad => \i21|Y[2]~3_combout\,
	combout => \i6|generate_enf:1:and1|Y~combout\);

-- Location: FF_X45_Y16_N13
\i6|R2|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F6|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F6|F1|B~q\);

-- Location: LCCOMB_X47_Y17_N4
\i6|generate_enf:5:and1|Y\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|generate_enf:5:and1|Y~combout\ = (\i22|Y~0_combout\ & (\i21|Y[2]~3_combout\ & (\i21|Y[0]~5_combout\ & !\i21|Y[1]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i22|Y~0_combout\,
	datab => \i21|Y[2]~3_combout\,
	datac => \i21|Y[0]~5_combout\,
	datad => \i21|Y[1]~1_combout\,
	combout => \i6|generate_enf:5:and1|Y~combout\);

-- Location: FF_X45_Y17_N21
\i6|R6|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F6|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F6|F1|B~q\);

-- Location: LCCOMB_X45_Y16_N12
\i6|mux1|Y[5]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[5]~25_combout\ = (\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\) # ((\i6|R6|F6|F1|B~q\)))) # (!\i6|mux1|Y[10]~2_combout\ & (!\i6|mux1|Y[10]~3_combout\ & (\i6|R2|F6|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F6|F1|B~q\,
	datad => \i6|R6|F6|F1|B~q\,
	combout => \i6|mux1|Y[5]~25_combout\);

-- Location: LCCOMB_X45_Y16_N26
\i6|mux1|Y[5]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[5]~26_combout\ = (\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[5]~25_combout\ & ((\i6|R4|F6|F1|B~q\))) # (!\i6|mux1|Y[5]~25_combout\ & (\i6|R5|F6|F1|B~q\)))) # (!\i6|mux1|Y[10]~3_combout\ & (((\i6|mux1|Y[5]~25_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R5|F6|F1|B~q\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R4|F6|F1|B~q\,
	datad => \i6|mux1|Y[5]~25_combout\,
	combout => \i6|mux1|Y[5]~26_combout\);

-- Location: LCCOMB_X42_Y16_N4
\i6|mux1|Y[5]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[5]~27_combout\ = (\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[10]~1_combout\) # ((\i6|R8|F6|F1|B~q\)))) # (!\i6|mux1|Y[10]~0_combout\ & (!\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[5]~26_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~0_combout\,
	datab => \i6|mux1|Y[10]~1_combout\,
	datac => \i6|R8|F6|F1|B~q\,
	datad => \i6|mux1|Y[5]~26_combout\,
	combout => \i6|mux1|Y[5]~27_combout\);

-- Location: LCCOMB_X47_Y17_N26
\i6|generate_enf:2:and1|Y\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|generate_enf:2:and1|Y~combout\ = (\i22|Y~0_combout\ & (\i21|Y[1]~1_combout\ & (!\i21|Y[0]~5_combout\ & !\i21|Y[2]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i22|Y~0_combout\,
	datab => \i21|Y[1]~1_combout\,
	datac => \i21|Y[0]~5_combout\,
	datad => \i21|Y[2]~3_combout\,
	combout => \i6|generate_enf:2:and1|Y~combout\);

-- Location: FF_X46_Y19_N27
\i6|R3|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F6|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F6|F1|B~q\);

-- Location: LCCOMB_X42_Y16_N12
\i6|mux1|Y[5]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[5]~28_combout\ = (\i6|mux1|Y[5]~27_combout\ & ((\i6|R7|F6|F1|B~q\) # ((!\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[5]~27_combout\ & (((\i6|mux1|Y[10]~1_combout\ & \i6|R3|F6|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F6|F1|B~q\,
	datab => \i6|mux1|Y[5]~27_combout\,
	datac => \i6|mux1|Y[10]~1_combout\,
	datad => \i6|R3|F6|F1|B~q\,
	combout => \i6|mux1|Y[5]~28_combout\);

-- Location: LCCOMB_X46_Y18_N6
\i6|mux1|Y[15]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[15]~8_combout\ = (\i5|instr_11_9_s\(2)) # ((\i5|instr_11_9_s\(1)) # (\i5|instr_11_9_s\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_11_9_s\(2),
	datab => \i5|instr_11_9_s\(1),
	datad => \i5|instr_11_9_s\(0),
	combout => \i6|mux1|Y[15]~8_combout\);

-- Location: CLKCTRL_G7
\i6|mux1|Y[15]~8clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \i6|mux1|Y[15]~8clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \i6|mux1|Y[15]~8clkctrl_outclk\);

-- Location: LCCOMB_X42_Y16_N18
\i6|mux1|Y[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(5) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[5]~28_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y[5]~28_combout\,
	datac => \i6|mux1|Y[15]~8clkctrl_outclk\,
	datad => \i6|mux1|Y\(5),
	combout => \i6|mux1|Y\(5));

-- Location: FF_X42_Y18_N25
\i7|D1_output_s[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(5),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(5));

-- Location: LCCOMB_X42_Y18_N24
\i12|Y[5]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[5]~30_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[12]~10_combout\) # ((\i7|D1_output_s\(5))))) # (!\i12|Y[12]~5_combout\ & (!\i12|Y[12]~10_combout\ & ((\i17|Y[5]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i12|Y[12]~10_combout\,
	datac => \i7|D1_output_s\(5),
	datad => \i17|Y[5]~5_combout\,
	combout => \i12|Y[5]~30_combout\);

-- Location: LCCOMB_X42_Y18_N26
\i12|Y[5]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[5]~31_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[5]~30_combout\ & ((\i18|mux_output_s\(5)))) # (!\i12|Y[5]~30_combout\ & (\i14|func_op\(7))))) # (!\i12|Y[12]~10_combout\ & (((\i12|Y[5]~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(7),
	datab => \i12|Y[12]~10_combout\,
	datac => \i18|mux_output_s\(5),
	datad => \i12|Y[5]~30_combout\,
	combout => \i12|Y[5]~31_combout\);

-- Location: LCCOMB_X42_Y18_N4
\i12|Y[5]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[5]~32_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a4\))) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i12|Y[5]~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i12|Y[5]~31_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a4\,
	combout => \i12|Y[5]~32_combout\);

-- Location: LCCOMB_X42_Y18_N6
\i12|Y[5]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[5]~33_combout\ = (\i12|Y[5]~32_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\,
	datac => \i12|Y[5]~32_combout\,
	combout => \i12|Y[5]~33_combout\);

-- Location: FF_X45_Y20_N23
\i6|R3|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F5|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F5|F1|B~q\);

-- Location: LCCOMB_X47_Y17_N22
\i6|mux2|Y[2]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~1_combout\ = (\i5|instr_8_0_s\(7) & ((\i5|instr_8_0_s\(8)))) # (!\i5|instr_8_0_s\(7) & (!\i5|instr_8_0_s\(6) & !\i5|instr_8_0_s\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i5|instr_8_0_s\(7),
	datac => \i5|instr_8_0_s\(6),
	datad => \i5|instr_8_0_s\(8),
	combout => \i6|mux2|Y[2]~1_combout\);

-- Location: LCCOMB_X46_Y17_N12
\i6|mux2|Y[2]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~3_combout\ = (\i5|instr_8_0_s\(6) & ((\i5|instr_8_0_s\(7)) # (\i5|instr_8_0_s\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_8_0_s\(6),
	datab => \i5|instr_8_0_s\(7),
	datad => \i5|instr_8_0_s\(8),
	combout => \i6|mux2|Y[2]~3_combout\);

-- Location: LCCOMB_X46_Y17_N18
\i6|mux2|Y[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~2_combout\ = (\i5|instr_8_0_s\(7)) # (!\i5|instr_8_0_s\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_8_0_s\(6),
	datac => \i5|instr_8_0_s\(7),
	combout => \i6|mux2|Y[2]~2_combout\);

-- Location: FF_X46_Y17_N21
\i6|R6|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F5|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F5|F1|B~q\);

-- Location: FF_X45_Y16_N9
\i6|R2|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F5|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F5|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N20
\i6|mux2|Y[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[4]~4_combout\ = (\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\) # ((\i6|R6|F5|F1|B~q\)))) # (!\i6|mux2|Y[2]~3_combout\ & (!\i6|mux2|Y[2]~2_combout\ & ((\i6|R2|F5|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~3_combout\,
	datab => \i6|mux2|Y[2]~2_combout\,
	datac => \i6|R6|F5|F1|B~q\,
	datad => \i6|R2|F5|F1|B~q\,
	combout => \i6|mux2|Y[4]~4_combout\);

-- Location: FF_X45_Y16_N7
\i6|R4|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F5|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F5|F1|B~q\);

-- Location: FF_X46_Y17_N15
\i6|R5|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F5|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F5|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N14
\i6|mux2|Y[4]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[4]~5_combout\ = (\i6|mux2|Y[4]~4_combout\ & ((\i6|R4|F5|F1|B~q\) # ((!\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[4]~4_combout\ & (((\i6|R5|F5|F1|B~q\ & \i6|mux2|Y[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[4]~4_combout\,
	datab => \i6|R4|F5|F1|B~q\,
	datac => \i6|R5|F5|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[4]~5_combout\);

-- Location: FF_X46_Y20_N7
\i6|R8|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F5|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F5|F1|B~q\);

-- Location: LCCOMB_X47_Y17_N8
\i6|mux2|Y[2]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~0_combout\ = (\i5|instr_8_0_s\(7) & !\i5|instr_8_0_s\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i5|instr_8_0_s\(7),
	datad => \i5|instr_8_0_s\(6),
	combout => \i6|mux2|Y[2]~0_combout\);

-- Location: LCCOMB_X46_Y20_N6
\i6|mux2|Y[4]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[4]~6_combout\ = (\i6|mux2|Y[2]~1_combout\ & (((\i6|R8|F5|F1|B~q\) # (\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[2]~1_combout\ & (\i6|mux2|Y[4]~5_combout\ & ((!\i6|mux2|Y[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~1_combout\,
	datab => \i6|mux2|Y[4]~5_combout\,
	datac => \i6|R8|F5|F1|B~q\,
	datad => \i6|mux2|Y[2]~0_combout\,
	combout => \i6|mux2|Y[4]~6_combout\);

-- Location: LCCOMB_X46_Y20_N2
\i6|mux2|Y[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[4]~7_combout\ = (\i6|mux2|Y[4]~6_combout\ & ((\i6|R7|F5|F1|B~q\) # ((!\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[4]~6_combout\ & (((\i6|R3|F5|F1|B~q\ & \i6|mux2|Y[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F5|F1|B~q\,
	datab => \i6|R3|F5|F1|B~q\,
	datac => \i6|mux2|Y[4]~6_combout\,
	datad => \i6|mux2|Y[2]~0_combout\,
	combout => \i6|mux2|Y[4]~7_combout\);

-- Location: LCCOMB_X46_Y20_N26
\i6|mux2|Y[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(4) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[4]~7_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(4),
	datac => \i6|mux2|Y[4]~7_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(4));

-- Location: LCCOMB_X46_Y20_N18
\i7|D2_output_s[4]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[4]~feeder_combout\ = \i6|mux2|Y\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(4),
	combout => \i7|D2_output_s[4]~feeder_combout\);

-- Location: FF_X46_Y20_N19
\i7|D2_output_s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[4]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(4));

-- Location: LCCOMB_X42_Y19_N30
\i13|Y[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[4]~7_combout\ = (\i13|Y[9]~6_combout\ & (((\i13|Y[9]~5_combout\) # (\i17|Y[4]~0_combout\)))) # (!\i13|Y[9]~6_combout\ & (\i7|D2_output_s\(4) & (!\i13|Y[9]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(4),
	datab => \i13|Y[9]~6_combout\,
	datac => \i13|Y[9]~5_combout\,
	datad => \i17|Y[4]~0_combout\,
	combout => \i13|Y[4]~7_combout\);

-- Location: LCCOMB_X42_Y19_N4
\i13|Y[4]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[4]~8_combout\ = (\i13|Y[9]~5_combout\ & ((\i13|Y[4]~7_combout\ & ((\i14|func_op\(6)))) # (!\i13|Y[4]~7_combout\ & (\i18|mux_output_s\(4))))) # (!\i13|Y[9]~5_combout\ & (((\i13|Y[4]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|mux_output_s\(4),
	datab => \i13|Y[9]~5_combout\,
	datac => \i13|Y[4]~7_combout\,
	datad => \i14|func_op\(6),
	combout => \i13|Y[4]~8_combout\);

-- Location: LCCOMB_X42_Y19_N14
\i13|Y[4]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[4]~9_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & (((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\)))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & 
-- ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i13|Y[4]~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\,
	datac => \i13|Y[4]~8_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i13|Y[4]~9_combout\);

-- Location: LCCOMB_X41_Y17_N4
\i16|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux3~0_combout\ = (!\i15|ALU_output_s\(2) & (!\i15|ALU_output_s\(0) & !\i15|ALU_output_s\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i15|ALU_output_s\(2),
	datac => \i15|ALU_output_s\(0),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux3~0_combout\);

-- Location: LCCOMB_X41_Y18_N16
\i16|mem_out[3]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[3]~13_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|Mux3~0_combout\))) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|mem_out[3]~13_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|mem_out[3]~13_combout\,
	datac => \i16|Mux3~0_combout\,
	datad => \i16|LessThan0~3clkctrl_outclk\,
	combout => \i16|mem_out[3]~13_combout\);

-- Location: LCCOMB_X41_Y18_N26
\i16|mem_out[3]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[3]~14_combout\ = (\i16|LessThan0~3_combout\ & (\i16|Mux3~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[3]~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux3~0_combout\,
	datac => \i16|LessThan0~3_combout\,
	datad => \i16|mem_out[3]~13_combout\,
	combout => \i16|mem_out[3]~14_combout\);

-- Location: LCCOMB_X41_Y18_N0
\i17|Y[3]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[3]~1_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(3))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[3]~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(3),
	datab => \i15|sel_lines_s\(11),
	datad => \i16|mem_out[3]~14_combout\,
	combout => \i17|Y[3]~1_combout\);

-- Location: FF_X41_Y18_N1
\i18|mux_output_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i17|Y[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(3));

-- Location: LCCOMB_X44_Y19_N8
\i6|R8|F4|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F4|F1|B~0_combout\ = (\i18|mux_output_s\(3) & !\Reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i18|mux_output_s\(3),
	datad => \Reset~input_o\,
	combout => \i6|R8|F4|F1|B~0_combout\);

-- Location: FF_X43_Y21_N27
\i6|R3|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F4|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F4|F1|B~q\);

-- Location: FF_X46_Y16_N3
\i6|R4|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F4|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F4|F1|B~q\);

-- Location: FF_X46_Y17_N29
\i6|R5|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F4|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F4|F1|B~q\);

-- Location: FF_X46_Y16_N29
\i6|R2|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F4|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F4|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N28
\i6|mux2|Y[3]~66\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[3]~66_combout\ = (\i6|mux2|Y[2]~3_combout\ & (\i6|mux2|Y[2]~2_combout\)) # (!\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\ & (\i6|R5|F4|F1|B~q\)) # (!\i6|mux2|Y[2]~2_combout\ & ((\i6|R2|F4|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~3_combout\,
	datab => \i6|mux2|Y[2]~2_combout\,
	datac => \i6|R5|F4|F1|B~q\,
	datad => \i6|R2|F4|F1|B~q\,
	combout => \i6|mux2|Y[3]~66_combout\);

-- Location: FF_X46_Y17_N7
\i6|R6|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F4|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F4|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N6
\i6|mux2|Y[3]~67\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[3]~67_combout\ = (\i6|mux2|Y[3]~66_combout\ & ((\i6|R4|F4|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[3]~66_combout\ & (((\i6|R6|F4|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F4|F1|B~q\,
	datab => \i6|mux2|Y[3]~66_combout\,
	datac => \i6|R6|F4|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[3]~67_combout\);

-- Location: LCCOMB_X43_Y21_N26
\i6|mux2|Y[3]~68\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[3]~68_combout\ = (\i6|mux2|Y[2]~1_combout\ & (\i6|mux2|Y[2]~0_combout\)) # (!\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[2]~0_combout\ & (\i6|R3|F4|F1|B~q\)) # (!\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[3]~67_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~1_combout\,
	datab => \i6|mux2|Y[2]~0_combout\,
	datac => \i6|R3|F4|F1|B~q\,
	datad => \i6|mux2|Y[3]~67_combout\,
	combout => \i6|mux2|Y[3]~68_combout\);

-- Location: LCCOMB_X44_Y17_N0
\i6|R7|F4|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R7|F4|F1|B~feeder_combout\ = \i6|R8|F4|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F4|F1|B~0_combout\,
	combout => \i6|R7|F4|F1|B~feeder_combout\);

-- Location: FF_X44_Y17_N1
\i6|R7|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R7|F4|F1|B~feeder_combout\,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F4|F1|B~q\);

-- Location: FF_X44_Y19_N15
\i6|R8|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F4|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F4|F1|B~q\);

-- Location: LCCOMB_X43_Y21_N8
\i6|mux2|Y[3]~69\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[3]~69_combout\ = (\i6|mux2|Y[3]~68_combout\ & ((\i6|R7|F4|F1|B~q\) # ((!\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[3]~68_combout\ & (((\i6|R8|F4|F1|B~q\ & \i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[3]~68_combout\,
	datab => \i6|R7|F4|F1|B~q\,
	datac => \i6|R8|F4|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[3]~69_combout\);

-- Location: LCCOMB_X43_Y21_N20
\i6|mux2|Y[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(3) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[3]~69_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y\(3),
	datac => \i6|mux2|Y[3]~69_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(3));

-- Location: FF_X43_Y21_N1
\i7|D2_output_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux2|Y\(3),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(3));

-- Location: LCCOMB_X43_Y21_N0
\i13|Y[3]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[3]~10_combout\ = (\i13|Y[9]~6_combout\ & (((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & ((\i13|Y[9]~5_combout\ & (\i18|mux_output_s\(3))) # (!\i13|Y[9]~5_combout\ & ((\i7|D2_output_s\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i18|mux_output_s\(3),
	datac => \i7|D2_output_s\(3),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[3]~10_combout\);

-- Location: LCCOMB_X43_Y21_N18
\i13|Y[3]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[3]~11_combout\ = (\i13|Y[9]~6_combout\ & ((\i13|Y[3]~10_combout\ & ((\i14|func_op\(5)))) # (!\i13|Y[3]~10_combout\ & (\i17|Y[3]~1_combout\)))) # (!\i13|Y[9]~6_combout\ & (((\i13|Y[3]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i17|Y[3]~1_combout\,
	datac => \i14|func_op\(5),
	datad => \i13|Y[3]~10_combout\,
	combout => \i13|Y[3]~11_combout\);

-- Location: LCCOMB_X43_Y21_N4
\i13|Y[3]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[3]~12_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & (((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\)))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & 
-- ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i13|Y[3]~11_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111101001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i13|Y[3]~11_combout\,
	combout => \i13|Y[3]~12_combout\);

-- Location: LCCOMB_X46_Y16_N28
\i6|mux1|Y[3]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[3]~9_combout\ = (\i6|mux1|Y[10]~3_combout\ & (((\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[10]~2_combout\ & (\i6|R6|F4|F1|B~q\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|R2|F4|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F4|F1|B~q\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F4|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[3]~9_combout\);

-- Location: LCCOMB_X46_Y16_N2
\i6|mux1|Y[3]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[3]~10_combout\ = (\i6|mux1|Y[3]~9_combout\ & (((\i6|R4|F4|F1|B~q\) # (!\i6|mux1|Y[10]~3_combout\)))) # (!\i6|mux1|Y[3]~9_combout\ & (\i6|R5|F4|F1|B~q\ & ((\i6|mux1|Y[10]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[3]~9_combout\,
	datab => \i6|R5|F4|F1|B~q\,
	datac => \i6|R4|F4|F1|B~q\,
	datad => \i6|mux1|Y[10]~3_combout\,
	combout => \i6|mux1|Y[3]~10_combout\);

-- Location: LCCOMB_X44_Y19_N14
\i6|mux1|Y[3]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[3]~11_combout\ = (\i6|mux1|Y[10]~0_combout\ & (((\i6|R8|F4|F1|B~q\) # (\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[10]~0_combout\ & (\i6|mux1|Y[3]~10_combout\ & ((!\i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~0_combout\,
	datab => \i6|mux1|Y[3]~10_combout\,
	datac => \i6|R8|F4|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[3]~11_combout\);

-- Location: LCCOMB_X44_Y19_N12
\i6|mux1|Y[3]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[3]~12_combout\ = (\i6|mux1|Y[3]~11_combout\ & (((\i6|R7|F4|F1|B~q\) # (!\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[3]~11_combout\ & (\i6|R3|F4|F1|B~q\ & ((\i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R3|F4|F1|B~q\,
	datab => \i6|mux1|Y[3]~11_combout\,
	datac => \i6|R7|F4|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[3]~12_combout\);

-- Location: LCCOMB_X44_Y19_N30
\i6|mux1|Y[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(3) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[3]~12_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[3]~12_combout\,
	datac => \i6|mux1|Y\(3),
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(3));

-- Location: FF_X44_Y19_N21
\i7|D1_output_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(3),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(3));

-- Location: LCCOMB_X44_Y19_N20
\i12|Y[3]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[3]~15_combout\ = (\i12|Y[12]~10_combout\ & (\i12|Y[12]~5_combout\)) # (!\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\ & (\i7|D1_output_s\(3))) # (!\i12|Y[12]~5_combout\ & ((\i17|Y[3]~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[12]~5_combout\,
	datac => \i7|D1_output_s\(3),
	datad => \i17|Y[3]~1_combout\,
	combout => \i12|Y[3]~15_combout\);

-- Location: LCCOMB_X44_Y19_N28
\i12|Y[3]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[3]~16_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[3]~15_combout\ & (\i18|mux_output_s\(3))) # (!\i12|Y[3]~15_combout\ & ((\i14|func_op\(5)))))) # (!\i12|Y[12]~10_combout\ & (((\i12|Y[3]~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i18|mux_output_s\(3),
	datac => \i14|func_op\(5),
	datad => \i12|Y[3]~15_combout\,
	combout => \i12|Y[3]~16_combout\);

-- Location: LCCOMB_X44_Y19_N2
\i12|Y[3]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[3]~17_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a2\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[3]~16_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a2\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datad => \i12|Y[3]~16_combout\,
	combout => \i12|Y[3]~17_combout\);

-- Location: LCCOMB_X44_Y19_N0
\i12|Y[3]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[3]~18_combout\ = (\i12|Y[3]~17_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datad => \i12|Y[3]~17_combout\,
	combout => \i12|Y[3]~18_combout\);

-- Location: LCCOMB_X41_Y17_N12
\i16|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux1~0_combout\ = (\i15|ALU_output_s\(1) & (((!\i15|ALU_output_s\(0))))) # (!\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(3)) # ((\i15|ALU_output_s\(2) & \i15|ALU_output_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|ALU_output_s\(2),
	datac => \i15|ALU_output_s\(0),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux1~0_combout\);

-- Location: LCCOMB_X41_Y17_N0
\i16|mem_out[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[1]~1_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (!\i16|Mux1~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[1]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux1~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[1]~1_combout\,
	combout => \i16|mem_out[1]~1_combout\);

-- Location: LCCOMB_X44_Y18_N4
\i16|mem_out[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[1]~2_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux1~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[1]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~3_combout\,
	datac => \i16|Mux1~0_combout\,
	datad => \i16|mem_out[1]~1_combout\,
	combout => \i16|mem_out[1]~2_combout\);

-- Location: LCCOMB_X44_Y18_N2
\i17|Y[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[1]~3_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(1))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[1]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|sel_lines_s\(11),
	datad => \i16|mem_out[1]~2_combout\,
	combout => \i17|Y[1]~3_combout\);

-- Location: FF_X44_Y18_N3
\i18|mux_output_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i17|Y[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(1));

-- Location: LCCOMB_X44_Y17_N12
\i6|R8|F2|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F2|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Reset~input_o\,
	datad => \i18|mux_output_s\(1),
	combout => \i6|R8|F2|F1|B~0_combout\);

-- Location: LCCOMB_X44_Y17_N28
\i6|R7|F2|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R7|F2|F1|B~feeder_combout\ = \i6|R8|F2|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F2|F1|B~0_combout\,
	combout => \i6|R7|F2|F1|B~feeder_combout\);

-- Location: FF_X44_Y17_N29
\i6|R7|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R7|F2|F1|B~feeder_combout\,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F2|F1|B~q\);

-- Location: FF_X44_Y16_N7
\i6|R8|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F2|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F2|F1|B~q\);

-- Location: FF_X44_Y16_N21
\i6|R3|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F2|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F2|F1|B~q\);

-- Location: FF_X46_Y16_N15
\i6|R4|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F2|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F2|F1|B~q\);

-- Location: FF_X46_Y17_N13
\i6|R6|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F2|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F2|F1|B~q\);

-- Location: FF_X46_Y16_N17
\i6|R2|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F2|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F2|F1|B~q\);

-- Location: FF_X45_Y17_N13
\i6|R5|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F2|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F2|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N12
\i6|mux2|Y[1]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[1]~58_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\ & ((\i6|R5|F2|F1|B~q\))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|R2|F2|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F2|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R5|F2|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[1]~58_combout\);

-- Location: LCCOMB_X45_Y17_N10
\i6|mux2|Y[1]~59\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[1]~59_combout\ = (\i6|mux2|Y[1]~58_combout\ & ((\i6|R4|F2|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[1]~58_combout\ & (((\i6|R6|F2|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F2|F1|B~q\,
	datab => \i6|R6|F2|F1|B~q\,
	datac => \i6|mux2|Y[1]~58_combout\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[1]~59_combout\);

-- Location: LCCOMB_X44_Y16_N20
\i6|mux2|Y[1]~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[1]~60_combout\ = (\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~1_combout\) # ((\i6|R3|F2|F1|B~q\)))) # (!\i6|mux2|Y[2]~0_combout\ & (!\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[1]~59_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|R3|F2|F1|B~q\,
	datad => \i6|mux2|Y[1]~59_combout\,
	combout => \i6|mux2|Y[1]~60_combout\);

-- Location: LCCOMB_X44_Y16_N30
\i6|mux2|Y[1]~61\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[1]~61_combout\ = (\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[1]~60_combout\ & (\i6|R7|F2|F1|B~q\)) # (!\i6|mux2|Y[1]~60_combout\ & ((\i6|R8|F2|F1|B~q\))))) # (!\i6|mux2|Y[2]~1_combout\ & (((\i6|mux2|Y[1]~60_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F2|F1|B~q\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|R8|F2|F1|B~q\,
	datad => \i6|mux2|Y[1]~60_combout\,
	combout => \i6|mux2|Y[1]~61_combout\);

-- Location: LCCOMB_X44_Y16_N16
\i6|mux2|Y[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(1) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[1]~61_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(1),
	datab => \i6|mux2|Y[1]~61_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(1));

-- Location: FF_X44_Y18_N7
\i7|D2_output_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux2|Y\(1),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(1));

-- Location: LCCOMB_X44_Y18_N6
\i13|Y[1]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[1]~16_combout\ = (\i13|Y[9]~6_combout\ & (((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & ((\i13|Y[9]~5_combout\ & (\i18|mux_output_s\(1))) # (!\i13|Y[9]~5_combout\ & ((\i7|D2_output_s\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i18|mux_output_s\(1),
	datac => \i7|D2_output_s\(1),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[1]~16_combout\);

-- Location: LCCOMB_X44_Y18_N18
\i13|Y[1]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[1]~17_combout\ = (\i13|Y[9]~6_combout\ & ((\i13|Y[1]~16_combout\ & (\i14|func_op\(3))) # (!\i13|Y[1]~16_combout\ & ((\i17|Y[1]~3_combout\))))) # (!\i13|Y[9]~6_combout\ & (((\i13|Y[1]~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(3),
	datab => \i17|Y[1]~3_combout\,
	datac => \i13|Y[9]~6_combout\,
	datad => \i13|Y[1]~16_combout\,
	combout => \i13|Y[1]~17_combout\);

-- Location: LCCOMB_X44_Y18_N16
\i13|Y[1]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[1]~18_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & 
-- ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i13|Y[1]~17_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\,
	datad => \i13|Y[1]~17_combout\,
	combout => \i13|Y[1]~18_combout\);

-- Location: LCCOMB_X47_Y22_N20
\i12|Y[0]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[0]~26_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & 
-- (((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a9\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a9\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	combout => \i12|Y[0]~26_combout\);

-- Location: LCCOMB_X41_Y18_N20
\i16|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux0~0_combout\ = (\i15|ALU_output_s\(0)) # ((\i15|ALU_output_s\(1) & (!\i15|ALU_output_s\(2))) # (!\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(2)) # (\i15|ALU_output_s\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(0),
	datab => \i15|ALU_output_s\(1),
	datac => \i15|ALU_output_s\(2),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux0~0_combout\);

-- Location: LCCOMB_X41_Y18_N28
\i16|mem_out[0]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[0]~5_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (!\i16|Mux0~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[0]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|Mux0~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[0]~5_combout\,
	combout => \i16|mem_out[0]~5_combout\);

-- Location: LCCOMB_X41_Y18_N18
\i16|mem_out[0]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[0]~6_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux0~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[0]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|Mux0~0_combout\,
	datab => \i16|LessThan0~3_combout\,
	datad => \i16|mem_out[0]~5_combout\,
	combout => \i16|mem_out[0]~6_combout\);

-- Location: LCCOMB_X42_Y18_N12
\i17|Y[0]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[0]~4_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(0))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[0]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(0),
	datab => \i15|sel_lines_s\(11),
	datad => \i16|mem_out[0]~6_combout\,
	combout => \i17|Y[0]~4_combout\);

-- Location: FF_X42_Y18_N13
\i18|mux_output_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i17|Y[0]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(0));

-- Location: LCCOMB_X43_Y17_N2
\i6|R8|F1|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F1|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Reset~input_o\,
	datac => \i18|mux_output_s\(0),
	combout => \i6|R8|F1|F1|B~0_combout\);

-- Location: FF_X44_Y16_N13
\i6|R3|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F1|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F1|F1|B~q\);

-- Location: FF_X45_Y17_N3
\i6|R6|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F1|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F1|F1|B~q\);

-- Location: FF_X45_Y16_N1
\i6|R2|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F1|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F1|F1|B~q\);

-- Location: FF_X45_Y17_N9
\i6|R5|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F1|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F1|F1|B~q\);

-- Location: LCCOMB_X45_Y16_N0
\i6|mux1|Y[0]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[0]~21_combout\ = (\i6|mux1|Y[10]~2_combout\ & (\i6|mux1|Y[10]~3_combout\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\ & ((\i6|R5|F1|F1|B~q\))) # (!\i6|mux1|Y[10]~3_combout\ & (\i6|R2|F1|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F1|F1|B~q\,
	datad => \i6|R5|F1|F1|B~q\,
	combout => \i6|mux1|Y[0]~21_combout\);

-- Location: FF_X45_Y16_N3
\i6|R4|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F1|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F1|F1|B~q\);

-- Location: LCCOMB_X45_Y16_N2
\i6|mux1|Y[0]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[0]~22_combout\ = (\i6|mux1|Y[0]~21_combout\ & (((\i6|R4|F1|F1|B~q\) # (!\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[0]~21_combout\ & (\i6|R6|F1|F1|B~q\ & ((\i6|mux1|Y[10]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F1|F1|B~q\,
	datab => \i6|mux1|Y[0]~21_combout\,
	datac => \i6|R4|F1|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[0]~22_combout\);

-- Location: LCCOMB_X44_Y16_N12
\i6|mux1|Y[0]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[0]~23_combout\ = (\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[10]~0_combout\) # ((\i6|R3|F1|F1|B~q\)))) # (!\i6|mux1|Y[10]~1_combout\ & (!\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[0]~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|mux1|Y[10]~0_combout\,
	datac => \i6|R3|F1|F1|B~q\,
	datad => \i6|mux1|Y[0]~22_combout\,
	combout => \i6|mux1|Y[0]~23_combout\);

-- Location: FF_X44_Y16_N23
\i6|R8|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F1|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F1|F1|B~q\);

-- Location: FF_X44_Y17_N31
\i6|R7|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F1|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F1|F1|B~q\);

-- Location: LCCOMB_X44_Y16_N2
\i6|mux1|Y[0]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[0]~24_combout\ = (\i6|mux1|Y[0]~23_combout\ & (((\i6|R7|F1|F1|B~q\) # (!\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[0]~23_combout\ & (\i6|R8|F1|F1|B~q\ & ((\i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[0]~23_combout\,
	datab => \i6|R8|F1|F1|B~q\,
	datac => \i6|R7|F1|F1|B~q\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[0]~24_combout\);

-- Location: LCCOMB_X44_Y16_N18
\i6|mux1|Y[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(0) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[0]~24_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y\(0),
	datac => \i6|mux1|Y[0]~24_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(0));

-- Location: FF_X43_Y22_N25
\i7|D1_output_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(0),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(0));

-- Location: LCCOMB_X43_Y22_N18
\i12|Y[0]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[0]~27_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\) # ((\i14|func_op\(2))))) # (!\i12|Y[12]~10_combout\ & (!\i12|Y[12]~5_combout\ & (\i17|Y[0]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[12]~5_combout\,
	datac => \i17|Y[0]~4_combout\,
	datad => \i14|func_op\(2),
	combout => \i12|Y[0]~27_combout\);

-- Location: LCCOMB_X43_Y22_N24
\i12|Y[0]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[0]~28_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[0]~27_combout\ & (\i18|mux_output_s\(0))) # (!\i12|Y[0]~27_combout\ & ((\i7|D1_output_s\(0)))))) # (!\i12|Y[12]~5_combout\ & (((\i12|Y[0]~27_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|mux_output_s\(0),
	datab => \i12|Y[12]~5_combout\,
	datac => \i7|D1_output_s\(0),
	datad => \i12|Y[0]~27_combout\,
	combout => \i12|Y[0]~28_combout\);

-- Location: LCCOMB_X43_Y22_N26
\i12|Y[0]~68\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[0]~68_combout\ = (\i12|Y[0]~26_combout\) # ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i12|Y[0]~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datac => \i12|Y[0]~26_combout\,
	datad => \i12|Y[0]~28_combout\,
	combout => \i12|Y[0]~68_combout\);

-- Location: LCCOMB_X40_Y21_N0
\i14|Add1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~0_combout\ = (\i13|Y[0]~21_combout\ & (\i12|Y[0]~68_combout\ & VCC)) # (!\i13|Y[0]~21_combout\ & (\i12|Y[0]~68_combout\ $ (VCC)))
-- \i14|Add1~1\ = CARRY((!\i13|Y[0]~21_combout\ & \i12|Y[0]~68_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[0]~21_combout\,
	datab => \i12|Y[0]~68_combout\,
	datad => VCC,
	combout => \i14|Add1~0_combout\,
	cout => \i14|Add1~1\);

-- Location: LCCOMB_X40_Y21_N2
\i14|Add1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~2_combout\ = (\i12|Y[1]~67_combout\ & ((\i13|Y[1]~18_combout\ & (!\i14|Add1~1\)) # (!\i13|Y[1]~18_combout\ & (\i14|Add1~1\ & VCC)))) # (!\i12|Y[1]~67_combout\ & ((\i13|Y[1]~18_combout\ & ((\i14|Add1~1\) # (GND))) # (!\i13|Y[1]~18_combout\ & 
-- (!\i14|Add1~1\))))
-- \i14|Add1~3\ = CARRY((\i12|Y[1]~67_combout\ & (\i13|Y[1]~18_combout\ & !\i14|Add1~1\)) # (!\i12|Y[1]~67_combout\ & ((\i13|Y[1]~18_combout\) # (!\i14|Add1~1\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[1]~67_combout\,
	datab => \i13|Y[1]~18_combout\,
	datad => VCC,
	cin => \i14|Add1~1\,
	combout => \i14|Add1~2_combout\,
	cout => \i14|Add1~3\);

-- Location: LCCOMB_X40_Y21_N4
\i14|Add1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~4_combout\ = ((\i13|Y[2]~15_combout\ $ (\i12|Y[2]~22_combout\ $ (\i14|Add1~3\)))) # (GND)
-- \i14|Add1~5\ = CARRY((\i13|Y[2]~15_combout\ & (\i12|Y[2]~22_combout\ & !\i14|Add1~3\)) # (!\i13|Y[2]~15_combout\ & ((\i12|Y[2]~22_combout\) # (!\i14|Add1~3\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[2]~15_combout\,
	datab => \i12|Y[2]~22_combout\,
	datad => VCC,
	cin => \i14|Add1~3\,
	combout => \i14|Add1~4_combout\,
	cout => \i14|Add1~5\);

-- Location: LCCOMB_X40_Y21_N6
\i14|Add1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~6_combout\ = (\i13|Y[3]~12_combout\ & ((\i12|Y[3]~18_combout\ & (!\i14|Add1~5\)) # (!\i12|Y[3]~18_combout\ & ((\i14|Add1~5\) # (GND))))) # (!\i13|Y[3]~12_combout\ & ((\i12|Y[3]~18_combout\ & (\i14|Add1~5\ & VCC)) # (!\i12|Y[3]~18_combout\ & 
-- (!\i14|Add1~5\))))
-- \i14|Add1~7\ = CARRY((\i13|Y[3]~12_combout\ & ((!\i14|Add1~5\) # (!\i12|Y[3]~18_combout\))) # (!\i13|Y[3]~12_combout\ & (!\i12|Y[3]~18_combout\ & !\i14|Add1~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[3]~12_combout\,
	datab => \i12|Y[3]~18_combout\,
	datad => VCC,
	cin => \i14|Add1~5\,
	combout => \i14|Add1~6_combout\,
	cout => \i14|Add1~7\);

-- Location: LCCOMB_X40_Y21_N8
\i14|Add1~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~8_combout\ = ((\i12|Y[4]~14_combout\ $ (\i13|Y[4]~9_combout\ $ (\i14|Add1~7\)))) # (GND)
-- \i14|Add1~9\ = CARRY((\i12|Y[4]~14_combout\ & ((!\i14|Add1~7\) # (!\i13|Y[4]~9_combout\))) # (!\i12|Y[4]~14_combout\ & (!\i13|Y[4]~9_combout\ & !\i14|Add1~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[4]~14_combout\,
	datab => \i13|Y[4]~9_combout\,
	datad => VCC,
	cin => \i14|Add1~7\,
	combout => \i14|Add1~8_combout\,
	cout => \i14|Add1~9\);

-- Location: LCCOMB_X39_Y19_N22
\i14|func_op[4]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~3_combout\ = (\i7|opcode_s\(2)) # ((\i14|func_op[4]~2_combout\) # (\i7|opcode_s\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(2),
	datac => \i14|func_op[4]~2_combout\,
	datad => \i7|opcode_s\(3),
	combout => \i14|func_op[4]~3_combout\);

-- Location: LCCOMB_X39_Y19_N10
\i14|func_op[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~4_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & !\i7|opcode_s\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datac => \i7|opcode_s\(1),
	combout => \i14|func_op[4]~4_combout\);

-- Location: LCCOMB_X40_Y19_N8
\i15|ALU_output_s[14]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|ALU_output_s[14]~feeder_combout\ = \i14|func_op\(16)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(16),
	combout => \i15|ALU_output_s[14]~feeder_combout\);

-- Location: FF_X40_Y19_N9
\i15|ALU_output_s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i15|ALU_output_s[14]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(14));

-- Location: LCCOMB_X41_Y18_N4
\i16|Mux14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux14~0_combout\ = (!\i15|ALU_output_s\(3) & (\i15|ALU_output_s\(0) $ (((!\i15|ALU_output_s\(1) & \i15|ALU_output_s\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(0),
	datab => \i15|ALU_output_s\(1),
	datac => \i15|ALU_output_s\(2),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux14~0_combout\);

-- Location: LCCOMB_X41_Y18_N10
\i16|mem_out[14]~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[14]~57_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|Mux14~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[14]~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|Mux14~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[14]~57_combout\,
	combout => \i16|mem_out[14]~57_combout\);

-- Location: LCCOMB_X41_Y18_N8
\i16|mem_out[14]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[14]~58_combout\ = (\i16|LessThan0~3_combout\ & (\i16|Mux14~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[14]~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~3_combout\,
	datac => \i16|Mux14~0_combout\,
	datad => \i16|mem_out[14]~57_combout\,
	combout => \i16|mem_out[14]~58_combout\);

-- Location: LCCOMB_X40_Y19_N18
\i17|Y[14]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[14]~14_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(14))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[14]~58_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i15|ALU_output_s\(14),
	datac => \i16|mem_out[14]~58_combout\,
	datad => \i15|sel_lines_s\(11),
	combout => \i17|Y[14]~14_combout\);

-- Location: FF_X40_Y19_N3
\i18|mux_output_s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[14]~14_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(14));

-- Location: LCCOMB_X44_Y17_N16
\i6|R8|F15|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F15|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(14))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Reset~input_o\,
	datad => \i18|mux_output_s\(14),
	combout => \i6|R8|F15|F1|B~0_combout\);

-- Location: LCCOMB_X41_Y19_N20
\i6|R7|F15|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R7|F15|F1|B~feeder_combout\ = \i6|R8|F15|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F15|F1|B~0_combout\,
	combout => \i6|R7|F15|F1|B~feeder_combout\);

-- Location: FF_X41_Y19_N21
\i6|R7|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R7|F15|F1|B~feeder_combout\,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F15|F1|B~q\);

-- Location: FF_X45_Y16_N17
\i6|R2|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F15|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F15|F1|B~q\);

-- Location: FF_X45_Y17_N7
\i6|R5|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F15|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F15|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N6
\i6|mux2|Y[14]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[14]~46_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\ & ((\i6|R5|F15|F1|B~q\))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|R2|F15|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F15|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R5|F15|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[14]~46_combout\);

-- Location: FF_X45_Y16_N19
\i6|R4|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F15|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F15|F1|B~q\);

-- Location: FF_X45_Y17_N17
\i6|R6|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F15|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F15|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N16
\i6|mux2|Y[14]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[14]~47_combout\ = (\i6|mux2|Y[14]~46_combout\ & ((\i6|R4|F15|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[14]~46_combout\ & (((\i6|R6|F15|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[14]~46_combout\,
	datab => \i6|R4|F15|F1|B~q\,
	datac => \i6|R6|F15|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[14]~47_combout\);

-- Location: FF_X44_Y17_N23
\i6|R3|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F15|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F15|F1|B~q\);

-- Location: LCCOMB_X44_Y17_N22
\i6|mux2|Y[14]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[14]~48_combout\ = (\i6|mux2|Y[2]~0_combout\ & (((\i6|R3|F15|F1|B~q\) # (\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[2]~0_combout\ & (\i6|mux2|Y[14]~47_combout\ & ((!\i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[14]~47_combout\,
	datab => \i6|mux2|Y[2]~0_combout\,
	datac => \i6|R3|F15|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[14]~48_combout\);

-- Location: FF_X44_Y19_N19
\i6|R8|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F15|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F15|F1|B~q\);

-- Location: LCCOMB_X44_Y19_N26
\i6|mux2|Y[14]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[14]~49_combout\ = (\i6|mux2|Y[14]~48_combout\ & ((\i6|R7|F15|F1|B~q\) # ((!\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[14]~48_combout\ & (((\i6|mux2|Y[2]~1_combout\ & \i6|R8|F15|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F15|F1|B~q\,
	datab => \i6|mux2|Y[14]~48_combout\,
	datac => \i6|mux2|Y[2]~1_combout\,
	datad => \i6|R8|F15|F1|B~q\,
	combout => \i6|mux2|Y[14]~49_combout\);

-- Location: LCCOMB_X44_Y19_N10
\i6|mux2|Y[14]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(14) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y[14]~49_combout\)) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[14]~49_combout\,
	datac => \i6|mux2|Y\(14),
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(14));

-- Location: FF_X44_Y19_N9
\i7|D2_output_s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux2|Y\(14),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(14));

-- Location: LCCOMB_X42_Y21_N18
\i13|Y[14]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[14]~49_combout\ = (\i13|Y[9]~5_combout\ & (\i13|Y[9]~6_combout\)) # (!\i13|Y[9]~5_combout\ & ((\i13|Y[9]~6_combout\ & ((\i17|Y[14]~14_combout\))) # (!\i13|Y[9]~6_combout\ & (\i7|D2_output_s\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~5_combout\,
	datab => \i13|Y[9]~6_combout\,
	datac => \i7|D2_output_s\(14),
	datad => \i17|Y[14]~14_combout\,
	combout => \i13|Y[14]~49_combout\);

-- Location: LCCOMB_X42_Y21_N12
\i13|Y[14]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[14]~50_combout\ = (\i13|Y[9]~5_combout\ & ((\i13|Y[14]~49_combout\ & ((\i14|func_op\(16)))) # (!\i13|Y[14]~49_combout\ & (\i18|mux_output_s\(14))))) # (!\i13|Y[9]~5_combout\ & (\i13|Y[14]~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~5_combout\,
	datab => \i13|Y[14]~49_combout\,
	datac => \i18|mux_output_s\(14),
	datad => \i14|func_op\(16),
	combout => \i13|Y[14]~50_combout\);

-- Location: LCCOMB_X41_Y21_N14
\i13|Y[14]~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[14]~51_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i13|Y[14]~50_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i13|Y[14]~50_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i13|Y[14]~51_combout\);

-- Location: LCCOMB_X44_Y20_N2
\i12|Y[13]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[13]~58_combout\ = (\i12|Y[12]~10_combout\ & (\i12|Y[12]~5_combout\)) # (!\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\ & (\i7|D1_output_s\(13))) # (!\i12|Y[12]~5_combout\ & ((\i17|Y[13]~13_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[12]~5_combout\,
	datac => \i7|D1_output_s\(13),
	datad => \i17|Y[13]~13_combout\,
	combout => \i12|Y[13]~58_combout\);

-- Location: LCCOMB_X39_Y19_N28
\i14|func_op[17]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~12_combout\ = (!\i7|opcode_s\(3) & ((\i7|opcode_s\(1) & (!\i7|opcode_s\(2))) # (!\i7|opcode_s\(1) & ((\i7|opcode_s\(2)) # (\i7|opcode_s\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(1),
	datab => \i7|opcode_s\(2),
	datac => \i7|opcode_s\(0),
	datad => \i7|opcode_s\(3),
	combout => \i14|func_op[17]~12_combout\);

-- Location: CLKCTRL_G6
\i14|func_op[17]~12clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \i14|func_op[17]~12clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \i14|func_op[17]~12clkctrl_outclk\);

-- Location: LCCOMB_X47_Y20_N28
\i6|R7|F14|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R7|F14|F1|B~feeder_combout\ = \i6|R8|F14|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F14|F1|B~0_combout\,
	combout => \i6|R7|F14|F1|B~feeder_combout\);

-- Location: FF_X47_Y20_N29
\i6|R7|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R7|F14|F1|B~feeder_combout\,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F14|F1|B~q\);

-- Location: FF_X45_Y20_N3
\i6|R3|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R8|F14|F1|B~0_combout\,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F14|F1|B~q\);

-- Location: FF_X45_Y16_N15
\i6|R4|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F14|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F14|F1|B~q\);

-- Location: FF_X45_Y16_N29
\i6|R2|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F14|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F14|F1|B~q\);

-- Location: FF_X45_Y17_N15
\i6|R6|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F14|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F14|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N14
\i6|mux2|Y[13]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[13]~42_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|R6|F14|F1|B~q\) # (\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & (\i6|R2|F14|F1|B~q\ & ((!\i6|mux2|Y[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F14|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R6|F14|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[13]~42_combout\);

-- Location: FF_X45_Y17_N25
\i6|R5|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F14|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F14|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N24
\i6|mux2|Y[13]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[13]~43_combout\ = (\i6|mux2|Y[13]~42_combout\ & ((\i6|R4|F14|F1|B~q\) # ((!\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[13]~42_combout\ & (((\i6|R5|F14|F1|B~q\ & \i6|mux2|Y[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F14|F1|B~q\,
	datab => \i6|mux2|Y[13]~42_combout\,
	datac => \i6|R5|F14|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[13]~43_combout\);

-- Location: LCCOMB_X44_Y20_N10
\i6|mux2|Y[13]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[13]~44_combout\ = (\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[2]~0_combout\) # ((\i6|R8|F14|F1|B~q\)))) # (!\i6|mux2|Y[2]~1_combout\ & (!\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[13]~43_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~1_combout\,
	datab => \i6|mux2|Y[2]~0_combout\,
	datac => \i6|R8|F14|F1|B~q\,
	datad => \i6|mux2|Y[13]~43_combout\,
	combout => \i6|mux2|Y[13]~44_combout\);

-- Location: LCCOMB_X44_Y20_N16
\i6|mux2|Y[13]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[13]~45_combout\ = (\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[13]~44_combout\ & (\i6|R7|F14|F1|B~q\)) # (!\i6|mux2|Y[13]~44_combout\ & ((\i6|R3|F14|F1|B~q\))))) # (!\i6|mux2|Y[2]~0_combout\ & (((\i6|mux2|Y[13]~44_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F14|F1|B~q\,
	datab => \i6|mux2|Y[2]~0_combout\,
	datac => \i6|R3|F14|F1|B~q\,
	datad => \i6|mux2|Y[13]~44_combout\,
	combout => \i6|mux2|Y[13]~45_combout\);

-- Location: LCCOMB_X44_Y20_N24
\i6|mux2|Y[13]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(13) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y[13]~45_combout\)) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y[13]~45_combout\,
	datac => \i6|mux2|Y\(13),
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(13));

-- Location: LCCOMB_X44_Y20_N22
\i7|D2_output_s[13]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[13]~feeder_combout\ = \i6|mux2|Y\(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(13),
	combout => \i7|D2_output_s[13]~feeder_combout\);

-- Location: FF_X44_Y20_N23
\i7|D2_output_s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[13]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(13));

-- Location: LCCOMB_X42_Y19_N0
\i13|Y[13]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[13]~46_combout\ = (\i13|Y[9]~6_combout\ & (\i13|Y[9]~5_combout\)) # (!\i13|Y[9]~6_combout\ & ((\i13|Y[9]~5_combout\ & (\i18|mux_output_s\(13))) # (!\i13|Y[9]~5_combout\ & ((\i7|D2_output_s\(13))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i13|Y[9]~5_combout\,
	datac => \i18|mux_output_s\(13),
	datad => \i7|D2_output_s\(13),
	combout => \i13|Y[13]~46_combout\);

-- Location: LCCOMB_X41_Y19_N14
\i13|Y[13]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[13]~47_combout\ = (\i13|Y[9]~6_combout\ & ((\i13|Y[13]~46_combout\ & (\i14|func_op\(15))) # (!\i13|Y[13]~46_combout\ & ((\i17|Y[13]~13_combout\))))) # (!\i13|Y[9]~6_combout\ & (((\i13|Y[13]~46_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i14|func_op\(15),
	datac => \i13|Y[13]~46_combout\,
	datad => \i17|Y[13]~13_combout\,
	combout => \i13|Y[13]~47_combout\);

-- Location: LCCOMB_X41_Y19_N16
\i13|Y[13]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[13]~48_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[13]~47_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i13|Y[13]~47_combout\,
	combout => \i13|Y[13]~48_combout\);

-- Location: FF_X46_Y16_N7
\i6|R4|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F13|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F13|F1|B~q\);

-- Location: FF_X46_Y16_N13
\i6|R2|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F13|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F13|F1|B~q\);

-- Location: FF_X45_Y17_N19
\i6|R5|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F13|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F13|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N18
\i6|mux2|Y[12]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[12]~38_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\ & ((\i6|R5|F13|F1|B~q\))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|R2|F13|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F13|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R5|F13|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[12]~38_combout\);

-- Location: FF_X45_Y17_N1
\i6|R6|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F13|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F13|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N0
\i6|mux2|Y[12]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[12]~39_combout\ = (\i6|mux2|Y[12]~38_combout\ & ((\i6|R4|F13|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[12]~38_combout\ & (((\i6|R6|F13|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F13|F1|B~q\,
	datab => \i6|mux2|Y[12]~38_combout\,
	datac => \i6|R6|F13|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[12]~39_combout\);

-- Location: FF_X48_Y20_N29
\i6|R3|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F13|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F13|F1|B~q\);

-- Location: LCCOMB_X48_Y20_N28
\i6|mux2|Y[12]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[12]~40_combout\ = (\i6|mux2|Y[2]~0_combout\ & (((\i6|R3|F13|F1|B~q\) # (\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[2]~0_combout\ & (\i6|mux2|Y[12]~39_combout\ & ((!\i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[12]~39_combout\,
	datac => \i6|R3|F13|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[12]~40_combout\);

-- Location: FF_X47_Y20_N25
\i6|R8|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F13|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F13|F1|B~q\);

-- Location: LCCOMB_X48_Y20_N8
\i6|mux2|Y[12]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[12]~41_combout\ = (\i6|mux2|Y[12]~40_combout\ & (((\i6|R7|F13|F1|B~q\) # (!\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[12]~40_combout\ & (\i6|R8|F13|F1|B~q\ & ((\i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[12]~40_combout\,
	datab => \i6|R8|F13|F1|B~q\,
	datac => \i6|R7|F13|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[12]~41_combout\);

-- Location: LCCOMB_X48_Y20_N4
\i6|mux2|Y[12]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(12) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y[12]~41_combout\)) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[12]~41_combout\,
	datac => \i6|mux2|Y\(12),
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(12));

-- Location: LCCOMB_X48_Y20_N20
\i7|D2_output_s[12]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[12]~feeder_combout\ = \i6|mux2|Y\(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y\(12),
	combout => \i7|D2_output_s[12]~feeder_combout\);

-- Location: FF_X48_Y20_N21
\i7|D2_output_s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[12]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(12));

-- Location: LCCOMB_X40_Y19_N28
\i13|Y[12]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[12]~43_combout\ = (\i13|Y[9]~6_combout\ & (((\i17|Y[12]~12_combout\) # (\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & (\i7|D2_output_s\(12) & ((!\i13|Y[9]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(12),
	datab => \i17|Y[12]~12_combout\,
	datac => \i13|Y[9]~6_combout\,
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[12]~43_combout\);

-- Location: LCCOMB_X40_Y19_N16
\i13|Y[12]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[12]~44_combout\ = (\i13|Y[9]~5_combout\ & ((\i13|Y[12]~43_combout\ & ((\i14|func_op\(14)))) # (!\i13|Y[12]~43_combout\ & (\i18|mux_output_s\(12))))) # (!\i13|Y[9]~5_combout\ & (((\i13|Y[12]~43_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~5_combout\,
	datab => \i18|mux_output_s\(12),
	datac => \i14|func_op\(14),
	datad => \i13|Y[12]~43_combout\,
	combout => \i13|Y[12]~44_combout\);

-- Location: LCCOMB_X41_Y19_N26
\i13|Y[12]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[12]~45_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[12]~44_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i13|Y[12]~44_combout\,
	combout => \i13|Y[12]~45_combout\);

-- Location: LCCOMB_X39_Y19_N12
\i14|func_op[17]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~49_combout\ = (\i7|opcode_s\(1) & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & !\i7|opcode_s\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(1),
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i7|opcode_s\(0),
	combout => \i14|func_op[17]~49_combout\);

-- Location: LCCOMB_X41_Y17_N20
\i16|Mux11~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux11~0_combout\ = (\i15|ALU_output_s\(0) & (!\i15|ALU_output_s\(2) & !\i15|ALU_output_s\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i15|ALU_output_s\(0),
	datac => \i15|ALU_output_s\(2),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux11~0_combout\);

-- Location: LCCOMB_X42_Y17_N24
\i16|mem_out[11]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[11]~45_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|Mux11~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[11]~45_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux11~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[11]~45_combout\,
	combout => \i16|mem_out[11]~45_combout\);

-- Location: LCCOMB_X42_Y17_N30
\i16|mem_out[11]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[11]~46_combout\ = (\i16|LessThan0~3_combout\ & (\i16|Mux11~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[11]~45_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~3_combout\,
	datac => \i16|Mux11~0_combout\,
	datad => \i16|mem_out[11]~45_combout\,
	combout => \i16|mem_out[11]~46_combout\);

-- Location: LCCOMB_X42_Y17_N22
\i15|ALU_output_s[11]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|ALU_output_s[11]~feeder_combout\ = \i14|func_op\(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(13),
	combout => \i15|ALU_output_s[11]~feeder_combout\);

-- Location: FF_X42_Y17_N23
\i15|ALU_output_s[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i15|ALU_output_s[11]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(11));

-- Location: LCCOMB_X42_Y17_N12
\i17|Y[11]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[11]~11_combout\ = (\i15|sel_lines_s\(11) & ((\i15|ALU_output_s\(11)))) # (!\i15|sel_lines_s\(11) & (\i16|mem_out[11]~46_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|mem_out[11]~46_combout\,
	datab => \i15|ALU_output_s\(11),
	datad => \i15|sel_lines_s\(11),
	combout => \i17|Y[11]~11_combout\);

-- Location: FF_X42_Y17_N29
\i18|mux_output_s[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[11]~11_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(11));

-- Location: LCCOMB_X43_Y17_N24
\i6|R8|F12|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F12|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(11))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Reset~input_o\,
	datad => \i18|mux_output_s\(11),
	combout => \i6|R8|F12|F1|B~0_combout\);

-- Location: LCCOMB_X44_Y17_N20
\i6|R7|F12|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R7|F12|F1|B~feeder_combout\ = \i6|R8|F12|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F12|F1|B~0_combout\,
	combout => \i6|R7|F12|F1|B~feeder_combout\);

-- Location: FF_X44_Y17_N21
\i6|R7|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R7|F12|F1|B~feeder_combout\,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F12|F1|B~q\);

-- Location: FF_X43_Y19_N9
\i6|R3|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F12|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F12|F1|B~q\);

-- Location: LCCOMB_X43_Y16_N12
\i6|R4|F12|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R4|F12|F1|B~feeder_combout\ = \i6|R8|F12|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F12|F1|B~0_combout\,
	combout => \i6|R4|F12|F1|B~feeder_combout\);

-- Location: FF_X43_Y16_N13
\i6|R4|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R4|F12|F1|B~feeder_combout\,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F12|F1|B~q\);

-- Location: FF_X47_Y17_N11
\i6|R2|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F12|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F12|F1|B~q\);

-- Location: FF_X47_Y17_N21
\i6|R6|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F12|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F12|F1|B~q\);

-- Location: LCCOMB_X47_Y17_N12
\i6|mux2|Y[11]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[11]~33_combout\ = (\i5|instr_8_0_s\(8) & ((\i6|R6|F12|F1|B~q\))) # (!\i5|instr_8_0_s\(8) & (\i6|R2|F12|F1|B~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F12|F1|B~q\,
	datab => \i6|R6|F12|F1|B~q\,
	datad => \i5|instr_8_0_s\(8),
	combout => \i6|mux2|Y[11]~33_combout\);

-- Location: LCCOMB_X47_Y17_N18
\i6|mux2|Y[11]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[11]~34_combout\ = (\i5|instr_8_0_s\(6) & ((\i5|instr_8_0_s\(7)) # (\i6|mux2|Y[11]~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i5|instr_8_0_s\(7),
	datac => \i5|instr_8_0_s\(6),
	datad => \i6|mux2|Y[11]~33_combout\,
	combout => \i6|mux2|Y[11]~34_combout\);

-- Location: LCCOMB_X43_Y16_N20
\i6|R5|F12|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R5|F12|F1|B~feeder_combout\ = \i6|R8|F12|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F12|F1|B~0_combout\,
	combout => \i6|R5|F12|F1|B~feeder_combout\);

-- Location: FF_X43_Y16_N21
\i6|R5|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R5|F12|F1|B~feeder_combout\,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F12|F1|B~q\);

-- Location: LCCOMB_X46_Y19_N28
\i6|mux2|Y[11]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[11]~35_combout\ = (\i6|mux2|Y[11]~34_combout\ & ((\i6|R4|F12|F1|B~q\) # ((!\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[11]~34_combout\ & (((\i6|mux2|Y[2]~2_combout\ & \i6|R5|F12|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F12|F1|B~q\,
	datab => \i6|mux2|Y[11]~34_combout\,
	datac => \i6|mux2|Y[2]~2_combout\,
	datad => \i6|R5|F12|F1|B~q\,
	combout => \i6|mux2|Y[11]~35_combout\);

-- Location: FF_X46_Y19_N31
\i6|R8|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F12|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F12|F1|B~q\);

-- Location: LCCOMB_X46_Y19_N30
\i6|mux2|Y[11]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[11]~36_combout\ = (\i6|mux2|Y[2]~0_combout\ & (((\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~1_combout\ & ((\i6|R8|F12|F1|B~q\))) # (!\i6|mux2|Y[2]~1_combout\ & (\i6|mux2|Y[11]~35_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[11]~35_combout\,
	datac => \i6|R8|F12|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[11]~36_combout\);

-- Location: LCCOMB_X43_Y19_N28
\i6|mux2|Y[11]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[11]~37_combout\ = (\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[11]~36_combout\ & (\i6|R7|F12|F1|B~q\)) # (!\i6|mux2|Y[11]~36_combout\ & ((\i6|R3|F12|F1|B~q\))))) # (!\i6|mux2|Y[2]~0_combout\ & (((\i6|mux2|Y[11]~36_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F12|F1|B~q\,
	datab => \i6|R3|F12|F1|B~q\,
	datac => \i6|mux2|Y[2]~0_combout\,
	datad => \i6|mux2|Y[11]~36_combout\,
	combout => \i6|mux2|Y[11]~37_combout\);

-- Location: LCCOMB_X43_Y19_N20
\i6|mux2|Y[11]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(11) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y[11]~37_combout\)) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y[11]~37_combout\,
	datac => \i6|mux2|Y[15]~8clkctrl_outclk\,
	datad => \i6|mux2|Y\(11),
	combout => \i6|mux2|Y\(11));

-- Location: LCCOMB_X43_Y19_N2
\i7|D2_output_s[11]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[11]~feeder_combout\ = \i6|mux2|Y\(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(11),
	combout => \i7|D2_output_s[11]~feeder_combout\);

-- Location: FF_X43_Y19_N3
\i7|D2_output_s[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[11]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(11));

-- Location: LCCOMB_X42_Y17_N28
\i13|Y[11]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[11]~40_combout\ = (\i13|Y[9]~6_combout\ & (((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & ((\i13|Y[9]~5_combout\ & ((\i18|mux_output_s\(11)))) # (!\i13|Y[9]~5_combout\ & (\i7|D2_output_s\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i7|D2_output_s\(11),
	datac => \i18|mux_output_s\(11),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[11]~40_combout\);

-- Location: LCCOMB_X43_Y19_N12
\i13|Y[11]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[11]~41_combout\ = (\i13|Y[9]~6_combout\ & ((\i13|Y[11]~40_combout\ & (\i14|func_op\(13))) # (!\i13|Y[11]~40_combout\ & ((\i17|Y[11]~11_combout\))))) # (!\i13|Y[9]~6_combout\ & (((\i13|Y[11]~40_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(13),
	datab => \i13|Y[9]~6_combout\,
	datac => \i13|Y[11]~40_combout\,
	datad => \i17|Y[11]~11_combout\,
	combout => \i13|Y[11]~41_combout\);

-- Location: LCCOMB_X43_Y19_N24
\i14|NotAnd_A_B~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~24_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i12|Y[11]~54_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[11]~41_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i12|Y[11]~54_combout\,
	datad => \i13|Y[11]~41_combout\,
	combout => \i14|NotAnd_A_B~24_combout\);

-- Location: LCCOMB_X39_Y19_N24
\i14|func_op[17]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~45_combout\ = (\i7|opcode_s\(1) & ((!\i7|opcode_s\(0)))) # (!\i7|opcode_s\(1) & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datac => \i7|opcode_s\(1),
	datad => \i7|opcode_s\(0),
	combout => \i14|func_op[17]~45_combout\);

-- Location: LCCOMB_X43_Y19_N6
\i13|Y[11]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[11]~42_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[11]~41_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i13|Y[11]~41_combout\,
	combout => \i13|Y[11]~42_combout\);

-- Location: FF_X47_Y20_N27
\i6|R7|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F11|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F11|F1|B~q\);

-- Location: FF_X46_Y16_N9
\i6|R2|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F11|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F11|F1|B~q\);

-- Location: FF_X45_Y17_N27
\i6|R5|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F11|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F11|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N26
\i6|mux2|Y[10]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[10]~29_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\ & ((\i6|R5|F11|F1|B~q\))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|R2|F11|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F11|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R5|F11|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[10]~29_combout\);

-- Location: FF_X46_Y16_N27
\i6|R4|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F11|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F11|F1|B~q\);

-- Location: FF_X45_Y17_N5
\i6|R6|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F11|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F11|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N4
\i6|mux2|Y[10]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[10]~30_combout\ = (\i6|mux2|Y[10]~29_combout\ & ((\i6|R4|F11|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[10]~29_combout\ & (((\i6|R6|F11|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[10]~29_combout\,
	datab => \i6|R4|F11|F1|B~q\,
	datac => \i6|R6|F11|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[10]~30_combout\);

-- Location: FF_X46_Y19_N25
\i6|R3|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F11|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F11|F1|B~q\);

-- Location: LCCOMB_X46_Y19_N24
\i6|mux2|Y[10]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[10]~31_combout\ = (\i6|mux2|Y[2]~1_combout\ & (((\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[2]~0_combout\ & ((\i6|R3|F11|F1|B~q\))) # (!\i6|mux2|Y[2]~0_combout\ & (\i6|mux2|Y[10]~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[10]~30_combout\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|R3|F11|F1|B~q\,
	datad => \i6|mux2|Y[2]~0_combout\,
	combout => \i6|mux2|Y[10]~31_combout\);

-- Location: LCCOMB_X45_Y21_N24
\i6|mux2|Y[10]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[10]~32_combout\ = (\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[10]~31_combout\ & (\i6|R7|F11|F1|B~q\)) # (!\i6|mux2|Y[10]~31_combout\ & ((\i6|R8|F11|F1|B~q\))))) # (!\i6|mux2|Y[2]~1_combout\ & (((\i6|mux2|Y[10]~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F11|F1|B~q\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|mux2|Y[10]~31_combout\,
	datad => \i6|R8|F11|F1|B~q\,
	combout => \i6|mux2|Y[10]~32_combout\);

-- Location: LCCOMB_X45_Y21_N14
\i6|mux2|Y[10]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(10) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y[10]~32_combout\)) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[10]~32_combout\,
	datac => \i6|mux2|Y\(10),
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(10));

-- Location: LCCOMB_X45_Y21_N16
\i7|D2_output_s[10]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[10]~feeder_combout\ = \i6|mux2|Y\(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y\(10),
	combout => \i7|D2_output_s[10]~feeder_combout\);

-- Location: FF_X45_Y21_N17
\i7|D2_output_s[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[10]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(10));

-- Location: LCCOMB_X45_Y21_N8
\i13|Y[10]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[10]~37_combout\ = (\i13|Y[9]~5_combout\ & (((\i13|Y[9]~6_combout\)))) # (!\i13|Y[9]~5_combout\ & ((\i13|Y[9]~6_combout\ & (\i17|Y[10]~10_combout\)) # (!\i13|Y[9]~6_combout\ & ((\i7|D2_output_s\(10))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i17|Y[10]~10_combout\,
	datab => \i7|D2_output_s\(10),
	datac => \i13|Y[9]~5_combout\,
	datad => \i13|Y[9]~6_combout\,
	combout => \i13|Y[10]~37_combout\);

-- Location: LCCOMB_X45_Y21_N22
\i13|Y[10]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[10]~38_combout\ = (\i13|Y[9]~5_combout\ & ((\i13|Y[10]~37_combout\ & (\i14|func_op\(12))) # (!\i13|Y[10]~37_combout\ & ((\i18|mux_output_s\(10)))))) # (!\i13|Y[9]~5_combout\ & (((\i13|Y[10]~37_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~5_combout\,
	datab => \i14|func_op\(12),
	datac => \i13|Y[10]~37_combout\,
	datad => \i18|mux_output_s\(10),
	combout => \i13|Y[10]~38_combout\);

-- Location: LCCOMB_X45_Y21_N0
\i13|Y[10]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[10]~39_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[10]~38_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datac => \i13|Y[10]~38_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i13|Y[10]~39_combout\);

-- Location: FF_X46_Y16_N11
\i6|R4|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F10|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F10|F1|B~q\);

-- Location: FF_X46_Y16_N5
\i6|R2|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F10|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F10|F1|B~q\);

-- Location: FF_X46_Y17_N17
\i6|R5|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F10|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F10|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N16
\i6|mux2|Y[9]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[9]~25_combout\ = (\i6|mux2|Y[2]~2_combout\ & (((\i6|R5|F10|F1|B~q\) # (\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|R2|F10|F1|B~q\ & ((!\i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F10|F1|B~q\,
	datab => \i6|mux2|Y[2]~2_combout\,
	datac => \i6|R5|F10|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[9]~25_combout\);

-- Location: FF_X46_Y17_N27
\i6|R6|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F10|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F10|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N26
\i6|mux2|Y[9]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[9]~26_combout\ = (\i6|mux2|Y[9]~25_combout\ & ((\i6|R4|F10|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[9]~25_combout\ & (((\i6|R6|F10|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F10|F1|B~q\,
	datab => \i6|mux2|Y[9]~25_combout\,
	datac => \i6|R6|F10|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[9]~26_combout\);

-- Location: LCCOMB_X46_Y19_N14
\i6|mux2|Y[9]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[9]~27_combout\ = (\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~1_combout\) # ((\i6|R3|F10|F1|B~q\)))) # (!\i6|mux2|Y[2]~0_combout\ & (!\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[9]~26_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|R3|F10|F1|B~q\,
	datad => \i6|mux2|Y[9]~26_combout\,
	combout => \i6|mux2|Y[9]~27_combout\);

-- Location: FF_X45_Y19_N21
\i6|R8|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F10|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F10|F1|B~q\);

-- Location: FF_X47_Y20_N21
\i6|R7|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F10|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F10|F1|B~q\);

-- Location: LCCOMB_X45_Y19_N0
\i6|mux2|Y[9]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[9]~28_combout\ = (\i6|mux2|Y[9]~27_combout\ & (((\i6|R7|F10|F1|B~q\) # (!\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[9]~27_combout\ & (\i6|R8|F10|F1|B~q\ & ((\i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[9]~27_combout\,
	datab => \i6|R8|F10|F1|B~q\,
	datac => \i6|R7|F10|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[9]~28_combout\);

-- Location: LCCOMB_X45_Y19_N18
\i6|mux2|Y[9]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(9) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[9]~28_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y\(9),
	datac => \i6|mux2|Y[9]~28_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(9));

-- Location: LCCOMB_X45_Y19_N12
\i7|D2_output_s[9]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[9]~feeder_combout\ = \i6|mux2|Y\(9)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|mux2|Y\(9),
	combout => \i7|D2_output_s[9]~feeder_combout\);

-- Location: FF_X45_Y19_N13
\i7|D2_output_s[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[9]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(9));

-- Location: LCCOMB_X41_Y19_N22
\i13|Y[9]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~34_combout\ = (\i13|Y[9]~6_combout\ & (((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & ((\i13|Y[9]~5_combout\ & ((\i18|mux_output_s\(9)))) # (!\i13|Y[9]~5_combout\ & (\i7|D2_output_s\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i7|D2_output_s\(9),
	datac => \i18|mux_output_s\(9),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[9]~34_combout\);

-- Location: LCCOMB_X41_Y19_N4
\i13|Y[9]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~35_combout\ = (\i13|Y[9]~6_combout\ & ((\i13|Y[9]~34_combout\ & (\i14|func_op\(11))) # (!\i13|Y[9]~34_combout\ & ((\i17|Y[9]~9_combout\))))) # (!\i13|Y[9]~6_combout\ & (((\i13|Y[9]~34_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i14|func_op\(11),
	datac => \i13|Y[9]~34_combout\,
	datad => \i17|Y[9]~9_combout\,
	combout => \i13|Y[9]~35_combout\);

-- Location: LCCOMB_X41_Y19_N2
\i13|Y[9]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[9]~36_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[9]~35_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datac => \i13|Y[9]~35_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i13|Y[9]~36_combout\);

-- Location: FF_X45_Y19_N3
\i6|R8|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F9|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F9|F1|B~q\);

-- Location: FF_X46_Y17_N25
\i6|R6|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F9|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F9|F1|B~q\);

-- Location: FF_X45_Y16_N21
\i6|R2|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F9|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F9|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N24
\i6|mux2|Y[8]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[8]~21_combout\ = (\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\) # ((\i6|R6|F9|F1|B~q\)))) # (!\i6|mux2|Y[2]~3_combout\ & (!\i6|mux2|Y[2]~2_combout\ & ((\i6|R2|F9|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~3_combout\,
	datab => \i6|mux2|Y[2]~2_combout\,
	datac => \i6|R6|F9|F1|B~q\,
	datad => \i6|R2|F9|F1|B~q\,
	combout => \i6|mux2|Y[8]~21_combout\);

-- Location: FF_X45_Y16_N31
\i6|R4|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F9|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F9|F1|B~q\);

-- Location: FF_X46_Y17_N11
\i6|R5|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F9|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F9|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N10
\i6|mux2|Y[8]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[8]~22_combout\ = (\i6|mux2|Y[8]~21_combout\ & ((\i6|R4|F9|F1|B~q\) # ((!\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[8]~21_combout\ & (((\i6|R5|F9|F1|B~q\ & \i6|mux2|Y[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[8]~21_combout\,
	datab => \i6|R4|F9|F1|B~q\,
	datac => \i6|R5|F9|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[8]~22_combout\);

-- Location: LCCOMB_X45_Y19_N2
\i6|mux2|Y[8]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[8]~23_combout\ = (\i6|mux2|Y[2]~0_combout\ & (\i6|mux2|Y[2]~1_combout\)) # (!\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~1_combout\ & (\i6|R8|F9|F1|B~q\)) # (!\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[8]~22_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|R8|F9|F1|B~q\,
	datad => \i6|mux2|Y[8]~22_combout\,
	combout => \i6|mux2|Y[8]~23_combout\);

-- Location: FF_X44_Y16_N29
\i6|R3|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F9|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F9|F1|B~q\);

-- Location: LCCOMB_X45_Y19_N14
\i6|mux2|Y[8]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[8]~24_combout\ = (\i6|mux2|Y[8]~23_combout\ & (((\i6|R7|F9|F1|B~q\) # (!\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[8]~23_combout\ & (\i6|R3|F9|F1|B~q\ & (\i6|mux2|Y[2]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[8]~23_combout\,
	datab => \i6|R3|F9|F1|B~q\,
	datac => \i6|mux2|Y[2]~0_combout\,
	datad => \i6|R7|F9|F1|B~q\,
	combout => \i6|mux2|Y[8]~24_combout\);

-- Location: LCCOMB_X45_Y19_N6
\i6|mux2|Y[8]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(8) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[8]~24_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(8),
	datac => \i6|mux2|Y[8]~24_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(8));

-- Location: LCCOMB_X45_Y19_N16
\i7|D2_output_s[8]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[8]~feeder_combout\ = \i6|mux2|Y\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|mux2|Y\(8),
	combout => \i7|D2_output_s[8]~feeder_combout\);

-- Location: FF_X45_Y19_N17
\i7|D2_output_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[8]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(8));

-- Location: LCCOMB_X43_Y20_N4
\i13|Y[8]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[8]~31_combout\ = (\i13|Y[9]~6_combout\ & (((\i17|Y[8]~8_combout\) # (\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & (\i7|D2_output_s\(8) & ((!\i13|Y[9]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(8),
	datab => \i17|Y[8]~8_combout\,
	datac => \i13|Y[9]~6_combout\,
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[8]~31_combout\);

-- Location: LCCOMB_X43_Y20_N6
\i13|Y[8]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[8]~32_combout\ = (\i13|Y[8]~31_combout\ & (((\i14|func_op\(10)) # (!\i13|Y[9]~5_combout\)))) # (!\i13|Y[8]~31_combout\ & (\i18|mux_output_s\(8) & ((\i13|Y[9]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|mux_output_s\(8),
	datab => \i13|Y[8]~31_combout\,
	datac => \i14|func_op\(10),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[8]~32_combout\);

-- Location: LCCOMB_X43_Y20_N12
\i13|Y[8]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[8]~33_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i13|Y[8]~32_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[8]~32_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	combout => \i13|Y[8]~33_combout\);

-- Location: LCCOMB_X41_Y17_N16
\i16|Mux7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux7~0_combout\ = (\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(3) $ (\i15|ALU_output_s\(2))) # (!\i15|ALU_output_s\(0)))) # (!\i15|ALU_output_s\(1) & (((\i15|ALU_output_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101011011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|ALU_output_s\(3),
	datac => \i15|ALU_output_s\(0),
	datad => \i15|ALU_output_s\(2),
	combout => \i16|Mux7~0_combout\);

-- Location: LCCOMB_X45_Y20_N10
\i16|mem_out[7]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[7]~29_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (!\i16|Mux7~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[7]~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux7~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[7]~29_combout\,
	combout => \i16|mem_out[7]~29_combout\);

-- Location: LCCOMB_X45_Y20_N14
\i16|mem_out[7]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[7]~30_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux7~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[7]~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|LessThan0~3_combout\,
	datab => \i16|Mux7~0_combout\,
	datad => \i16|mem_out[7]~29_combout\,
	combout => \i16|mem_out[7]~30_combout\);

-- Location: FF_X46_Y16_N1
\i6|R2|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F8|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F8|F1|B~q\);

-- Location: FF_X45_Y17_N23
\i6|R5|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F8|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F8|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N22
\i6|mux2|Y[7]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[7]~17_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\ & ((\i6|R5|F8|F1|B~q\))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|R2|F8|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F8|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R5|F8|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[7]~17_combout\);

-- Location: FF_X46_Y16_N19
\i6|R4|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F8|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F8|F1|B~q\);

-- Location: FF_X45_Y17_N29
\i6|R6|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F8|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F8|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N28
\i6|mux2|Y[7]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[7]~18_combout\ = (\i6|mux2|Y[7]~17_combout\ & ((\i6|R4|F8|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[7]~17_combout\ & (((\i6|R6|F8|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[7]~17_combout\,
	datab => \i6|R4|F8|F1|B~q\,
	datac => \i6|R6|F8|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[7]~18_combout\);

-- Location: FF_X46_Y19_N19
\i6|R3|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F8|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F8|F1|B~q\);

-- Location: LCCOMB_X46_Y19_N18
\i6|mux2|Y[7]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[7]~19_combout\ = (\i6|mux2|Y[2]~0_combout\ & (((\i6|R3|F8|F1|B~q\) # (\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[2]~0_combout\ & (\i6|mux2|Y[7]~18_combout\ & ((!\i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[7]~18_combout\,
	datac => \i6|R3|F8|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[7]~19_combout\);

-- Location: FF_X46_Y19_N9
\i6|R8|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F8|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F8|F1|B~q\);

-- Location: LCCOMB_X46_Y19_N12
\i6|mux2|Y[7]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[7]~20_combout\ = (\i6|mux2|Y[7]~19_combout\ & ((\i6|R7|F8|F1|B~q\) # ((!\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[7]~19_combout\ & (((\i6|R8|F8|F1|B~q\ & \i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F8|F1|B~q\,
	datab => \i6|mux2|Y[7]~19_combout\,
	datac => \i6|R8|F8|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[7]~20_combout\);

-- Location: LCCOMB_X46_Y19_N4
\i6|mux2|Y[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(7) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[7]~20_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y\(7),
	datac => \i6|mux2|Y[7]~20_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(7));

-- Location: FF_X45_Y19_N29
\i7|D2_output_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux2|Y\(7),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(7));

-- Location: LCCOMB_X44_Y21_N16
\i13|Y[7]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[7]~28_combout\ = (\i13|Y[9]~6_combout\ & (((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & ((\i13|Y[9]~5_combout\ & ((\i18|mux_output_s\(7)))) # (!\i13|Y[9]~5_combout\ & (\i7|D2_output_s\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(7),
	datab => \i13|Y[9]~6_combout\,
	datac => \i18|mux_output_s\(7),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[7]~28_combout\);

-- Location: LCCOMB_X44_Y21_N28
\i13|Y[7]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[7]~29_combout\ = (\i13|Y[9]~6_combout\ & ((\i13|Y[7]~28_combout\ & (\i14|func_op\(9))) # (!\i13|Y[7]~28_combout\ & ((\i17|Y[7]~7_combout\))))) # (!\i13|Y[9]~6_combout\ & (((\i13|Y[7]~28_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~6_combout\,
	datab => \i14|func_op\(9),
	datac => \i17|Y[7]~7_combout\,
	datad => \i13|Y[7]~28_combout\,
	combout => \i13|Y[7]~29_combout\);

-- Location: LCCOMB_X44_Y21_N6
\i13|Y[7]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[7]~30_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[7]~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i13|Y[7]~29_combout\,
	combout => \i13|Y[7]~30_combout\);

-- Location: LCCOMB_X39_Y19_N8
\i14|func_op[4]~82\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~82_combout\ = (\i14|func_op[4]~3_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & (!\i7|opcode_s\(1) & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i14|func_op[4]~3_combout\,
	datac => \i7|opcode_s\(1),
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\,
	combout => \i14|func_op[4]~82_combout\);

-- Location: FF_X46_Y17_N9
\i6|R6|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F7|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F7|F1|B~q\);

-- Location: FF_X45_Y16_N5
\i6|R2|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F7|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F7|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N8
\i6|mux2|Y[6]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[6]~13_combout\ = (\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\) # ((\i6|R6|F7|F1|B~q\)))) # (!\i6|mux2|Y[2]~3_combout\ & (!\i6|mux2|Y[2]~2_combout\ & ((\i6|R2|F7|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~3_combout\,
	datab => \i6|mux2|Y[2]~2_combout\,
	datac => \i6|R6|F7|F1|B~q\,
	datad => \i6|R2|F7|F1|B~q\,
	combout => \i6|mux2|Y[6]~13_combout\);

-- Location: FF_X46_Y17_N31
\i6|R5|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F7|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F7|F1|B~q\);

-- Location: FF_X45_Y16_N11
\i6|R4|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F7|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F7|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N30
\i6|mux2|Y[6]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[6]~14_combout\ = (\i6|mux2|Y[2]~2_combout\ & ((\i6|mux2|Y[6]~13_combout\ & ((\i6|R4|F7|F1|B~q\))) # (!\i6|mux2|Y[6]~13_combout\ & (\i6|R5|F7|F1|B~q\)))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|mux2|Y[6]~13_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~2_combout\,
	datab => \i6|mux2|Y[6]~13_combout\,
	datac => \i6|R5|F7|F1|B~q\,
	datad => \i6|R4|F7|F1|B~q\,
	combout => \i6|mux2|Y[6]~14_combout\);

-- Location: LCCOMB_X46_Y20_N20
\i6|mux2|Y[6]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[6]~15_combout\ = (\i6|mux2|Y[2]~0_combout\ & (((\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~1_combout\ & ((\i6|R8|F7|F1|B~q\))) # (!\i6|mux2|Y[2]~1_combout\ & (\i6|mux2|Y[6]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[6]~14_combout\,
	datab => \i6|mux2|Y[2]~0_combout\,
	datac => \i6|R8|F7|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[6]~15_combout\);

-- Location: FF_X45_Y20_N17
\i6|R3|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F7|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F7|F1|B~q\);

-- Location: LCCOMB_X47_Y20_N22
\i6|R7|F7|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R7|F7|F1|B~feeder_combout\ = \i6|R8|F7|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F7|F1|B~0_combout\,
	combout => \i6|R7|F7|F1|B~feeder_combout\);

-- Location: FF_X47_Y20_N23
\i6|R7|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R7|F7|F1|B~feeder_combout\,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F7|F1|B~q\);

-- Location: LCCOMB_X45_Y20_N24
\i6|mux2|Y[6]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[6]~16_combout\ = (\i6|mux2|Y[6]~15_combout\ & (((\i6|R7|F7|F1|B~q\) # (!\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[6]~15_combout\ & (\i6|R3|F7|F1|B~q\ & ((\i6|mux2|Y[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[6]~15_combout\,
	datab => \i6|R3|F7|F1|B~q\,
	datac => \i6|R7|F7|F1|B~q\,
	datad => \i6|mux2|Y[2]~0_combout\,
	combout => \i6|mux2|Y[6]~16_combout\);

-- Location: LCCOMB_X45_Y20_N12
\i6|mux2|Y[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(6) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[6]~16_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(6),
	datac => \i6|mux2|Y[6]~16_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(6));

-- Location: LCCOMB_X45_Y20_N26
\i7|D2_output_s[6]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[6]~feeder_combout\ = \i6|mux2|Y\(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|mux2|Y\(6),
	combout => \i7|D2_output_s[6]~feeder_combout\);

-- Location: FF_X45_Y20_N27
\i7|D2_output_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[6]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(6));

-- Location: LCCOMB_X40_Y18_N12
\i13|Y[6]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[6]~25_combout\ = (\i13|Y[9]~6_combout\ & ((\i17|Y[6]~6_combout\) # ((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & (((\i7|D2_output_s\(6) & !\i13|Y[9]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i17|Y[6]~6_combout\,
	datab => \i13|Y[9]~6_combout\,
	datac => \i7|D2_output_s\(6),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[6]~25_combout\);

-- Location: LCCOMB_X40_Y18_N4
\i13|Y[6]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[6]~26_combout\ = (\i13|Y[9]~5_combout\ & ((\i13|Y[6]~25_combout\ & ((\i14|func_op\(8)))) # (!\i13|Y[6]~25_combout\ & (\i18|mux_output_s\(6))))) # (!\i13|Y[9]~5_combout\ & (((\i13|Y[6]~25_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~5_combout\,
	datab => \i18|mux_output_s\(6),
	datac => \i14|func_op\(8),
	datad => \i13|Y[6]~25_combout\,
	combout => \i13|Y[6]~26_combout\);

-- Location: LCCOMB_X40_Y18_N22
\i13|Y[6]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[6]~27_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[6]~26_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i13|Y[6]~26_combout\,
	combout => \i13|Y[6]~27_combout\);

-- Location: LCCOMB_X39_Y19_N0
\i14|func_op[4]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~6_combout\ = (\i7|opcode_s\(1) & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i7|opcode_s\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datac => \i7|opcode_s\(1),
	datad => \i7|opcode_s\(0),
	combout => \i14|func_op[4]~6_combout\);

-- Location: LCCOMB_X40_Y18_N2
\i14|NotAnd_A_B~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~20_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i12|Y[6]~37_combout\ & ((\i13|Y[6]~26_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[6]~26_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i12|Y[6]~37_combout\,
	combout => \i14|NotAnd_A_B~20_combout\);

-- Location: LCCOMB_X39_Y19_N30
\i14|func_op[17]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~7_combout\ = (\i7|opcode_s\(1) & !\i7|opcode_s\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i7|opcode_s\(1),
	datad => \i7|opcode_s\(0),
	combout => \i14|func_op[17]~7_combout\);

-- Location: LCCOMB_X42_Y20_N10
\i14|Add3~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~10_combout\ = (\i13|Y[5]~24_combout\ & ((\i12|Y[5]~33_combout\ & (\i14|Add3~9\ & VCC)) # (!\i12|Y[5]~33_combout\ & (!\i14|Add3~9\)))) # (!\i13|Y[5]~24_combout\ & ((\i12|Y[5]~33_combout\ & (!\i14|Add3~9\)) # (!\i12|Y[5]~33_combout\ & 
-- ((\i14|Add3~9\) # (GND)))))
-- \i14|Add3~11\ = CARRY((\i13|Y[5]~24_combout\ & (!\i12|Y[5]~33_combout\ & !\i14|Add3~9\)) # (!\i13|Y[5]~24_combout\ & ((!\i14|Add3~9\) # (!\i12|Y[5]~33_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[5]~24_combout\,
	datab => \i12|Y[5]~33_combout\,
	datad => VCC,
	cin => \i14|Add3~9\,
	combout => \i14|Add3~10_combout\,
	cout => \i14|Add3~11\);

-- Location: LCCOMB_X42_Y20_N12
\i14|Add3~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~12_combout\ = ((\i12|Y[6]~37_combout\ $ (\i13|Y[6]~27_combout\ $ (!\i14|Add3~11\)))) # (GND)
-- \i14|Add3~13\ = CARRY((\i12|Y[6]~37_combout\ & ((\i13|Y[6]~27_combout\) # (!\i14|Add3~11\))) # (!\i12|Y[6]~37_combout\ & (\i13|Y[6]~27_combout\ & !\i14|Add3~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[6]~37_combout\,
	datab => \i13|Y[6]~27_combout\,
	datad => VCC,
	cin => \i14|Add3~11\,
	combout => \i14|Add3~12_combout\,
	cout => \i14|Add3~13\);

-- Location: LCCOMB_X42_Y20_N0
\i14|Add3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~0_combout\ = (\i12|Y[0]~68_combout\ & (\i13|Y[0]~21_combout\ $ (VCC))) # (!\i12|Y[0]~68_combout\ & (\i13|Y[0]~21_combout\ & VCC))
-- \i14|Add3~1\ = CARRY((\i12|Y[0]~68_combout\ & \i13|Y[0]~21_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[0]~68_combout\,
	datab => \i13|Y[0]~21_combout\,
	datad => VCC,
	combout => \i14|Add3~0_combout\,
	cout => \i14|Add3~1\);

-- Location: LCCOMB_X42_Y20_N2
\i14|Add3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~2_combout\ = (\i12|Y[1]~67_combout\ & ((\i13|Y[1]~18_combout\ & (\i14|Add3~1\ & VCC)) # (!\i13|Y[1]~18_combout\ & (!\i14|Add3~1\)))) # (!\i12|Y[1]~67_combout\ & ((\i13|Y[1]~18_combout\ & (!\i14|Add3~1\)) # (!\i13|Y[1]~18_combout\ & 
-- ((\i14|Add3~1\) # (GND)))))
-- \i14|Add3~3\ = CARRY((\i12|Y[1]~67_combout\ & (!\i13|Y[1]~18_combout\ & !\i14|Add3~1\)) # (!\i12|Y[1]~67_combout\ & ((!\i14|Add3~1\) # (!\i13|Y[1]~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[1]~67_combout\,
	datab => \i13|Y[1]~18_combout\,
	datad => VCC,
	cin => \i14|Add3~1\,
	combout => \i14|Add3~2_combout\,
	cout => \i14|Add3~3\);

-- Location: LCCOMB_X42_Y20_N4
\i14|Add3~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~4_combout\ = ((\i12|Y[2]~22_combout\ $ (\i13|Y[2]~15_combout\ $ (!\i14|Add3~3\)))) # (GND)
-- \i14|Add3~5\ = CARRY((\i12|Y[2]~22_combout\ & ((\i13|Y[2]~15_combout\) # (!\i14|Add3~3\))) # (!\i12|Y[2]~22_combout\ & (\i13|Y[2]~15_combout\ & !\i14|Add3~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[2]~22_combout\,
	datab => \i13|Y[2]~15_combout\,
	datad => VCC,
	cin => \i14|Add3~3\,
	combout => \i14|Add3~4_combout\,
	cout => \i14|Add3~5\);

-- Location: LCCOMB_X42_Y20_N6
\i14|Add3~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~6_combout\ = (\i12|Y[3]~18_combout\ & ((\i13|Y[3]~12_combout\ & (\i14|Add3~5\ & VCC)) # (!\i13|Y[3]~12_combout\ & (!\i14|Add3~5\)))) # (!\i12|Y[3]~18_combout\ & ((\i13|Y[3]~12_combout\ & (!\i14|Add3~5\)) # (!\i13|Y[3]~12_combout\ & 
-- ((\i14|Add3~5\) # (GND)))))
-- \i14|Add3~7\ = CARRY((\i12|Y[3]~18_combout\ & (!\i13|Y[3]~12_combout\ & !\i14|Add3~5\)) # (!\i12|Y[3]~18_combout\ & ((!\i14|Add3~5\) # (!\i13|Y[3]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[3]~18_combout\,
	datab => \i13|Y[3]~12_combout\,
	datad => VCC,
	cin => \i14|Add3~5\,
	combout => \i14|Add3~6_combout\,
	cout => \i14|Add3~7\);

-- Location: LCCOMB_X42_Y20_N8
\i14|Add3~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~8_combout\ = ((\i12|Y[4]~14_combout\ $ (\i13|Y[4]~9_combout\ $ (!\i14|Add3~7\)))) # (GND)
-- \i14|Add3~9\ = CARRY((\i12|Y[4]~14_combout\ & ((\i13|Y[4]~9_combout\) # (!\i14|Add3~7\))) # (!\i12|Y[4]~14_combout\ & (\i13|Y[4]~9_combout\ & !\i14|Add3~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[4]~14_combout\,
	datab => \i13|Y[4]~9_combout\,
	datad => VCC,
	cin => \i14|Add3~7\,
	combout => \i14|Add3~8_combout\,
	cout => \i14|Add3~9\);

-- Location: LCCOMB_X41_Y20_N0
\i14|Add0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~0_combout\ = (\i15|cs~q\ & (\i14|Add3~0_combout\ $ (VCC))) # (!\i15|cs~q\ & (\i14|Add3~0_combout\ & VCC))
-- \i14|Add0~1\ = CARRY((\i15|cs~q\ & \i14|Add3~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|cs~q\,
	datab => \i14|Add3~0_combout\,
	datad => VCC,
	combout => \i14|Add0~0_combout\,
	cout => \i14|Add0~1\);

-- Location: LCCOMB_X41_Y20_N2
\i14|Add0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~2_combout\ = (\i14|Add3~2_combout\ & (!\i14|Add0~1\)) # (!\i14|Add3~2_combout\ & ((\i14|Add0~1\) # (GND)))
-- \i14|Add0~3\ = CARRY((!\i14|Add0~1\) # (!\i14|Add3~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~2_combout\,
	datad => VCC,
	cin => \i14|Add0~1\,
	combout => \i14|Add0~2_combout\,
	cout => \i14|Add0~3\);

-- Location: LCCOMB_X41_Y20_N4
\i14|Add0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~4_combout\ = (\i14|Add3~4_combout\ & (\i14|Add0~3\ $ (GND))) # (!\i14|Add3~4_combout\ & (!\i14|Add0~3\ & VCC))
-- \i14|Add0~5\ = CARRY((\i14|Add3~4_combout\ & !\i14|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~4_combout\,
	datad => VCC,
	cin => \i14|Add0~3\,
	combout => \i14|Add0~4_combout\,
	cout => \i14|Add0~5\);

-- Location: LCCOMB_X41_Y20_N6
\i14|Add0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~6_combout\ = (\i14|Add3~6_combout\ & (!\i14|Add0~5\)) # (!\i14|Add3~6_combout\ & ((\i14|Add0~5\) # (GND)))
-- \i14|Add0~7\ = CARRY((!\i14|Add0~5\) # (!\i14|Add3~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~6_combout\,
	datad => VCC,
	cin => \i14|Add0~5\,
	combout => \i14|Add0~6_combout\,
	cout => \i14|Add0~7\);

-- Location: LCCOMB_X41_Y20_N8
\i14|Add0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~8_combout\ = (\i14|Add3~8_combout\ & (\i14|Add0~7\ $ (GND))) # (!\i14|Add3~8_combout\ & (!\i14|Add0~7\ & VCC))
-- \i14|Add0~9\ = CARRY((\i14|Add3~8_combout\ & !\i14|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~8_combout\,
	datad => VCC,
	cin => \i14|Add0~7\,
	combout => \i14|Add0~8_combout\,
	cout => \i14|Add0~9\);

-- Location: LCCOMB_X41_Y20_N10
\i14|Add0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~10_combout\ = (\i14|Add3~10_combout\ & (!\i14|Add0~9\)) # (!\i14|Add3~10_combout\ & ((\i14|Add0~9\) # (GND)))
-- \i14|Add0~11\ = CARRY((!\i14|Add0~9\) # (!\i14|Add3~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~10_combout\,
	datad => VCC,
	cin => \i14|Add0~9\,
	combout => \i14|Add0~10_combout\,
	cout => \i14|Add0~11\);

-- Location: LCCOMB_X41_Y20_N12
\i14|Add0~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~12_combout\ = (\i14|Add3~12_combout\ & (\i14|Add0~11\ $ (GND))) # (!\i14|Add3~12_combout\ & (!\i14|Add0~11\ & VCC))
-- \i14|Add0~13\ = CARRY((\i14|Add3~12_combout\ & !\i14|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~12_combout\,
	datad => VCC,
	cin => \i14|Add0~11\,
	combout => \i14|Add0~12_combout\,
	cout => \i14|Add0~13\);

-- Location: LCCOMB_X38_Y20_N2
\i14|func_op[8]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[8]~33_combout\ = (\i14|func_op[4]~6_combout\ & (((!\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[4]~6_combout\ & ((\i14|func_op[17]~7_combout\ & (!\i14|NotAnd_A_B~20_combout\)) # (!\i14|func_op[17]~7_combout\ & ((\i14|Add0~12_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~20_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|Add0~12_combout\,
	combout => \i14|func_op[8]~33_combout\);

-- Location: LCCOMB_X38_Y20_N4
\i14|func_op[8]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[8]~34_combout\ = (\i14|func_op[4]~6_combout\ & ((\i14|func_op[8]~33_combout\ & ((\i12|Y[6]~37_combout\))) # (!\i14|func_op[8]~33_combout\ & ((\i13|Y[6]~27_combout\) # (!\i12|Y[6]~37_combout\))))) # (!\i14|func_op[4]~6_combout\ & 
-- (((\i14|func_op[8]~33_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[6]~27_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i14|func_op[8]~33_combout\,
	datad => \i12|Y[6]~37_combout\,
	combout => \i14|func_op[8]~34_combout\);

-- Location: LCCOMB_X40_Y21_N10
\i14|Add1~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~10_combout\ = (\i13|Y[5]~24_combout\ & ((\i12|Y[5]~33_combout\ & (!\i14|Add1~9\)) # (!\i12|Y[5]~33_combout\ & ((\i14|Add1~9\) # (GND))))) # (!\i13|Y[5]~24_combout\ & ((\i12|Y[5]~33_combout\ & (\i14|Add1~9\ & VCC)) # (!\i12|Y[5]~33_combout\ & 
-- (!\i14|Add1~9\))))
-- \i14|Add1~11\ = CARRY((\i13|Y[5]~24_combout\ & ((!\i14|Add1~9\) # (!\i12|Y[5]~33_combout\))) # (!\i13|Y[5]~24_combout\ & (!\i12|Y[5]~33_combout\ & !\i14|Add1~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[5]~24_combout\,
	datab => \i12|Y[5]~33_combout\,
	datad => VCC,
	cin => \i14|Add1~9\,
	combout => \i14|Add1~10_combout\,
	cout => \i14|Add1~11\);

-- Location: LCCOMB_X40_Y21_N12
\i14|Add1~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~12_combout\ = ((\i12|Y[6]~37_combout\ $ (\i13|Y[6]~27_combout\ $ (\i14|Add1~11\)))) # (GND)
-- \i14|Add1~13\ = CARRY((\i12|Y[6]~37_combout\ & ((!\i14|Add1~11\) # (!\i13|Y[6]~27_combout\))) # (!\i12|Y[6]~37_combout\ & (!\i13|Y[6]~27_combout\ & !\i14|Add1~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[6]~37_combout\,
	datab => \i13|Y[6]~27_combout\,
	datad => VCC,
	cin => \i14|Add1~11\,
	combout => \i14|Add1~12_combout\,
	cout => \i14|Add1~13\);

-- Location: LCCOMB_X39_Y20_N2
\i14|func_op[8]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[8]~35_combout\ = (\i14|func_op[4]~5_combout\ & (((\i14|Add1~12_combout\) # (\i14|func_op[4]~82_combout\)))) # (!\i14|func_op[4]~5_combout\ & (\i14|func_op[8]~34_combout\ & ((!\i14|func_op[4]~82_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~5_combout\,
	datab => \i14|func_op[8]~34_combout\,
	datac => \i14|Add1~12_combout\,
	datad => \i14|func_op[4]~82_combout\,
	combout => \i14|func_op[8]~35_combout\);

-- Location: LCCOMB_X39_Y21_N8
\i14|Add2~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~8_combout\ = (\i14|Add1~8_combout\ & (\i14|Add2~7\ $ (GND))) # (!\i14|Add1~8_combout\ & (!\i14|Add2~7\ & VCC))
-- \i14|Add2~9\ = CARRY((\i14|Add1~8_combout\ & !\i14|Add2~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~8_combout\,
	datad => VCC,
	cin => \i14|Add2~7\,
	combout => \i14|Add2~8_combout\,
	cout => \i14|Add2~9\);

-- Location: LCCOMB_X39_Y21_N10
\i14|Add2~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~10_combout\ = (\i14|Add1~10_combout\ & (!\i14|Add2~9\)) # (!\i14|Add1~10_combout\ & ((\i14|Add2~9\) # (GND)))
-- \i14|Add2~11\ = CARRY((!\i14|Add2~9\) # (!\i14|Add1~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~10_combout\,
	datad => VCC,
	cin => \i14|Add2~9\,
	combout => \i14|Add2~10_combout\,
	cout => \i14|Add2~11\);

-- Location: LCCOMB_X39_Y21_N12
\i14|Add2~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~12_combout\ = (\i14|Add1~12_combout\ & (\i14|Add2~11\ $ (GND))) # (!\i14|Add1~12_combout\ & (!\i14|Add2~11\ & VCC))
-- \i14|Add2~13\ = CARRY((\i14|Add1~12_combout\ & !\i14|Add2~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~12_combout\,
	datad => VCC,
	cin => \i14|Add2~11\,
	combout => \i14|Add2~12_combout\,
	cout => \i14|Add2~13\);

-- Location: LCCOMB_X39_Y20_N20
\i14|func_op[8]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[8]~36_combout\ = (\i14|func_op[4]~82_combout\ & ((\i14|func_op[8]~35_combout\ & (\i14|Add2~12_combout\)) # (!\i14|func_op[8]~35_combout\ & ((\i14|Add3~12_combout\))))) # (!\i14|func_op[4]~82_combout\ & (\i14|func_op[8]~35_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~82_combout\,
	datab => \i14|func_op[8]~35_combout\,
	datac => \i14|Add2~12_combout\,
	datad => \i14|Add3~12_combout\,
	combout => \i14|func_op[8]~36_combout\);

-- Location: LCCOMB_X40_Y18_N18
\i14|func_op[8]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(8) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[8]~36_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[8]~36_combout\,
	datab => \i14|func_op\(8),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(8));

-- Location: LCCOMB_X40_Y18_N28
\i12|Y[6]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[6]~35_combout\ = (\i12|Y[12]~5_combout\ & (\i12|Y[12]~10_combout\)) # (!\i12|Y[12]~5_combout\ & ((\i12|Y[12]~10_combout\ & ((\i14|func_op\(8)))) # (!\i12|Y[12]~10_combout\ & (\i17|Y[6]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i12|Y[12]~10_combout\,
	datac => \i17|Y[6]~6_combout\,
	datad => \i14|func_op\(8),
	combout => \i12|Y[6]~35_combout\);

-- Location: LCCOMB_X40_Y18_N26
\i12|Y[6]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[6]~36_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[6]~35_combout\ & ((\i18|mux_output_s\(6)))) # (!\i12|Y[6]~35_combout\ & (\i7|D1_output_s\(6))))) # (!\i12|Y[12]~5_combout\ & (((\i12|Y[6]~35_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i7|D1_output_s\(6),
	datac => \i18|mux_output_s\(6),
	datad => \i12|Y[6]~35_combout\,
	combout => \i12|Y[6]~36_combout\);

-- Location: LCCOMB_X46_Y18_N24
\i12|Y[6]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[6]~34_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i7|instr_8_0_s\(6)))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & 
-- (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a5\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a5\,
	datab => \i7|instr_8_0_s\(6),
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	combout => \i12|Y[6]~34_combout\);

-- Location: LCCOMB_X40_Y18_N10
\i12|Y[6]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[6]~37_combout\ = (\i12|Y[6]~34_combout\) # ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i12|Y[6]~36_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datac => \i12|Y[6]~36_combout\,
	datad => \i12|Y[6]~34_combout\,
	combout => \i12|Y[6]~37_combout\);

-- Location: LCCOMB_X40_Y21_N14
\i14|Add1~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~14_combout\ = (\i12|Y[7]~41_combout\ & ((\i13|Y[7]~30_combout\ & (!\i14|Add1~13\)) # (!\i13|Y[7]~30_combout\ & (\i14|Add1~13\ & VCC)))) # (!\i12|Y[7]~41_combout\ & ((\i13|Y[7]~30_combout\ & ((\i14|Add1~13\) # (GND))) # (!\i13|Y[7]~30_combout\ & 
-- (!\i14|Add1~13\))))
-- \i14|Add1~15\ = CARRY((\i12|Y[7]~41_combout\ & (\i13|Y[7]~30_combout\ & !\i14|Add1~13\)) # (!\i12|Y[7]~41_combout\ & ((\i13|Y[7]~30_combout\) # (!\i14|Add1~13\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[7]~41_combout\,
	datab => \i13|Y[7]~30_combout\,
	datad => VCC,
	cin => \i14|Add1~13\,
	combout => \i14|Add1~14_combout\,
	cout => \i14|Add1~15\);

-- Location: LCCOMB_X38_Y20_N22
\i14|func_op[9]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[9]~37_combout\ = (\i14|func_op[17]~7_combout\ & ((\i14|func_op[4]~6_combout\ $ (!\i13|Y[7]~30_combout\)) # (!\i12|Y[7]~41_combout\))) # (!\i14|func_op[17]~7_combout\ & (((\i14|func_op[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[7]~41_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i13|Y[7]~30_combout\,
	datad => \i14|func_op[17]~7_combout\,
	combout => \i14|func_op[9]~37_combout\);

-- Location: LCCOMB_X42_Y20_N14
\i14|Add3~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~14_combout\ = (\i12|Y[7]~41_combout\ & ((\i13|Y[7]~30_combout\ & (\i14|Add3~13\ & VCC)) # (!\i13|Y[7]~30_combout\ & (!\i14|Add3~13\)))) # (!\i12|Y[7]~41_combout\ & ((\i13|Y[7]~30_combout\ & (!\i14|Add3~13\)) # (!\i13|Y[7]~30_combout\ & 
-- ((\i14|Add3~13\) # (GND)))))
-- \i14|Add3~15\ = CARRY((\i12|Y[7]~41_combout\ & (!\i13|Y[7]~30_combout\ & !\i14|Add3~13\)) # (!\i12|Y[7]~41_combout\ & ((!\i14|Add3~13\) # (!\i13|Y[7]~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[7]~41_combout\,
	datab => \i13|Y[7]~30_combout\,
	datad => VCC,
	cin => \i14|Add3~13\,
	combout => \i14|Add3~14_combout\,
	cout => \i14|Add3~15\);

-- Location: LCCOMB_X41_Y20_N14
\i14|Add0~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~14_combout\ = (\i14|Add3~14_combout\ & (!\i14|Add0~13\)) # (!\i14|Add3~14_combout\ & ((\i14|Add0~13\) # (GND)))
-- \i14|Add0~15\ = CARRY((!\i14|Add0~13\) # (!\i14|Add3~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~14_combout\,
	datad => VCC,
	cin => \i14|Add0~13\,
	combout => \i14|Add0~14_combout\,
	cout => \i14|Add0~15\);

-- Location: LCCOMB_X39_Y20_N22
\i14|func_op[9]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[9]~38_combout\ = (\i14|func_op[9]~37_combout\ & ((\i12|Y[7]~41_combout\) # ((\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[9]~37_combout\ & (((!\i14|func_op[17]~7_combout\ & \i14|Add0~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[7]~41_combout\,
	datab => \i14|func_op[9]~37_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|Add0~14_combout\,
	combout => \i14|func_op[9]~38_combout\);

-- Location: LCCOMB_X39_Y20_N24
\i14|func_op[9]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[9]~39_combout\ = (\i14|func_op[4]~5_combout\ & (((\i14|func_op[4]~82_combout\)))) # (!\i14|func_op[4]~5_combout\ & ((\i14|func_op[4]~82_combout\ & ((\i14|Add3~14_combout\))) # (!\i14|func_op[4]~82_combout\ & (\i14|func_op[9]~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[9]~38_combout\,
	datab => \i14|Add3~14_combout\,
	datac => \i14|func_op[4]~5_combout\,
	datad => \i14|func_op[4]~82_combout\,
	combout => \i14|func_op[9]~39_combout\);

-- Location: LCCOMB_X39_Y21_N14
\i14|Add2~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~14_combout\ = (\i14|Add1~14_combout\ & (!\i14|Add2~13\)) # (!\i14|Add1~14_combout\ & ((\i14|Add2~13\) # (GND)))
-- \i14|Add2~15\ = CARRY((!\i14|Add2~13\) # (!\i14|Add1~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~14_combout\,
	datad => VCC,
	cin => \i14|Add2~13\,
	combout => \i14|Add2~14_combout\,
	cout => \i14|Add2~15\);

-- Location: LCCOMB_X39_Y20_N10
\i14|func_op[9]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[9]~40_combout\ = (\i14|func_op[9]~39_combout\ & (((\i14|Add2~14_combout\) # (!\i14|func_op[4]~5_combout\)))) # (!\i14|func_op[9]~39_combout\ & (\i14|Add1~14_combout\ & (\i14|func_op[4]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~14_combout\,
	datab => \i14|func_op[9]~39_combout\,
	datac => \i14|func_op[4]~5_combout\,
	datad => \i14|Add2~14_combout\,
	combout => \i14|func_op[9]~40_combout\);

-- Location: LCCOMB_X40_Y18_N14
\i14|func_op[9]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(9) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[9]~40_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[9]~40_combout\,
	datac => \i14|func_op\(9),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(9));

-- Location: FF_X40_Y18_N23
\i15|ALU_output_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i14|func_op\(9),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(7));

-- Location: LCCOMB_X45_Y20_N4
\i17|Y[7]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[7]~7_combout\ = (\i15|sel_lines_s\(11) & ((\i15|ALU_output_s\(7)))) # (!\i15|sel_lines_s\(11) & (\i16|mem_out[7]~30_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|mem_out[7]~30_combout\,
	datac => \i15|ALU_output_s\(7),
	datad => \i15|sel_lines_s\(11),
	combout => \i17|Y[7]~7_combout\);

-- Location: FF_X44_Y21_N17
\i18|mux_output_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[7]~7_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(7));

-- Location: LCCOMB_X45_Y20_N20
\i6|R8|F8|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F8|F1|B~0_combout\ = (\i18|mux_output_s\(7) & !\Reset~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|mux_output_s\(7),
	datab => \Reset~input_o\,
	combout => \i6|R8|F8|F1|B~0_combout\);

-- Location: FF_X47_Y20_N13
\i6|R7|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F8|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F8|F1|B~q\);

-- Location: LCCOMB_X46_Y16_N0
\i6|mux1|Y[7]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[7]~33_combout\ = (\i6|mux1|Y[10]~3_combout\ & (((\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[10]~2_combout\ & (\i6|R6|F8|F1|B~q\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|R2|F8|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F8|F1|B~q\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F8|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[7]~33_combout\);

-- Location: LCCOMB_X46_Y16_N18
\i6|mux1|Y[7]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[7]~34_combout\ = (\i6|mux1|Y[7]~33_combout\ & (((\i6|R4|F8|F1|B~q\) # (!\i6|mux1|Y[10]~3_combout\)))) # (!\i6|mux1|Y[7]~33_combout\ & (\i6|R5|F8|F1|B~q\ & ((\i6|mux1|Y[10]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[7]~33_combout\,
	datab => \i6|R5|F8|F1|B~q\,
	datac => \i6|R4|F8|F1|B~q\,
	datad => \i6|mux1|Y[10]~3_combout\,
	combout => \i6|mux1|Y[7]~34_combout\);

-- Location: LCCOMB_X46_Y19_N8
\i6|mux1|Y[7]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[7]~35_combout\ = (\i6|mux1|Y[10]~1_combout\ & (\i6|mux1|Y[10]~0_combout\)) # (!\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[10]~0_combout\ & (\i6|R8|F8|F1|B~q\)) # (!\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[7]~34_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|mux1|Y[10]~0_combout\,
	datac => \i6|R8|F8|F1|B~q\,
	datad => \i6|mux1|Y[7]~34_combout\,
	combout => \i6|mux1|Y[7]~35_combout\);

-- Location: LCCOMB_X46_Y19_N10
\i6|mux1|Y[7]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[7]~36_combout\ = (\i6|mux1|Y[7]~35_combout\ & ((\i6|R7|F8|F1|B~q\) # ((!\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[7]~35_combout\ & (((\i6|R3|F8|F1|B~q\ & \i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F8|F1|B~q\,
	datab => \i6|R3|F8|F1|B~q\,
	datac => \i6|mux1|Y[7]~35_combout\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[7]~36_combout\);

-- Location: LCCOMB_X46_Y19_N2
\i6|mux1|Y[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(7) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[7]~36_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y\(7),
	datac => \i6|mux1|Y[7]~36_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(7));

-- Location: FF_X45_Y20_N1
\i7|D1_output_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(7),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(7));

-- Location: LCCOMB_X45_Y20_N8
\i12|Y[7]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[7]~39_combout\ = (\i12|Y[12]~5_combout\ & ((\i7|D1_output_s\(7)) # ((\i12|Y[12]~10_combout\)))) # (!\i12|Y[12]~5_combout\ & (((\i17|Y[7]~7_combout\ & !\i12|Y[12]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i7|D1_output_s\(7),
	datac => \i17|Y[7]~7_combout\,
	datad => \i12|Y[12]~10_combout\,
	combout => \i12|Y[7]~39_combout\);

-- Location: LCCOMB_X45_Y20_N6
\i12|Y[7]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[7]~40_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[7]~39_combout\ & (\i18|mux_output_s\(7))) # (!\i12|Y[7]~39_combout\ & ((\i14|func_op\(9)))))) # (!\i12|Y[12]~10_combout\ & (\i12|Y[7]~39_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[7]~39_combout\,
	datac => \i18|mux_output_s\(7),
	datad => \i14|func_op\(9),
	combout => \i12|Y[7]~40_combout\);

-- Location: LCCOMB_X47_Y18_N30
\i12|Y[7]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[7]~38_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & (\i7|instr_8_0_s\(7))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & 
-- ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a6\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datac => \i7|instr_8_0_s\(7),
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a6\,
	combout => \i12|Y[7]~38_combout\);

-- Location: LCCOMB_X45_Y20_N28
\i12|Y[7]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[7]~41_combout\ = (\i12|Y[7]~38_combout\) # ((\i12|Y[7]~40_combout\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & !\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[7]~40_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i12|Y[7]~38_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	combout => \i12|Y[7]~41_combout\);

-- Location: LCCOMB_X42_Y20_N16
\i14|Add3~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~16_combout\ = ((\i12|Y[8]~45_combout\ $ (\i13|Y[8]~33_combout\ $ (!\i14|Add3~15\)))) # (GND)
-- \i14|Add3~17\ = CARRY((\i12|Y[8]~45_combout\ & ((\i13|Y[8]~33_combout\) # (!\i14|Add3~15\))) # (!\i12|Y[8]~45_combout\ & (\i13|Y[8]~33_combout\ & !\i14|Add3~15\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[8]~45_combout\,
	datab => \i13|Y[8]~33_combout\,
	datad => VCC,
	cin => \i14|Add3~15\,
	combout => \i14|Add3~16_combout\,
	cout => \i14|Add3~17\);

-- Location: LCCOMB_X42_Y20_N18
\i14|Add3~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~18_combout\ = (\i13|Y[9]~36_combout\ & ((\i12|Y[9]~48_combout\ & (\i14|Add3~17\ & VCC)) # (!\i12|Y[9]~48_combout\ & (!\i14|Add3~17\)))) # (!\i13|Y[9]~36_combout\ & ((\i12|Y[9]~48_combout\ & (!\i14|Add3~17\)) # (!\i12|Y[9]~48_combout\ & 
-- ((\i14|Add3~17\) # (GND)))))
-- \i14|Add3~19\ = CARRY((\i13|Y[9]~36_combout\ & (!\i12|Y[9]~48_combout\ & !\i14|Add3~17\)) # (!\i13|Y[9]~36_combout\ & ((!\i14|Add3~17\) # (!\i12|Y[9]~48_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~36_combout\,
	datab => \i12|Y[9]~48_combout\,
	datad => VCC,
	cin => \i14|Add3~17\,
	combout => \i14|Add3~18_combout\,
	cout => \i14|Add3~19\);

-- Location: LCCOMB_X42_Y20_N20
\i14|Add3~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~20_combout\ = ((\i12|Y[10]~51_combout\ $ (\i13|Y[10]~39_combout\ $ (!\i14|Add3~19\)))) # (GND)
-- \i14|Add3~21\ = CARRY((\i12|Y[10]~51_combout\ & ((\i13|Y[10]~39_combout\) # (!\i14|Add3~19\))) # (!\i12|Y[10]~51_combout\ & (\i13|Y[10]~39_combout\ & !\i14|Add3~19\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[10]~51_combout\,
	datab => \i13|Y[10]~39_combout\,
	datad => VCC,
	cin => \i14|Add3~19\,
	combout => \i14|Add3~20_combout\,
	cout => \i14|Add3~21\);

-- Location: LCCOMB_X45_Y21_N18
\i14|NotAnd_A_B~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~23_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i12|Y[10]~51_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[10]~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i13|Y[10]~38_combout\,
	datad => \i12|Y[10]~51_combout\,
	combout => \i14|NotAnd_A_B~23_combout\);

-- Location: LCCOMB_X41_Y20_N16
\i14|Add0~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~16_combout\ = (\i14|Add3~16_combout\ & (\i14|Add0~15\ $ (GND))) # (!\i14|Add3~16_combout\ & (!\i14|Add0~15\ & VCC))
-- \i14|Add0~17\ = CARRY((\i14|Add3~16_combout\ & !\i14|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~16_combout\,
	datad => VCC,
	cin => \i14|Add0~15\,
	combout => \i14|Add0~16_combout\,
	cout => \i14|Add0~17\);

-- Location: LCCOMB_X41_Y20_N18
\i14|Add0~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~18_combout\ = (\i14|Add3~18_combout\ & (!\i14|Add0~17\)) # (!\i14|Add3~18_combout\ & ((\i14|Add0~17\) # (GND)))
-- \i14|Add0~19\ = CARRY((!\i14|Add0~17\) # (!\i14|Add3~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~18_combout\,
	datad => VCC,
	cin => \i14|Add0~17\,
	combout => \i14|Add0~18_combout\,
	cout => \i14|Add0~19\);

-- Location: LCCOMB_X41_Y20_N20
\i14|Add0~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~20_combout\ = (\i14|Add3~20_combout\ & (\i14|Add0~19\ $ (GND))) # (!\i14|Add3~20_combout\ & (!\i14|Add0~19\ & VCC))
-- \i14|Add0~21\ = CARRY((\i14|Add3~20_combout\ & !\i14|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~20_combout\,
	datad => VCC,
	cin => \i14|Add0~19\,
	combout => \i14|Add0~20_combout\,
	cout => \i14|Add0~21\);

-- Location: LCCOMB_X39_Y19_N20
\i14|func_op[17]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~46_combout\ = (\i7|opcode_s\(1)) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datac => \i7|opcode_s\(1),
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\,
	combout => \i14|func_op[17]~46_combout\);

-- Location: LCCOMB_X41_Y21_N10
\i14|func_op[12]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[12]~52_combout\ = (\i14|func_op[17]~45_combout\ & ((\i14|func_op[17]~46_combout\ & (!\i14|NotAnd_A_B~23_combout\)) # (!\i14|func_op[17]~46_combout\ & ((\i14|Add0~20_combout\))))) # (!\i14|func_op[17]~45_combout\ & 
-- (((!\i14|func_op[17]~46_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~23_combout\,
	datab => \i14|func_op[17]~45_combout\,
	datac => \i14|Add0~20_combout\,
	datad => \i14|func_op[17]~46_combout\,
	combout => \i14|func_op[12]~52_combout\);

-- Location: LCCOMB_X40_Y21_N16
\i14|Add1~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~16_combout\ = ((\i12|Y[8]~45_combout\ $ (\i13|Y[8]~33_combout\ $ (\i14|Add1~15\)))) # (GND)
-- \i14|Add1~17\ = CARRY((\i12|Y[8]~45_combout\ & ((!\i14|Add1~15\) # (!\i13|Y[8]~33_combout\))) # (!\i12|Y[8]~45_combout\ & (!\i13|Y[8]~33_combout\ & !\i14|Add1~15\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[8]~45_combout\,
	datab => \i13|Y[8]~33_combout\,
	datad => VCC,
	cin => \i14|Add1~15\,
	combout => \i14|Add1~16_combout\,
	cout => \i14|Add1~17\);

-- Location: LCCOMB_X40_Y21_N18
\i14|Add1~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~18_combout\ = (\i13|Y[9]~36_combout\ & ((\i12|Y[9]~48_combout\ & (!\i14|Add1~17\)) # (!\i12|Y[9]~48_combout\ & ((\i14|Add1~17\) # (GND))))) # (!\i13|Y[9]~36_combout\ & ((\i12|Y[9]~48_combout\ & (\i14|Add1~17\ & VCC)) # (!\i12|Y[9]~48_combout\ & 
-- (!\i14|Add1~17\))))
-- \i14|Add1~19\ = CARRY((\i13|Y[9]~36_combout\ & ((!\i14|Add1~17\) # (!\i12|Y[9]~48_combout\))) # (!\i13|Y[9]~36_combout\ & (!\i12|Y[9]~48_combout\ & !\i14|Add1~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~36_combout\,
	datab => \i12|Y[9]~48_combout\,
	datad => VCC,
	cin => \i14|Add1~17\,
	combout => \i14|Add1~18_combout\,
	cout => \i14|Add1~19\);

-- Location: LCCOMB_X40_Y21_N20
\i14|Add1~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~20_combout\ = ((\i13|Y[10]~39_combout\ $ (\i12|Y[10]~51_combout\ $ (\i14|Add1~19\)))) # (GND)
-- \i14|Add1~21\ = CARRY((\i13|Y[10]~39_combout\ & (\i12|Y[10]~51_combout\ & !\i14|Add1~19\)) # (!\i13|Y[10]~39_combout\ & ((\i12|Y[10]~51_combout\) # (!\i14|Add1~19\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[10]~39_combout\,
	datab => \i12|Y[10]~51_combout\,
	datad => VCC,
	cin => \i14|Add1~19\,
	combout => \i14|Add1~20_combout\,
	cout => \i14|Add1~21\);

-- Location: LCCOMB_X39_Y21_N16
\i14|Add2~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~16_combout\ = (\i14|Add1~16_combout\ & (\i14|Add2~15\ $ (GND))) # (!\i14|Add1~16_combout\ & (!\i14|Add2~15\ & VCC))
-- \i14|Add2~17\ = CARRY((\i14|Add1~16_combout\ & !\i14|Add2~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~16_combout\,
	datad => VCC,
	cin => \i14|Add2~15\,
	combout => \i14|Add2~16_combout\,
	cout => \i14|Add2~17\);

-- Location: LCCOMB_X39_Y21_N18
\i14|Add2~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~18_combout\ = (\i14|Add1~18_combout\ & (!\i14|Add2~17\)) # (!\i14|Add1~18_combout\ & ((\i14|Add2~17\) # (GND)))
-- \i14|Add2~19\ = CARRY((!\i14|Add2~17\) # (!\i14|Add1~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~18_combout\,
	datad => VCC,
	cin => \i14|Add2~17\,
	combout => \i14|Add2~18_combout\,
	cout => \i14|Add2~19\);

-- Location: LCCOMB_X39_Y21_N20
\i14|Add2~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~20_combout\ = (\i14|Add1~20_combout\ & (\i14|Add2~19\ $ (GND))) # (!\i14|Add1~20_combout\ & (!\i14|Add2~19\ & VCC))
-- \i14|Add2~21\ = CARRY((\i14|Add1~20_combout\ & !\i14|Add2~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~20_combout\,
	datad => VCC,
	cin => \i14|Add2~19\,
	combout => \i14|Add2~20_combout\,
	cout => \i14|Add2~21\);

-- Location: LCCOMB_X41_Y21_N16
\i14|func_op[12]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[12]~53_combout\ = (\i14|func_op[12]~52_combout\ & ((\i14|Add1~20_combout\) # ((!\i14|func_op[4]~4_combout\)))) # (!\i14|func_op[12]~52_combout\ & (((\i14|Add2~20_combout\ & \i14|func_op[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[12]~52_combout\,
	datab => \i14|Add1~20_combout\,
	datac => \i14|Add2~20_combout\,
	datad => \i14|func_op[4]~4_combout\,
	combout => \i14|func_op[12]~53_combout\);

-- Location: LCCOMB_X41_Y21_N18
\i14|func_op[12]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[12]~54_combout\ = (\i14|func_op[17]~49_combout\ & ((\i13|Y[10]~39_combout\) # ((!\i12|Y[10]~51_combout\)))) # (!\i14|func_op[17]~49_combout\ & (((\i14|func_op[12]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[10]~39_combout\,
	datab => \i14|func_op[12]~53_combout\,
	datac => \i12|Y[10]~51_combout\,
	datad => \i14|func_op[17]~49_combout\,
	combout => \i14|func_op[12]~54_combout\);

-- Location: LCCOMB_X41_Y21_N20
\i14|func_op[12]~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[12]~55_combout\ = (\i14|func_op[4]~3_combout\ & (\i14|Add3~20_combout\)) # (!\i14|func_op[4]~3_combout\ & ((\i14|func_op[12]~54_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~20_combout\,
	datab => \i14|func_op[4]~3_combout\,
	datad => \i14|func_op[12]~54_combout\,
	combout => \i14|func_op[12]~55_combout\);

-- Location: LCCOMB_X42_Y17_N14
\i14|func_op[12]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(12) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[12]~55_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[12]~55_combout\,
	datab => \i14|func_op\(12),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(12));

-- Location: LCCOMB_X45_Y21_N26
\i12|Y[10]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[10]~49_combout\ = (\i12|Y[12]~10_combout\ & ((\i14|func_op\(12)) # ((\i12|Y[12]~5_combout\)))) # (!\i12|Y[12]~10_combout\ & (((!\i12|Y[12]~5_combout\ & \i17|Y[10]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i14|func_op\(12),
	datac => \i12|Y[12]~5_combout\,
	datad => \i17|Y[10]~10_combout\,
	combout => \i12|Y[10]~49_combout\);

-- Location: LCCOMB_X45_Y21_N4
\i12|Y[10]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[10]~50_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[10]~49_combout\ & ((\i18|mux_output_s\(10)))) # (!\i12|Y[10]~49_combout\ & (\i7|D1_output_s\(10))))) # (!\i12|Y[12]~5_combout\ & (((\i12|Y[10]~49_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i7|D1_output_s\(10),
	datac => \i12|Y[10]~49_combout\,
	datad => \i18|mux_output_s\(10),
	combout => \i12|Y[10]~50_combout\);

-- Location: LCCOMB_X45_Y21_N2
\i12|Y[10]~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[10]~51_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a16\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[10]~50_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a16\,
	datac => \i12|Y[10]~50_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	combout => \i12|Y[10]~51_combout\);

-- Location: LCCOMB_X42_Y20_N22
\i14|Add3~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~22_combout\ = (\i12|Y[11]~54_combout\ & ((\i13|Y[11]~42_combout\ & (\i14|Add3~21\ & VCC)) # (!\i13|Y[11]~42_combout\ & (!\i14|Add3~21\)))) # (!\i12|Y[11]~54_combout\ & ((\i13|Y[11]~42_combout\ & (!\i14|Add3~21\)) # (!\i13|Y[11]~42_combout\ & 
-- ((\i14|Add3~21\) # (GND)))))
-- \i14|Add3~23\ = CARRY((\i12|Y[11]~54_combout\ & (!\i13|Y[11]~42_combout\ & !\i14|Add3~21\)) # (!\i12|Y[11]~54_combout\ & ((!\i14|Add3~21\) # (!\i13|Y[11]~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[11]~54_combout\,
	datab => \i13|Y[11]~42_combout\,
	datad => VCC,
	cin => \i14|Add3~21\,
	combout => \i14|Add3~22_combout\,
	cout => \i14|Add3~23\);

-- Location: LCCOMB_X41_Y20_N22
\i14|Add0~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~22_combout\ = (\i14|Add3~22_combout\ & (!\i14|Add0~21\)) # (!\i14|Add3~22_combout\ & ((\i14|Add0~21\) # (GND)))
-- \i14|Add0~23\ = CARRY((!\i14|Add0~21\) # (!\i14|Add3~22_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~22_combout\,
	datad => VCC,
	cin => \i14|Add0~21\,
	combout => \i14|Add0~22_combout\,
	cout => \i14|Add0~23\);

-- Location: LCCOMB_X41_Y21_N22
\i14|func_op[13]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[13]~56_combout\ = (\i14|func_op[17]~45_combout\ & ((\i14|func_op[17]~46_combout\ & (!\i14|NotAnd_A_B~24_combout\)) # (!\i14|func_op[17]~46_combout\ & ((\i14|Add0~22_combout\))))) # (!\i14|func_op[17]~45_combout\ & 
-- (((!\i14|func_op[17]~46_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~24_combout\,
	datab => \i14|func_op[17]~45_combout\,
	datac => \i14|Add0~22_combout\,
	datad => \i14|func_op[17]~46_combout\,
	combout => \i14|func_op[13]~56_combout\);

-- Location: LCCOMB_X40_Y21_N22
\i14|Add1~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~22_combout\ = (\i13|Y[11]~42_combout\ & ((\i12|Y[11]~54_combout\ & (!\i14|Add1~21\)) # (!\i12|Y[11]~54_combout\ & ((\i14|Add1~21\) # (GND))))) # (!\i13|Y[11]~42_combout\ & ((\i12|Y[11]~54_combout\ & (\i14|Add1~21\ & VCC)) # 
-- (!\i12|Y[11]~54_combout\ & (!\i14|Add1~21\))))
-- \i14|Add1~23\ = CARRY((\i13|Y[11]~42_combout\ & ((!\i14|Add1~21\) # (!\i12|Y[11]~54_combout\))) # (!\i13|Y[11]~42_combout\ & (!\i12|Y[11]~54_combout\ & !\i14|Add1~21\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[11]~42_combout\,
	datab => \i12|Y[11]~54_combout\,
	datad => VCC,
	cin => \i14|Add1~21\,
	combout => \i14|Add1~22_combout\,
	cout => \i14|Add1~23\);

-- Location: LCCOMB_X39_Y21_N22
\i14|Add2~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~22_combout\ = (\i14|Add1~22_combout\ & (!\i14|Add2~21\)) # (!\i14|Add1~22_combout\ & ((\i14|Add2~21\) # (GND)))
-- \i14|Add2~23\ = CARRY((!\i14|Add2~21\) # (!\i14|Add1~22_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~22_combout\,
	datad => VCC,
	cin => \i14|Add2~21\,
	combout => \i14|Add2~22_combout\,
	cout => \i14|Add2~23\);

-- Location: LCCOMB_X41_Y21_N28
\i14|func_op[13]~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[13]~57_combout\ = (\i14|func_op[13]~56_combout\ & ((\i14|Add1~22_combout\) # ((!\i14|func_op[4]~4_combout\)))) # (!\i14|func_op[13]~56_combout\ & (((\i14|Add2~22_combout\ & \i14|func_op[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[13]~56_combout\,
	datab => \i14|Add1~22_combout\,
	datac => \i14|Add2~22_combout\,
	datad => \i14|func_op[4]~4_combout\,
	combout => \i14|func_op[13]~57_combout\);

-- Location: LCCOMB_X42_Y19_N22
\i14|Z~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~41_combout\ = (\i12|Y[11]~54_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\) # ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & !\i13|Y[11]~41_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i12|Y[11]~54_combout\,
	datac => \i13|Y[11]~41_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i14|Z~41_combout\);

-- Location: LCCOMB_X43_Y19_N0
\i14|func_op[13]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[13]~58_combout\ = (!\i14|func_op[4]~3_combout\ & ((\i14|func_op[17]~49_combout\ & ((!\i14|Z~41_combout\))) # (!\i14|func_op[17]~49_combout\ & (\i14|func_op[13]~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[17]~49_combout\,
	datab => \i14|func_op[13]~57_combout\,
	datac => \i14|Z~41_combout\,
	datad => \i14|func_op[4]~3_combout\,
	combout => \i14|func_op[13]~58_combout\);

-- Location: LCCOMB_X43_Y19_N18
\i14|func_op[13]~59\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[13]~59_combout\ = (\i14|func_op[13]~58_combout\) # ((\i14|func_op[4]~3_combout\ & \i14|Add3~22_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|func_op[4]~3_combout\,
	datac => \i14|func_op[13]~58_combout\,
	datad => \i14|Add3~22_combout\,
	combout => \i14|func_op[13]~59_combout\);

-- Location: LCCOMB_X43_Y19_N22
\i14|func_op[13]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(13) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[13]~59_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(13),
	datac => \i14|func_op[13]~59_combout\,
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(13));

-- Location: LCCOMB_X43_Y16_N2
\i6|mux1|Y[11]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[11]~49_combout\ = (\i6|mux1|Y[10]~3_combout\ & (((\i6|R5|F12|F1|B~q\) # (\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & (\i6|R2|F12|F1|B~q\ & ((!\i6|mux1|Y[10]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F12|F1|B~q\,
	datab => \i6|R5|F12|F1|B~q\,
	datac => \i6|mux1|Y[10]~3_combout\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[11]~49_combout\);

-- Location: LCCOMB_X43_Y16_N18
\i6|mux1|Y[11]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[11]~50_combout\ = (\i6|mux1|Y[11]~49_combout\ & ((\i6|R4|F12|F1|B~q\) # ((!\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[11]~49_combout\ & (((\i6|mux1|Y[10]~2_combout\ & \i6|R6|F12|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F12|F1|B~q\,
	datab => \i6|mux1|Y[11]~49_combout\,
	datac => \i6|mux1|Y[10]~2_combout\,
	datad => \i6|R6|F12|F1|B~q\,
	combout => \i6|mux1|Y[11]~50_combout\);

-- Location: LCCOMB_X43_Y19_N8
\i6|mux1|Y[11]~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[11]~51_combout\ = (\i6|mux1|Y[10]~0_combout\ & (((\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[10]~1_combout\ & ((\i6|R3|F12|F1|B~q\))) # (!\i6|mux1|Y[10]~1_combout\ & (\i6|mux1|Y[11]~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[11]~50_combout\,
	datab => \i6|mux1|Y[10]~0_combout\,
	datac => \i6|R3|F12|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[11]~51_combout\);

-- Location: LCCOMB_X43_Y19_N10
\i6|mux1|Y[11]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[11]~52_combout\ = (\i6|mux1|Y[11]~51_combout\ & ((\i6|R7|F12|F1|B~q\) # ((!\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[11]~51_combout\ & (((\i6|R8|F12|F1|B~q\ & \i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F12|F1|B~q\,
	datab => \i6|R8|F12|F1|B~q\,
	datac => \i6|mux1|Y[11]~51_combout\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[11]~52_combout\);

-- Location: LCCOMB_X43_Y19_N26
\i6|mux1|Y[11]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(11) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[11]~52_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[11]~52_combout\,
	datac => \i6|mux1|Y\(11),
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(11));

-- Location: FF_X43_Y19_N17
\i7|D1_output_s[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(11),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(11));

-- Location: LCCOMB_X43_Y19_N30
\i12|Y[11]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[11]~52_combout\ = (\i12|Y[12]~10_combout\ & (((\i12|Y[12]~5_combout\)))) # (!\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\ & (\i7|D1_output_s\(11))) # (!\i12|Y[12]~5_combout\ & ((\i17|Y[11]~11_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i7|D1_output_s\(11),
	datac => \i12|Y[12]~5_combout\,
	datad => \i17|Y[11]~11_combout\,
	combout => \i12|Y[11]~52_combout\);

-- Location: LCCOMB_X43_Y19_N4
\i12|Y[11]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[11]~53_combout\ = (\i12|Y[11]~52_combout\ & (((\i18|mux_output_s\(11)) # (!\i12|Y[12]~10_combout\)))) # (!\i12|Y[11]~52_combout\ & (\i14|func_op\(13) & ((\i12|Y[12]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(13),
	datab => \i18|mux_output_s\(11),
	datac => \i12|Y[11]~52_combout\,
	datad => \i12|Y[12]~10_combout\,
	combout => \i12|Y[11]~53_combout\);

-- Location: LCCOMB_X43_Y19_N14
\i12|Y[11]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[11]~54_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a17\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[11]~53_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a17\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i12|Y[11]~53_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	combout => \i12|Y[11]~54_combout\);

-- Location: LCCOMB_X42_Y20_N24
\i14|Add3~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~24_combout\ = ((\i12|Y[12]~57_combout\ $ (\i13|Y[12]~45_combout\ $ (!\i14|Add3~23\)))) # (GND)
-- \i14|Add3~25\ = CARRY((\i12|Y[12]~57_combout\ & ((\i13|Y[12]~45_combout\) # (!\i14|Add3~23\))) # (!\i12|Y[12]~57_combout\ & (\i13|Y[12]~45_combout\ & !\i14|Add3~23\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~57_combout\,
	datab => \i13|Y[12]~45_combout\,
	datad => VCC,
	cin => \i14|Add3~23\,
	combout => \i14|Add3~24_combout\,
	cout => \i14|Add3~25\);

-- Location: LCCOMB_X41_Y20_N24
\i14|Add0~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~24_combout\ = (\i14|Add3~24_combout\ & (\i14|Add0~23\ $ (GND))) # (!\i14|Add3~24_combout\ & (!\i14|Add0~23\ & VCC))
-- \i14|Add0~25\ = CARRY((\i14|Add3~24_combout\ & !\i14|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~24_combout\,
	datad => VCC,
	cin => \i14|Add0~23\,
	combout => \i14|Add0~24_combout\,
	cout => \i14|Add0~25\);

-- Location: LCCOMB_X41_Y19_N24
\i14|NotAnd_A_B~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~19_combout\ = (\i12|Y[12]~57_combout\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[12]~44_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i13|Y[12]~44_combout\,
	datac => \i12|Y[12]~57_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i14|NotAnd_A_B~19_combout\);

-- Location: LCCOMB_X40_Y22_N24
\i14|func_op[14]~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[14]~60_combout\ = (\i14|func_op[17]~46_combout\ & (((!\i14|NotAnd_A_B~19_combout\ & \i14|func_op[17]~45_combout\)))) # (!\i14|func_op[17]~46_combout\ & ((\i14|Add0~24_combout\) # ((!\i14|func_op[17]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add0~24_combout\,
	datab => \i14|func_op[17]~46_combout\,
	datac => \i14|NotAnd_A_B~19_combout\,
	datad => \i14|func_op[17]~45_combout\,
	combout => \i14|func_op[14]~60_combout\);

-- Location: LCCOMB_X40_Y21_N24
\i14|Add1~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~24_combout\ = ((\i13|Y[12]~45_combout\ $ (\i12|Y[12]~57_combout\ $ (\i14|Add1~23\)))) # (GND)
-- \i14|Add1~25\ = CARRY((\i13|Y[12]~45_combout\ & (\i12|Y[12]~57_combout\ & !\i14|Add1~23\)) # (!\i13|Y[12]~45_combout\ & ((\i12|Y[12]~57_combout\) # (!\i14|Add1~23\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[12]~45_combout\,
	datab => \i12|Y[12]~57_combout\,
	datad => VCC,
	cin => \i14|Add1~23\,
	combout => \i14|Add1~24_combout\,
	cout => \i14|Add1~25\);

-- Location: LCCOMB_X39_Y21_N24
\i14|Add2~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~24_combout\ = (\i14|Add1~24_combout\ & (\i14|Add2~23\ $ (GND))) # (!\i14|Add1~24_combout\ & (!\i14|Add2~23\ & VCC))
-- \i14|Add2~25\ = CARRY((\i14|Add1~24_combout\ & !\i14|Add2~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~24_combout\,
	datad => VCC,
	cin => \i14|Add2~23\,
	combout => \i14|Add2~24_combout\,
	cout => \i14|Add2~25\);

-- Location: LCCOMB_X40_Y22_N30
\i14|func_op[14]~61\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[14]~61_combout\ = (\i14|func_op[4]~4_combout\ & ((\i14|func_op[14]~60_combout\ & (\i14|Add1~24_combout\)) # (!\i14|func_op[14]~60_combout\ & ((\i14|Add2~24_combout\))))) # (!\i14|func_op[4]~4_combout\ & (\i14|func_op[14]~60_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~4_combout\,
	datab => \i14|func_op[14]~60_combout\,
	datac => \i14|Add1~24_combout\,
	datad => \i14|Add2~24_combout\,
	combout => \i14|func_op[14]~61_combout\);

-- Location: LCCOMB_X40_Y22_N20
\i14|func_op[14]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[14]~62_combout\ = (\i14|func_op[17]~49_combout\ & ((\i13|Y[12]~45_combout\) # ((!\i12|Y[12]~57_combout\)))) # (!\i14|func_op[17]~49_combout\ & (((\i14|func_op[14]~61_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[17]~49_combout\,
	datab => \i13|Y[12]~45_combout\,
	datac => \i12|Y[12]~57_combout\,
	datad => \i14|func_op[14]~61_combout\,
	combout => \i14|func_op[14]~62_combout\);

-- Location: LCCOMB_X40_Y19_N12
\i14|func_op[14]~63\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[14]~63_combout\ = (\i14|func_op[4]~3_combout\ & (\i14|Add3~24_combout\)) # (!\i14|func_op[4]~3_combout\ & ((\i14|func_op[14]~62_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~24_combout\,
	datab => \i14|func_op[4]~3_combout\,
	datac => \i14|func_op[14]~62_combout\,
	combout => \i14|func_op[14]~63_combout\);

-- Location: LCCOMB_X40_Y19_N14
\i14|func_op[14]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(14) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[14]~63_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|func_op[14]~63_combout\,
	datac => \i14|func_op\(14),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(14));

-- Location: LCCOMB_X40_Y19_N26
\i12|Y[12]~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~55_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\) # ((\i14|func_op\(14))))) # (!\i12|Y[12]~10_combout\ & (!\i12|Y[12]~5_combout\ & ((\i17|Y[12]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[12]~5_combout\,
	datac => \i14|func_op\(14),
	datad => \i17|Y[12]~12_combout\,
	combout => \i12|Y[12]~55_combout\);

-- Location: LCCOMB_X40_Y19_N0
\i12|Y[12]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~56_combout\ = (\i12|Y[12]~55_combout\ & (((\i18|mux_output_s\(12)) # (!\i12|Y[12]~5_combout\)))) # (!\i12|Y[12]~55_combout\ & (\i7|D1_output_s\(12) & ((\i12|Y[12]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~55_combout\,
	datab => \i7|D1_output_s\(12),
	datac => \i18|mux_output_s\(12),
	datad => \i12|Y[12]~5_combout\,
	combout => \i12|Y[12]~56_combout\);

-- Location: LCCOMB_X41_Y19_N8
\i12|Y[12]~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~57_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a18\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[12]~56_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a18\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i12|Y[12]~56_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	combout => \i12|Y[12]~57_combout\);

-- Location: LCCOMB_X42_Y20_N26
\i14|Add3~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~26_combout\ = (\i13|Y[13]~48_combout\ & ((\i12|Y[13]~60_combout\ & (\i14|Add3~25\ & VCC)) # (!\i12|Y[13]~60_combout\ & (!\i14|Add3~25\)))) # (!\i13|Y[13]~48_combout\ & ((\i12|Y[13]~60_combout\ & (!\i14|Add3~25\)) # (!\i12|Y[13]~60_combout\ & 
-- ((\i14|Add3~25\) # (GND)))))
-- \i14|Add3~27\ = CARRY((\i13|Y[13]~48_combout\ & (!\i12|Y[13]~60_combout\ & !\i14|Add3~25\)) # (!\i13|Y[13]~48_combout\ & ((!\i14|Add3~25\) # (!\i12|Y[13]~60_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[13]~48_combout\,
	datab => \i12|Y[13]~60_combout\,
	datad => VCC,
	cin => \i14|Add3~25\,
	combout => \i14|Add3~26_combout\,
	cout => \i14|Add3~27\);

-- Location: LCCOMB_X41_Y19_N28
\i14|NotAnd_A_B~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~25_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i12|Y[13]~60_combout\ & ((\i13|Y[13]~47_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datab => \i13|Y[13]~47_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i12|Y[13]~60_combout\,
	combout => \i14|NotAnd_A_B~25_combout\);

-- Location: LCCOMB_X41_Y20_N26
\i14|Add0~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~26_combout\ = (\i14|Add3~26_combout\ & (!\i14|Add0~25\)) # (!\i14|Add3~26_combout\ & ((\i14|Add0~25\) # (GND)))
-- \i14|Add0~27\ = CARRY((!\i14|Add0~25\) # (!\i14|Add3~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~26_combout\,
	datad => VCC,
	cin => \i14|Add0~25\,
	combout => \i14|Add0~26_combout\,
	cout => \i14|Add0~27\);

-- Location: LCCOMB_X40_Y22_N18
\i14|func_op[15]~64\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[15]~64_combout\ = (\i14|func_op[17]~46_combout\ & (!\i14|NotAnd_A_B~25_combout\ & ((\i14|func_op[17]~45_combout\)))) # (!\i14|func_op[17]~46_combout\ & (((\i14|Add0~26_combout\) # (!\i14|func_op[17]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~25_combout\,
	datab => \i14|func_op[17]~46_combout\,
	datac => \i14|Add0~26_combout\,
	datad => \i14|func_op[17]~45_combout\,
	combout => \i14|func_op[15]~64_combout\);

-- Location: LCCOMB_X40_Y21_N26
\i14|Add1~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~26_combout\ = (\i12|Y[13]~60_combout\ & ((\i13|Y[13]~48_combout\ & (!\i14|Add1~25\)) # (!\i13|Y[13]~48_combout\ & (\i14|Add1~25\ & VCC)))) # (!\i12|Y[13]~60_combout\ & ((\i13|Y[13]~48_combout\ & ((\i14|Add1~25\) # (GND))) # 
-- (!\i13|Y[13]~48_combout\ & (!\i14|Add1~25\))))
-- \i14|Add1~27\ = CARRY((\i12|Y[13]~60_combout\ & (\i13|Y[13]~48_combout\ & !\i14|Add1~25\)) # (!\i12|Y[13]~60_combout\ & ((\i13|Y[13]~48_combout\) # (!\i14|Add1~25\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[13]~60_combout\,
	datab => \i13|Y[13]~48_combout\,
	datad => VCC,
	cin => \i14|Add1~25\,
	combout => \i14|Add1~26_combout\,
	cout => \i14|Add1~27\);

-- Location: LCCOMB_X39_Y21_N26
\i14|Add2~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~26_combout\ = (\i14|Add1~26_combout\ & (!\i14|Add2~25\)) # (!\i14|Add1~26_combout\ & ((\i14|Add2~25\) # (GND)))
-- \i14|Add2~27\ = CARRY((!\i14|Add2~25\) # (!\i14|Add1~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~26_combout\,
	datad => VCC,
	cin => \i14|Add2~25\,
	combout => \i14|Add2~26_combout\,
	cout => \i14|Add2~27\);

-- Location: LCCOMB_X40_Y22_N4
\i14|func_op[15]~65\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[15]~65_combout\ = (\i14|func_op[4]~4_combout\ & ((\i14|func_op[15]~64_combout\ & (\i14|Add1~26_combout\)) # (!\i14|func_op[15]~64_combout\ & ((\i14|Add2~26_combout\))))) # (!\i14|func_op[4]~4_combout\ & (\i14|func_op[15]~64_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~4_combout\,
	datab => \i14|func_op[15]~64_combout\,
	datac => \i14|Add1~26_combout\,
	datad => \i14|Add2~26_combout\,
	combout => \i14|func_op[15]~65_combout\);

-- Location: LCCOMB_X40_Y22_N14
\i14|func_op[15]~66\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[15]~66_combout\ = (\i14|func_op[17]~49_combout\ & (((\i13|Y[13]~48_combout\)) # (!\i12|Y[13]~60_combout\))) # (!\i14|func_op[17]~49_combout\ & (((\i14|func_op[15]~65_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[13]~60_combout\,
	datab => \i13|Y[13]~48_combout\,
	datac => \i14|func_op[15]~65_combout\,
	datad => \i14|func_op[17]~49_combout\,
	combout => \i14|func_op[15]~66_combout\);

-- Location: LCCOMB_X44_Y20_N12
\i14|func_op[15]~67\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[15]~67_combout\ = (\i14|func_op[4]~3_combout\ & (\i14|Add3~26_combout\)) # (!\i14|func_op[4]~3_combout\ & ((\i14|func_op[15]~66_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~26_combout\,
	datac => \i14|func_op[4]~3_combout\,
	datad => \i14|func_op[15]~66_combout\,
	combout => \i14|func_op[15]~67_combout\);

-- Location: LCCOMB_X44_Y20_N30
\i14|func_op[15]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(15) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[15]~67_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(15),
	datac => \i14|func_op[17]~12clkctrl_outclk\,
	datad => \i14|func_op[15]~67_combout\,
	combout => \i14|func_op\(15));

-- Location: LCCOMB_X44_Y20_N8
\i12|Y[13]~59\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[13]~59_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[13]~58_combout\ & ((\i18|mux_output_s\(13)))) # (!\i12|Y[13]~58_combout\ & (\i14|func_op\(15))))) # (!\i12|Y[12]~10_combout\ & (\i12|Y[13]~58_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[13]~58_combout\,
	datac => \i14|func_op\(15),
	datad => \i18|mux_output_s\(13),
	combout => \i12|Y[13]~59_combout\);

-- Location: LCCOMB_X44_Y20_N14
\i12|Y[13]~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[13]~60_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a19\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[13]~59_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a19\,
	datad => \i12|Y[13]~59_combout\,
	combout => \i12|Y[13]~60_combout\);

-- Location: LCCOMB_X40_Y21_N28
\i14|Add1~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~28_combout\ = ((\i13|Y[14]~51_combout\ $ (\i12|Y[14]~63_combout\ $ (\i14|Add1~27\)))) # (GND)
-- \i14|Add1~29\ = CARRY((\i13|Y[14]~51_combout\ & (\i12|Y[14]~63_combout\ & !\i14|Add1~27\)) # (!\i13|Y[14]~51_combout\ & ((\i12|Y[14]~63_combout\) # (!\i14|Add1~27\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[14]~51_combout\,
	datab => \i12|Y[14]~63_combout\,
	datad => VCC,
	cin => \i14|Add1~27\,
	combout => \i14|Add1~28_combout\,
	cout => \i14|Add1~29\);

-- Location: LCCOMB_X42_Y20_N28
\i14|Add3~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~28_combout\ = ((\i12|Y[14]~63_combout\ $ (\i13|Y[14]~51_combout\ $ (!\i14|Add3~27\)))) # (GND)
-- \i14|Add3~29\ = CARRY((\i12|Y[14]~63_combout\ & ((\i13|Y[14]~51_combout\) # (!\i14|Add3~27\))) # (!\i12|Y[14]~63_combout\ & (\i13|Y[14]~51_combout\ & !\i14|Add3~27\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[14]~63_combout\,
	datab => \i13|Y[14]~51_combout\,
	datad => VCC,
	cin => \i14|Add3~27\,
	combout => \i14|Add3~28_combout\,
	cout => \i14|Add3~29\);

-- Location: LCCOMB_X41_Y20_N28
\i14|Add0~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~28_combout\ = (\i14|Add3~28_combout\ & (\i14|Add0~27\ $ (GND))) # (!\i14|Add3~28_combout\ & (!\i14|Add0~27\ & VCC))
-- \i14|Add0~29\ = CARRY((\i14|Add3~28_combout\ & !\i14|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~28_combout\,
	datad => VCC,
	cin => \i14|Add0~27\,
	combout => \i14|Add0~28_combout\,
	cout => \i14|Add0~29\);

-- Location: LCCOMB_X39_Y19_N14
\i14|func_op[16]~68\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[16]~68_combout\ = (\i14|func_op[17]~45_combout\ & ((\i14|func_op[17]~46_combout\ & (!\i14|NotAnd_A_B~26_combout\)) # (!\i14|func_op[17]~46_combout\ & ((\i14|Add0~28_combout\))))) # (!\i14|func_op[17]~45_combout\ & 
-- (!\i14|func_op[17]~46_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101100011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[17]~45_combout\,
	datab => \i14|func_op[17]~46_combout\,
	datac => \i14|NotAnd_A_B~26_combout\,
	datad => \i14|Add0~28_combout\,
	combout => \i14|func_op[16]~68_combout\);

-- Location: LCCOMB_X39_Y21_N28
\i14|Add2~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~28_combout\ = (\i14|Add1~28_combout\ & (\i14|Add2~27\ $ (GND))) # (!\i14|Add1~28_combout\ & (!\i14|Add2~27\ & VCC))
-- \i14|Add2~29\ = CARRY((\i14|Add1~28_combout\ & !\i14|Add2~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~28_combout\,
	datad => VCC,
	cin => \i14|Add2~27\,
	combout => \i14|Add2~28_combout\,
	cout => \i14|Add2~29\);

-- Location: LCCOMB_X39_Y19_N4
\i14|func_op[16]~69\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[16]~69_combout\ = (\i14|func_op[4]~4_combout\ & ((\i14|func_op[16]~68_combout\ & (\i14|Add1~28_combout\)) # (!\i14|func_op[16]~68_combout\ & ((\i14|Add2~28_combout\))))) # (!\i14|func_op[4]~4_combout\ & (((\i14|func_op[16]~68_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~4_combout\,
	datab => \i14|Add1~28_combout\,
	datac => \i14|func_op[16]~68_combout\,
	datad => \i14|Add2~28_combout\,
	combout => \i14|func_op[16]~69_combout\);

-- Location: LCCOMB_X42_Y21_N6
\i14|NotAnd_A_notB~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_notB~0_combout\ = (\i12|Y[14]~63_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\) # ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & !\i13|Y[14]~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i13|Y[14]~50_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i12|Y[14]~63_combout\,
	combout => \i14|NotAnd_A_notB~0_combout\);

-- Location: LCCOMB_X39_Y19_N16
\i14|func_op[16]~70\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[16]~70_combout\ = (!\i14|func_op[4]~3_combout\ & ((\i14|func_op[17]~49_combout\ & ((!\i14|NotAnd_A_notB~0_combout\))) # (!\i14|func_op[17]~49_combout\ & (\i14|func_op[16]~69_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~3_combout\,
	datab => \i14|func_op[16]~69_combout\,
	datac => \i14|NotAnd_A_notB~0_combout\,
	datad => \i14|func_op[17]~49_combout\,
	combout => \i14|func_op[16]~70_combout\);

-- Location: LCCOMB_X40_Y19_N20
\i14|func_op[16]~71\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[16]~71_combout\ = (\i14|func_op[16]~70_combout\) # ((\i14|func_op[4]~3_combout\ & \i14|Add3~28_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[16]~70_combout\,
	datab => \i14|func_op[4]~3_combout\,
	datac => \i14|Add3~28_combout\,
	combout => \i14|func_op[16]~71_combout\);

-- Location: LCCOMB_X40_Y19_N6
\i14|func_op[16]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(16) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[16]~71_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[16]~71_combout\,
	datac => \i14|func_op\(16),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(16));

-- Location: LCCOMB_X40_Y19_N24
\i12|Y[14]~61\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[14]~61_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\) # ((\i14|func_op\(16))))) # (!\i12|Y[12]~10_combout\ & (!\i12|Y[12]~5_combout\ & ((\i17|Y[14]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[12]~5_combout\,
	datac => \i14|func_op\(16),
	datad => \i17|Y[14]~14_combout\,
	combout => \i12|Y[14]~61_combout\);

-- Location: LCCOMB_X45_Y16_N16
\i6|mux1|Y[14]~61\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[14]~61_combout\ = (\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\) # ((\i6|R6|F15|F1|B~q\)))) # (!\i6|mux1|Y[10]~2_combout\ & (!\i6|mux1|Y[10]~3_combout\ & (\i6|R2|F15|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F15|F1|B~q\,
	datad => \i6|R6|F15|F1|B~q\,
	combout => \i6|mux1|Y[14]~61_combout\);

-- Location: LCCOMB_X45_Y16_N18
\i6|mux1|Y[14]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[14]~62_combout\ = (\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[14]~61_combout\ & (\i6|R4|F15|F1|B~q\)) # (!\i6|mux1|Y[14]~61_combout\ & ((\i6|R5|F15|F1|B~q\))))) # (!\i6|mux1|Y[10]~3_combout\ & (\i6|mux1|Y[14]~61_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~3_combout\,
	datab => \i6|mux1|Y[14]~61_combout\,
	datac => \i6|R4|F15|F1|B~q\,
	datad => \i6|R5|F15|F1|B~q\,
	combout => \i6|mux1|Y[14]~62_combout\);

-- Location: LCCOMB_X44_Y19_N18
\i6|mux1|Y[14]~63\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[14]~63_combout\ = (\i6|mux1|Y[10]~0_combout\ & (((\i6|R8|F15|F1|B~q\) # (\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[10]~0_combout\ & (\i6|mux1|Y[14]~62_combout\ & ((!\i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~0_combout\,
	datab => \i6|mux1|Y[14]~62_combout\,
	datac => \i6|R8|F15|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[14]~63_combout\);

-- Location: LCCOMB_X44_Y19_N16
\i6|mux1|Y[14]~64\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[14]~64_combout\ = (\i6|mux1|Y[14]~63_combout\ & ((\i6|R7|F15|F1|B~q\) # ((!\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[14]~63_combout\ & (((\i6|R3|F15|F1|B~q\ & \i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F15|F1|B~q\,
	datab => \i6|mux1|Y[14]~63_combout\,
	datac => \i6|R3|F15|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[14]~64_combout\);

-- Location: LCCOMB_X44_Y19_N4
\i6|mux1|Y[14]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(14) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[14]~64_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y\(14),
	datac => \i6|mux1|Y[14]~64_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(14));

-- Location: FF_X44_Y19_N25
\i7|D1_output_s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(14),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(14));

-- Location: LCCOMB_X40_Y19_N2
\i12|Y[14]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[14]~62_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[14]~61_combout\ & (\i18|mux_output_s\(14))) # (!\i12|Y[14]~61_combout\ & ((\i7|D1_output_s\(14)))))) # (!\i12|Y[12]~5_combout\ & (\i12|Y[14]~61_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i12|Y[14]~61_combout\,
	datac => \i18|mux_output_s\(14),
	datad => \i7|D1_output_s\(14),
	combout => \i12|Y[14]~62_combout\);

-- Location: LCCOMB_X41_Y19_N6
\i12|Y[14]~63\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[14]~63_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a20\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[14]~62_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a20\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datad => \i12|Y[14]~62_combout\,
	combout => \i12|Y[14]~63_combout\);

-- Location: LCCOMB_X42_Y21_N30
\i14|NotAnd_A_B~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~26_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i12|Y[14]~63_combout\ & ((\i13|Y[14]~50_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datab => \i12|Y[14]~63_combout\,
	datac => \i13|Y[14]~50_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	combout => \i14|NotAnd_A_B~26_combout\);

-- Location: LCCOMB_X44_Y21_N24
\i12|Y[15]~64\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[15]~64_combout\ = (\i12|Y[12]~10_combout\ & (((\i12|Y[12]~5_combout\)))) # (!\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\ & ((\i7|D1_output_s\(15)))) # (!\i12|Y[12]~5_combout\ & (\i17|Y[15]~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i17|Y[15]~15_combout\,
	datac => \i12|Y[12]~5_combout\,
	datad => \i7|D1_output_s\(15),
	combout => \i12|Y[15]~64_combout\);

-- Location: LCCOMB_X44_Y21_N26
\i12|Y[15]~65\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[15]~65_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[15]~64_combout\ & (\i18|mux_output_s\(15))) # (!\i12|Y[15]~64_combout\ & ((\i14|func_op\(17)))))) # (!\i12|Y[12]~10_combout\ & (\i12|Y[15]~64_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[15]~64_combout\,
	datac => \i18|mux_output_s\(15),
	datad => \i14|func_op\(17),
	combout => \i12|Y[15]~65_combout\);

-- Location: LCCOMB_X44_Y21_N30
\i12|Y[15]~66\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[15]~66_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a21\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[15]~65_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a21\,
	datab => \i12|Y[15]~65_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	combout => \i12|Y[15]~66_combout\);

-- Location: LCCOMB_X42_Y18_N30
\i14|NotAnd_A_B~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~16_combout\ = (\i13|Y[4]~9_combout\ & ((\i12|Y[4]~13_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datac => \i12|Y[4]~13_combout\,
	datad => \i13|Y[4]~9_combout\,
	combout => \i14|NotAnd_A_B~16_combout\);

-- Location: LCCOMB_X45_Y18_N22
\i12|Y[2]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[2]~29_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\)) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i12|Y[2]~20_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datad => \i12|Y[2]~20_combout\,
	combout => \i12|Y[2]~29_combout\);

-- Location: LCCOMB_X43_Y18_N8
\i14|NotAnd_A_B~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~17_combout\ = (\i13|Y[2]~15_combout\ & ((\i12|Y[2]~29_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\,
	datac => \i13|Y[2]~15_combout\,
	datad => \i12|Y[2]~29_combout\,
	combout => \i14|NotAnd_A_B~17_combout\);

-- Location: LCCOMB_X43_Y18_N10
\i14|Carry~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~8_combout\ = (\i12|Y[1]~67_combout\ & ((\i13|Y[1]~18_combout\) # ((\i13|Y[0]~21_combout\ & \i12|Y[0]~68_combout\)))) # (!\i12|Y[1]~67_combout\ & (\i13|Y[0]~21_combout\ & (\i12|Y[0]~68_combout\ & \i13|Y[1]~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[1]~67_combout\,
	datab => \i13|Y[0]~21_combout\,
	datac => \i12|Y[0]~68_combout\,
	datad => \i13|Y[1]~18_combout\,
	combout => \i14|Carry~8_combout\);

-- Location: LCCOMB_X43_Y18_N16
\i14|Carry~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~9_combout\ = (\i14|Carry~8_combout\ & ((\i13|Y[2]~15_combout\) # (\i12|Y[2]~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[2]~15_combout\,
	datac => \i12|Y[2]~22_combout\,
	datad => \i14|Carry~8_combout\,
	combout => \i14|Carry~9_combout\);

-- Location: LCCOMB_X43_Y18_N2
\i14|Carry~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~10_combout\ = (\i12|Y[3]~18_combout\ & ((\i14|NotAnd_A_B~17_combout\) # ((\i13|Y[3]~12_combout\) # (\i14|Carry~9_combout\)))) # (!\i12|Y[3]~18_combout\ & (\i13|Y[3]~12_combout\ & ((\i14|NotAnd_A_B~17_combout\) # (\i14|Carry~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[3]~18_combout\,
	datab => \i14|NotAnd_A_B~17_combout\,
	datac => \i13|Y[3]~12_combout\,
	datad => \i14|Carry~9_combout\,
	combout => \i14|Carry~10_combout\);

-- Location: LCCOMB_X43_Y18_N24
\i14|Carry~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~11_combout\ = (\i14|Carry~10_combout\ & ((\i12|Y[4]~14_combout\) # (\i13|Y[4]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[4]~14_combout\,
	datac => \i13|Y[4]~9_combout\,
	datad => \i14|Carry~10_combout\,
	combout => \i14|Carry~11_combout\);

-- Location: LCCOMB_X42_Y18_N8
\i14|Carry~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~12_combout\ = (\i12|Y[5]~33_combout\ & ((\i13|Y[5]~24_combout\) # ((\i14|NotAnd_A_B~16_combout\) # (\i14|Carry~11_combout\)))) # (!\i12|Y[5]~33_combout\ & (\i13|Y[5]~24_combout\ & ((\i14|NotAnd_A_B~16_combout\) # (\i14|Carry~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[5]~33_combout\,
	datab => \i13|Y[5]~24_combout\,
	datac => \i14|NotAnd_A_B~16_combout\,
	datad => \i14|Carry~11_combout\,
	combout => \i14|Carry~12_combout\);

-- Location: LCCOMB_X41_Y22_N18
\i14|Carry~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~13_combout\ = (\i14|Carry~12_combout\ & ((\i12|Y[6]~37_combout\) # (\i13|Y[6]~27_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[6]~37_combout\,
	datac => \i13|Y[6]~27_combout\,
	datad => \i14|Carry~12_combout\,
	combout => \i14|Carry~13_combout\);

-- Location: LCCOMB_X41_Y22_N20
\i14|Carry~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~14_combout\ = (\i13|Y[7]~30_combout\ & ((\i12|Y[7]~41_combout\) # ((\i14|NotAnd_A_B~20_combout\) # (\i14|Carry~13_combout\)))) # (!\i13|Y[7]~30_combout\ & (\i12|Y[7]~41_combout\ & ((\i14|NotAnd_A_B~20_combout\) # (\i14|Carry~13_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[7]~30_combout\,
	datab => \i12|Y[7]~41_combout\,
	datac => \i14|NotAnd_A_B~20_combout\,
	datad => \i14|Carry~13_combout\,
	combout => \i14|Carry~14_combout\);

-- Location: LCCOMB_X41_Y22_N22
\i14|Carry~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~15_combout\ = (\i14|Carry~14_combout\ & ((\i13|Y[8]~33_combout\) # (\i12|Y[8]~45_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i13|Y[8]~33_combout\,
	datac => \i12|Y[8]~45_combout\,
	datad => \i14|Carry~14_combout\,
	combout => \i14|Carry~15_combout\);

-- Location: LCCOMB_X43_Y20_N8
\i14|NotAnd_A_B~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~21_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i12|Y[8]~45_combout\ & ((\i13|Y[8]~32_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datab => \i13|Y[8]~32_combout\,
	datac => \i12|Y[8]~45_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	combout => \i14|NotAnd_A_B~21_combout\);

-- Location: LCCOMB_X41_Y22_N0
\i14|Carry~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~16_combout\ = (\i12|Y[9]~48_combout\ & ((\i13|Y[9]~36_combout\) # ((\i14|Carry~15_combout\) # (\i14|NotAnd_A_B~21_combout\)))) # (!\i12|Y[9]~48_combout\ & (\i13|Y[9]~36_combout\ & ((\i14|Carry~15_combout\) # (\i14|NotAnd_A_B~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[9]~48_combout\,
	datab => \i13|Y[9]~36_combout\,
	datac => \i14|Carry~15_combout\,
	datad => \i14|NotAnd_A_B~21_combout\,
	combout => \i14|Carry~16_combout\);

-- Location: LCCOMB_X41_Y22_N10
\i14|Carry~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~17_combout\ = (\i14|Carry~16_combout\ & ((\i12|Y[10]~51_combout\) # (\i13|Y[10]~39_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[10]~51_combout\,
	datac => \i13|Y[10]~39_combout\,
	datad => \i14|Carry~16_combout\,
	combout => \i14|Carry~17_combout\);

-- Location: LCCOMB_X41_Y22_N28
\i14|Carry~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~18_combout\ = (\i12|Y[11]~54_combout\ & ((\i13|Y[11]~42_combout\) # ((\i14|NotAnd_A_B~23_combout\) # (\i14|Carry~17_combout\)))) # (!\i12|Y[11]~54_combout\ & (\i13|Y[11]~42_combout\ & ((\i14|NotAnd_A_B~23_combout\) # (\i14|Carry~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[11]~54_combout\,
	datab => \i13|Y[11]~42_combout\,
	datac => \i14|NotAnd_A_B~23_combout\,
	datad => \i14|Carry~17_combout\,
	combout => \i14|Carry~18_combout\);

-- Location: LCCOMB_X41_Y22_N4
\i14|Carry~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~19_combout\ = (\i14|Carry~18_combout\ & ((\i13|Y[12]~45_combout\) # (\i12|Y[12]~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[12]~45_combout\,
	datab => \i12|Y[12]~57_combout\,
	datad => \i14|Carry~18_combout\,
	combout => \i14|Carry~19_combout\);

-- Location: LCCOMB_X41_Y22_N2
\i14|Carry~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~20_combout\ = (\i13|Y[13]~48_combout\ & ((\i14|NotAnd_A_B~19_combout\) # ((\i14|Carry~19_combout\) # (\i12|Y[13]~60_combout\)))) # (!\i13|Y[13]~48_combout\ & (\i12|Y[13]~60_combout\ & ((\i14|NotAnd_A_B~19_combout\) # (\i14|Carry~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~19_combout\,
	datab => \i13|Y[13]~48_combout\,
	datac => \i14|Carry~19_combout\,
	datad => \i12|Y[13]~60_combout\,
	combout => \i14|Carry~20_combout\);

-- Location: LCCOMB_X41_Y22_N12
\i14|Carry~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~21_combout\ = (\i14|Carry~20_combout\ & ((\i12|Y[14]~63_combout\) # (\i13|Y[14]~51_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[14]~63_combout\,
	datac => \i13|Y[14]~51_combout\,
	datad => \i14|Carry~20_combout\,
	combout => \i14|Carry~21_combout\);

-- Location: LCCOMB_X41_Y22_N6
\i14|Carry~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~22_combout\ = (\i13|Y[15]~54_combout\ & ((\i14|NotAnd_A_B~26_combout\) # ((\i12|Y[15]~66_combout\) # (\i14|Carry~21_combout\)))) # (!\i13|Y[15]~54_combout\ & (\i12|Y[15]~66_combout\ & ((\i14|NotAnd_A_B~26_combout\) # (\i14|Carry~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~26_combout\,
	datab => \i13|Y[15]~54_combout\,
	datac => \i12|Y[15]~66_combout\,
	datad => \i14|Carry~21_combout\,
	combout => \i14|Carry~22_combout\);

-- Location: LCCOMB_X42_Y21_N4
\i14|Carry~79\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~79_combout\ = \i12|Y[14]~63_combout\ $ (((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[14]~50_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i13|Y[14]~50_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i12|Y[14]~63_combout\,
	combout => \i14|Carry~79_combout\);

-- Location: LCCOMB_X43_Y21_N22
\i14|Carry~78\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~78_combout\ = \i12|Y[11]~54_combout\ $ (((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[11]~41_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i12|Y[11]~54_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i13|Y[11]~41_combout\,
	combout => \i14|Carry~78_combout\);

-- Location: LCCOMB_X43_Y21_N16
\i14|Carry~77\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~77_combout\ = (\i12|Y[8]~45_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\) # ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & !\i13|Y[8]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i13|Y[8]~32_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i12|Y[8]~45_combout\,
	combout => \i14|Carry~77_combout\);

-- Location: LCCOMB_X43_Y21_N14
\i14|Carry~76\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~76_combout\ = \i12|Y[8]~45_combout\ $ (((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[8]~32_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i13|Y[8]~32_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datad => \i12|Y[8]~45_combout\,
	combout => \i14|Carry~76_combout\);

-- Location: LCCOMB_X42_Y21_N10
\i14|Carry~61\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~61_combout\ = (!\i13|Y[5]~24_combout\ & ((\i12|Y[5]~32_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\,
	datac => \i12|Y[5]~32_combout\,
	datad => \i13|Y[5]~24_combout\,
	combout => \i14|Carry~61_combout\);

-- Location: LCCOMB_X42_Y19_N6
\i14|Carry~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~52_combout\ = (!\i13|Y[4]~9_combout\ & ((\i12|Y[4]~13_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\,
	datac => \i13|Y[4]~9_combout\,
	datad => \i12|Y[4]~13_combout\,
	combout => \i14|Carry~52_combout\);

-- Location: LCCOMB_X42_Y19_N20
\i14|Carry~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~50_combout\ = \i13|Y[4]~9_combout\ $ (((\i12|Y[4]~13_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\,
	datac => \i13|Y[4]~9_combout\,
	datad => \i12|Y[4]~13_combout\,
	combout => \i14|Carry~50_combout\);

-- Location: LCCOMB_X42_Y21_N28
\i14|Carry~67\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~67_combout\ = \i13|Y[5]~24_combout\ $ (((\i12|Y[5]~32_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\,
	datac => \i12|Y[5]~32_combout\,
	datad => \i13|Y[5]~24_combout\,
	combout => \i14|Carry~67_combout\);

-- Location: LCCOMB_X42_Y19_N24
\i14|Carry~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~62_combout\ = (!\i13|Y[2]~15_combout\ & ((\i12|Y[2]~29_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\,
	datac => \i12|Y[2]~29_combout\,
	datad => \i13|Y[2]~15_combout\,
	combout => \i14|Carry~62_combout\);

-- Location: LCCOMB_X42_Y19_N8
\i14|Carry~64\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~64_combout\ = \i13|Y[2]~15_combout\ $ (((\i12|Y[2]~29_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\,
	datac => \i12|Y[2]~29_combout\,
	datad => \i13|Y[2]~15_combout\,
	combout => \i14|Carry~64_combout\);

-- Location: LCCOMB_X42_Y19_N2
\i14|Carry~63\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~63_combout\ = (\i15|cs~q\ & (((\i12|Y[0]~68_combout\ & !\i13|Y[0]~21_combout\)) # (!\i14|Add3~0_combout\))) # (!\i15|cs~q\ & (\i12|Y[0]~68_combout\ & (!\i13|Y[0]~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|cs~q\,
	datab => \i12|Y[0]~68_combout\,
	datac => \i13|Y[0]~21_combout\,
	datad => \i14|Add3~0_combout\,
	combout => \i14|Carry~63_combout\);

-- Location: LCCOMB_X42_Y19_N18
\i14|Carry~65\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~65_combout\ = (!\i14|Carry~64_combout\ & ((\i12|Y[1]~67_combout\ & ((\i14|Carry~63_combout\) # (!\i13|Y[1]~18_combout\))) # (!\i12|Y[1]~67_combout\ & (!\i13|Y[1]~18_combout\ & \i14|Carry~63_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[1]~67_combout\,
	datab => \i13|Y[1]~18_combout\,
	datac => \i14|Carry~64_combout\,
	datad => \i14|Carry~63_combout\,
	combout => \i14|Carry~65_combout\);

-- Location: LCCOMB_X42_Y19_N28
\i14|Carry~66\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~66_combout\ = (\i13|Y[3]~12_combout\ & (\i12|Y[3]~18_combout\ & ((\i14|Carry~62_combout\) # (\i14|Carry~65_combout\)))) # (!\i13|Y[3]~12_combout\ & ((\i14|Carry~62_combout\) # ((\i12|Y[3]~18_combout\) # (\i14|Carry~65_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[3]~12_combout\,
	datab => \i14|Carry~62_combout\,
	datac => \i12|Y[3]~18_combout\,
	datad => \i14|Carry~65_combout\,
	combout => \i14|Carry~66_combout\);

-- Location: LCCOMB_X42_Y19_N10
\i14|Carry~68\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~68_combout\ = (!\i14|Carry~67_combout\ & ((\i14|Carry~52_combout\) # ((!\i14|Carry~50_combout\ & \i14|Carry~66_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Carry~52_combout\,
	datab => \i14|Carry~50_combout\,
	datac => \i14|Carry~67_combout\,
	datad => \i14|Carry~66_combout\,
	combout => \i14|Carry~68_combout\);

-- Location: LCCOMB_X42_Y19_N16
\i14|Carry~69\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~69_combout\ = (\i13|Y[6]~27_combout\ & (\i12|Y[6]~37_combout\ & ((\i14|Carry~61_combout\) # (\i14|Carry~68_combout\)))) # (!\i13|Y[6]~27_combout\ & ((\i14|Carry~61_combout\) # ((\i12|Y[6]~37_combout\) # (\i14|Carry~68_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[6]~27_combout\,
	datab => \i14|Carry~61_combout\,
	datac => \i12|Y[6]~37_combout\,
	datad => \i14|Carry~68_combout\,
	combout => \i14|Carry~69_combout\);

-- Location: LCCOMB_X42_Y22_N6
\i14|Carry~70\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~70_combout\ = (!\i14|Carry~76_combout\ & ((\i13|Y[7]~30_combout\ & (\i12|Y[7]~41_combout\ & \i14|Carry~69_combout\)) # (!\i13|Y[7]~30_combout\ & ((\i12|Y[7]~41_combout\) # (\i14|Carry~69_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[7]~30_combout\,
	datab => \i12|Y[7]~41_combout\,
	datac => \i14|Carry~76_combout\,
	datad => \i14|Carry~69_combout\,
	combout => \i14|Carry~70_combout\);

-- Location: LCCOMB_X42_Y22_N24
\i14|Carry~71\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~71_combout\ = (\i13|Y[9]~36_combout\ & (\i12|Y[9]~48_combout\ & ((\i14|Carry~77_combout\) # (\i14|Carry~70_combout\)))) # (!\i13|Y[9]~36_combout\ & ((\i12|Y[9]~48_combout\) # ((\i14|Carry~77_combout\) # (\i14|Carry~70_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~36_combout\,
	datab => \i12|Y[9]~48_combout\,
	datac => \i14|Carry~77_combout\,
	datad => \i14|Carry~70_combout\,
	combout => \i14|Carry~71_combout\);

-- Location: LCCOMB_X42_Y22_N26
\i14|Carry~72\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~72_combout\ = (!\i14|Carry~78_combout\ & ((\i13|Y[10]~39_combout\ & (\i12|Y[10]~51_combout\ & \i14|Carry~71_combout\)) # (!\i13|Y[10]~39_combout\ & ((\i12|Y[10]~51_combout\) # (\i14|Carry~71_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[10]~39_combout\,
	datab => \i14|Carry~78_combout\,
	datac => \i12|Y[10]~51_combout\,
	datad => \i14|Carry~71_combout\,
	combout => \i14|Carry~72_combout\);

-- Location: LCCOMB_X42_Y22_N8
\i14|Carry~73\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~73_combout\ = (\i12|Y[12]~57_combout\ & ((\i14|Z~41_combout\) # ((\i14|Carry~72_combout\) # (!\i13|Y[12]~45_combout\)))) # (!\i12|Y[12]~57_combout\ & (!\i13|Y[12]~45_combout\ & ((\i14|Z~41_combout\) # (\i14|Carry~72_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~57_combout\,
	datab => \i14|Z~41_combout\,
	datac => \i14|Carry~72_combout\,
	datad => \i13|Y[12]~45_combout\,
	combout => \i14|Carry~73_combout\);

-- Location: LCCOMB_X40_Y22_N6
\i14|Carry~74\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~74_combout\ = (!\i14|Carry~79_combout\ & ((\i12|Y[13]~60_combout\ & ((\i14|Carry~73_combout\) # (!\i13|Y[13]~48_combout\))) # (!\i12|Y[13]~60_combout\ & (!\i13|Y[13]~48_combout\ & \i14|Carry~73_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[13]~60_combout\,
	datab => \i13|Y[13]~48_combout\,
	datac => \i14|Carry~79_combout\,
	datad => \i14|Carry~73_combout\,
	combout => \i14|Carry~74_combout\);

-- Location: LCCOMB_X40_Y22_N16
\i14|Carry~75\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~75_combout\ = (\i12|Y[15]~66_combout\ & (((\i14|NotAnd_A_notB~0_combout\) # (\i14|Carry~74_combout\)) # (!\i13|Y[15]~54_combout\))) # (!\i12|Y[15]~66_combout\ & (!\i13|Y[15]~54_combout\ & ((\i14|NotAnd_A_notB~0_combout\) # 
-- (\i14|Carry~74_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[15]~66_combout\,
	datab => \i13|Y[15]~54_combout\,
	datac => \i14|NotAnd_A_notB~0_combout\,
	datad => \i14|Carry~74_combout\,
	combout => \i14|Carry~75_combout\);

-- Location: LCCOMB_X45_Y18_N12
\i14|Carry~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~48_combout\ = (\i12|Y[1]~67_combout\ & (((!\i13|Y[0]~21_combout\ & \i12|Y[0]~68_combout\)) # (!\i13|Y[1]~18_combout\))) # (!\i12|Y[1]~67_combout\ & (!\i13|Y[0]~21_combout\ & (!\i13|Y[1]~18_combout\ & \i12|Y[0]~68_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[0]~21_combout\,
	datab => \i12|Y[1]~67_combout\,
	datac => \i13|Y[1]~18_combout\,
	datad => \i12|Y[0]~68_combout\,
	combout => \i14|Carry~48_combout\);

-- Location: LCCOMB_X45_Y18_N18
\i14|Carry~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~49_combout\ = (\i12|Y[2]~22_combout\ & ((\i14|Carry~48_combout\) # (!\i13|Y[2]~15_combout\))) # (!\i12|Y[2]~22_combout\ & (!\i13|Y[2]~15_combout\ & \i14|Carry~48_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[2]~22_combout\,
	datac => \i13|Y[2]~15_combout\,
	datad => \i14|Carry~48_combout\,
	combout => \i14|Carry~49_combout\);

-- Location: LCCOMB_X43_Y21_N2
\i14|Carry~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~51_combout\ = (!\i14|Carry~50_combout\ & ((\i12|Y[3]~18_combout\ & ((\i14|Carry~49_combout\) # (!\i13|Y[3]~12_combout\))) # (!\i12|Y[3]~18_combout\ & (!\i13|Y[3]~12_combout\ & \i14|Carry~49_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[3]~18_combout\,
	datab => \i13|Y[3]~12_combout\,
	datac => \i14|Carry~50_combout\,
	datad => \i14|Carry~49_combout\,
	combout => \i14|Carry~51_combout\);

-- Location: LCCOMB_X43_Y21_N28
\i14|Carry~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~53_combout\ = (\i13|Y[5]~24_combout\ & (\i12|Y[5]~33_combout\ & ((\i14|Carry~52_combout\) # (\i14|Carry~51_combout\)))) # (!\i13|Y[5]~24_combout\ & ((\i14|Carry~52_combout\) # ((\i12|Y[5]~33_combout\) # (\i14|Carry~51_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Carry~52_combout\,
	datab => \i13|Y[5]~24_combout\,
	datac => \i12|Y[5]~33_combout\,
	datad => \i14|Carry~51_combout\,
	combout => \i14|Carry~53_combout\);

-- Location: LCCOMB_X43_Y21_N10
\i14|Carry~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~54_combout\ = (\i12|Y[6]~37_combout\ & ((\i14|Carry~53_combout\) # (!\i13|Y[6]~27_combout\))) # (!\i12|Y[6]~37_combout\ & (!\i13|Y[6]~27_combout\ & \i14|Carry~53_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[6]~37_combout\,
	datac => \i13|Y[6]~27_combout\,
	datad => \i14|Carry~53_combout\,
	combout => \i14|Carry~54_combout\);

-- Location: LCCOMB_X43_Y21_N12
\i14|Carry~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~55_combout\ = (!\i14|Carry~76_combout\ & ((\i13|Y[7]~30_combout\ & (\i12|Y[7]~41_combout\ & \i14|Carry~54_combout\)) # (!\i13|Y[7]~30_combout\ & ((\i12|Y[7]~41_combout\) # (\i14|Carry~54_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[7]~30_combout\,
	datab => \i12|Y[7]~41_combout\,
	datac => \i14|Carry~76_combout\,
	datad => \i14|Carry~54_combout\,
	combout => \i14|Carry~55_combout\);

-- Location: LCCOMB_X43_Y21_N6
\i14|Carry~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~56_combout\ = (\i12|Y[9]~48_combout\ & ((\i14|Carry~77_combout\) # ((\i14|Carry~55_combout\) # (!\i13|Y[9]~36_combout\)))) # (!\i12|Y[9]~48_combout\ & (!\i13|Y[9]~36_combout\ & ((\i14|Carry~77_combout\) # (\i14|Carry~55_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[9]~48_combout\,
	datab => \i14|Carry~77_combout\,
	datac => \i13|Y[9]~36_combout\,
	datad => \i14|Carry~55_combout\,
	combout => \i14|Carry~56_combout\);

-- Location: LCCOMB_X43_Y21_N24
\i14|Carry~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~57_combout\ = (!\i14|Carry~78_combout\ & ((\i13|Y[10]~39_combout\ & (\i12|Y[10]~51_combout\ & \i14|Carry~56_combout\)) # (!\i13|Y[10]~39_combout\ & ((\i12|Y[10]~51_combout\) # (\i14|Carry~56_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Carry~78_combout\,
	datab => \i13|Y[10]~39_combout\,
	datac => \i12|Y[10]~51_combout\,
	datad => \i14|Carry~56_combout\,
	combout => \i14|Carry~57_combout\);

-- Location: LCCOMB_X42_Y21_N24
\i14|Carry~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~58_combout\ = (\i12|Y[12]~57_combout\ & (((\i14|Z~41_combout\) # (\i14|Carry~57_combout\)) # (!\i13|Y[12]~45_combout\))) # (!\i12|Y[12]~57_combout\ & (!\i13|Y[12]~45_combout\ & ((\i14|Z~41_combout\) # (\i14|Carry~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~57_combout\,
	datab => \i13|Y[12]~45_combout\,
	datac => \i14|Z~41_combout\,
	datad => \i14|Carry~57_combout\,
	combout => \i14|Carry~58_combout\);

-- Location: LCCOMB_X42_Y21_N2
\i14|Carry~59\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~59_combout\ = (!\i14|Carry~79_combout\ & ((\i12|Y[13]~60_combout\ & ((\i14|Carry~58_combout\) # (!\i13|Y[13]~48_combout\))) # (!\i12|Y[13]~60_combout\ & (!\i13|Y[13]~48_combout\ & \i14|Carry~58_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[13]~60_combout\,
	datab => \i13|Y[13]~48_combout\,
	datac => \i14|Carry~79_combout\,
	datad => \i14|Carry~58_combout\,
	combout => \i14|Carry~59_combout\);

-- Location: LCCOMB_X42_Y21_N0
\i14|Carry~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~60_combout\ = (\i12|Y[15]~66_combout\ & ((\i14|NotAnd_A_notB~0_combout\) # ((\i14|Carry~59_combout\) # (!\i13|Y[15]~54_combout\)))) # (!\i12|Y[15]~66_combout\ & (!\i13|Y[15]~54_combout\ & ((\i14|NotAnd_A_notB~0_combout\) # 
-- (\i14|Carry~59_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_notB~0_combout\,
	datab => \i12|Y[15]~66_combout\,
	datac => \i13|Y[15]~54_combout\,
	datad => \i14|Carry~59_combout\,
	combout => \i14|Carry~60_combout\);

-- Location: LCCOMB_X41_Y22_N14
\i14|func_op[1]~76\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[1]~76_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\) # ((\i14|Carry~60_combout\)))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\ & ((\i14|Carry~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\,
	datac => \i14|Carry~60_combout\,
	datad => \i14|Carry~22_combout\,
	combout => \i14|func_op[1]~76_combout\);

-- Location: LCCOMB_X43_Y22_N28
\i14|Carry~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~23_combout\ = (\i15|cs~q\ & ((\i12|Y[0]~68_combout\) # (\i13|Y[0]~21_combout\))) # (!\i15|cs~q\ & (\i12|Y[0]~68_combout\ & \i13|Y[0]~21_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|cs~q\,
	datac => \i12|Y[0]~68_combout\,
	datad => \i13|Y[0]~21_combout\,
	combout => \i14|Carry~23_combout\);

-- Location: LCCOMB_X43_Y22_N6
\i14|Carry~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~24_combout\ = (\i12|Y[1]~67_combout\ & ((\i13|Y[1]~18_combout\) # (\i14|Carry~23_combout\))) # (!\i12|Y[1]~67_combout\ & (\i13|Y[1]~18_combout\ & \i14|Carry~23_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[1]~67_combout\,
	datac => \i13|Y[1]~18_combout\,
	datad => \i14|Carry~23_combout\,
	combout => \i14|Carry~24_combout\);

-- Location: LCCOMB_X43_Y22_N16
\i14|Carry~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~25_combout\ = (\i13|Y[2]~15_combout\ & ((\i12|Y[2]~22_combout\) # (\i14|Carry~24_combout\))) # (!\i13|Y[2]~15_combout\ & (\i12|Y[2]~22_combout\ & \i14|Carry~24_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[2]~15_combout\,
	datac => \i12|Y[2]~22_combout\,
	datad => \i14|Carry~24_combout\,
	combout => \i14|Carry~25_combout\);

-- Location: LCCOMB_X43_Y22_N2
\i14|Carry~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~26_combout\ = (\i12|Y[3]~18_combout\ & ((\i13|Y[3]~12_combout\) # (\i14|Carry~25_combout\))) # (!\i12|Y[3]~18_combout\ & (\i13|Y[3]~12_combout\ & \i14|Carry~25_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[3]~18_combout\,
	datac => \i13|Y[3]~12_combout\,
	datad => \i14|Carry~25_combout\,
	combout => \i14|Carry~26_combout\);

-- Location: LCCOMB_X43_Y22_N12
\i14|Carry~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~27_combout\ = (\i13|Y[4]~9_combout\ & ((\i12|Y[4]~14_combout\) # (\i14|Carry~26_combout\))) # (!\i13|Y[4]~9_combout\ & (\i12|Y[4]~14_combout\ & \i14|Carry~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[4]~9_combout\,
	datab => \i12|Y[4]~14_combout\,
	datad => \i14|Carry~26_combout\,
	combout => \i14|Carry~27_combout\);

-- Location: LCCOMB_X43_Y22_N14
\i14|Carry~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~28_combout\ = (\i12|Y[6]~37_combout\ & ((\i13|Y[5]~24_combout\ & ((\i12|Y[5]~33_combout\) # (\i14|Carry~27_combout\))) # (!\i13|Y[5]~24_combout\ & (\i12|Y[5]~33_combout\ & \i14|Carry~27_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[6]~37_combout\,
	datab => \i13|Y[5]~24_combout\,
	datac => \i12|Y[5]~33_combout\,
	datad => \i14|Carry~27_combout\,
	combout => \i14|Carry~28_combout\);

-- Location: LCCOMB_X43_Y22_N20
\i14|Carry~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~29_combout\ = (\i13|Y[5]~24_combout\ & ((\i12|Y[5]~33_combout\) # (\i14|Carry~27_combout\))) # (!\i13|Y[5]~24_combout\ & (\i12|Y[5]~33_combout\ & \i14|Carry~27_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[5]~24_combout\,
	datac => \i12|Y[5]~33_combout\,
	datad => \i14|Carry~27_combout\,
	combout => \i14|Carry~29_combout\);

-- Location: LCCOMB_X43_Y22_N30
\i14|Carry~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~30_combout\ = (\i14|Carry~28_combout\) # ((\i13|Y[6]~27_combout\ & ((\i12|Y[6]~37_combout\) # (\i14|Carry~29_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[6]~37_combout\,
	datab => \i13|Y[6]~27_combout\,
	datac => \i14|Carry~28_combout\,
	datad => \i14|Carry~29_combout\,
	combout => \i14|Carry~30_combout\);

-- Location: LCCOMB_X43_Y22_N8
\i14|Carry~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~31_combout\ = (\i12|Y[8]~45_combout\ & ((\i13|Y[7]~30_combout\ & ((\i14|Carry~30_combout\) # (\i12|Y[7]~41_combout\))) # (!\i13|Y[7]~30_combout\ & (\i14|Carry~30_combout\ & \i12|Y[7]~41_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[7]~30_combout\,
	datab => \i12|Y[8]~45_combout\,
	datac => \i14|Carry~30_combout\,
	datad => \i12|Y[7]~41_combout\,
	combout => \i14|Carry~31_combout\);

-- Location: LCCOMB_X43_Y22_N10
\i14|Carry~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~32_combout\ = (\i13|Y[6]~27_combout\ & ((\i12|Y[6]~37_combout\) # (\i14|Carry~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i13|Y[6]~27_combout\,
	datac => \i12|Y[6]~37_combout\,
	datad => \i14|Carry~29_combout\,
	combout => \i14|Carry~32_combout\);

-- Location: LCCOMB_X43_Y22_N0
\i14|Carry~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~33_combout\ = (\i13|Y[7]~30_combout\ & ((\i12|Y[7]~41_combout\) # ((\i14|Carry~28_combout\) # (\i14|Carry~32_combout\)))) # (!\i13|Y[7]~30_combout\ & (\i12|Y[7]~41_combout\ & ((\i14|Carry~28_combout\) # (\i14|Carry~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[7]~30_combout\,
	datab => \i12|Y[7]~41_combout\,
	datac => \i14|Carry~28_combout\,
	datad => \i14|Carry~32_combout\,
	combout => \i14|Carry~33_combout\);

-- Location: LCCOMB_X43_Y22_N22
\i14|Carry~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~34_combout\ = (\i14|Carry~31_combout\) # ((\i13|Y[8]~33_combout\ & ((\i12|Y[8]~45_combout\) # (\i14|Carry~33_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[8]~45_combout\,
	datab => \i13|Y[8]~33_combout\,
	datac => \i14|Carry~31_combout\,
	datad => \i14|Carry~33_combout\,
	combout => \i14|Carry~34_combout\);

-- Location: LCCOMB_X42_Y22_N4
\i14|Carry~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~35_combout\ = (\i12|Y[10]~51_combout\ & ((\i12|Y[9]~48_combout\ & ((\i13|Y[9]~36_combout\) # (\i14|Carry~34_combout\))) # (!\i12|Y[9]~48_combout\ & (\i13|Y[9]~36_combout\ & \i14|Carry~34_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[10]~51_combout\,
	datab => \i12|Y[9]~48_combout\,
	datac => \i13|Y[9]~36_combout\,
	datad => \i14|Carry~34_combout\,
	combout => \i14|Carry~35_combout\);

-- Location: LCCOMB_X43_Y22_N4
\i14|Carry~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~36_combout\ = (\i13|Y[8]~33_combout\ & ((\i12|Y[8]~45_combout\) # (\i14|Carry~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[8]~45_combout\,
	datac => \i13|Y[8]~33_combout\,
	datad => \i14|Carry~33_combout\,
	combout => \i14|Carry~36_combout\);

-- Location: LCCOMB_X42_Y22_N18
\i14|Carry~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~37_combout\ = (\i13|Y[9]~36_combout\ & ((\i12|Y[9]~48_combout\) # ((\i14|Carry~31_combout\) # (\i14|Carry~36_combout\)))) # (!\i13|Y[9]~36_combout\ & (\i12|Y[9]~48_combout\ & ((\i14|Carry~31_combout\) # (\i14|Carry~36_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~36_combout\,
	datab => \i12|Y[9]~48_combout\,
	datac => \i14|Carry~31_combout\,
	datad => \i14|Carry~36_combout\,
	combout => \i14|Carry~37_combout\);

-- Location: LCCOMB_X42_Y22_N12
\i14|Carry~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~38_combout\ = (\i14|Carry~35_combout\) # ((\i13|Y[10]~39_combout\ & ((\i12|Y[10]~51_combout\) # (\i14|Carry~37_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[10]~39_combout\,
	datab => \i12|Y[10]~51_combout\,
	datac => \i14|Carry~35_combout\,
	datad => \i14|Carry~37_combout\,
	combout => \i14|Carry~38_combout\);

-- Location: LCCOMB_X42_Y22_N22
\i14|Carry~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~39_combout\ = (\i12|Y[12]~57_combout\ & ((\i13|Y[11]~42_combout\ & ((\i12|Y[11]~54_combout\) # (\i14|Carry~38_combout\))) # (!\i13|Y[11]~42_combout\ & (\i12|Y[11]~54_combout\ & \i14|Carry~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~57_combout\,
	datab => \i13|Y[11]~42_combout\,
	datac => \i12|Y[11]~54_combout\,
	datad => \i14|Carry~38_combout\,
	combout => \i14|Carry~39_combout\);

-- Location: LCCOMB_X42_Y22_N28
\i14|Carry~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~40_combout\ = (\i13|Y[10]~39_combout\ & ((\i12|Y[10]~51_combout\) # (\i14|Carry~37_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[10]~51_combout\,
	datac => \i13|Y[10]~39_combout\,
	datad => \i14|Carry~37_combout\,
	combout => \i14|Carry~40_combout\);

-- Location: LCCOMB_X42_Y22_N10
\i14|Carry~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~41_combout\ = (\i12|Y[11]~54_combout\ & ((\i13|Y[11]~42_combout\) # ((\i14|Carry~35_combout\) # (\i14|Carry~40_combout\)))) # (!\i12|Y[11]~54_combout\ & (\i13|Y[11]~42_combout\ & ((\i14|Carry~35_combout\) # (\i14|Carry~40_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[11]~54_combout\,
	datab => \i13|Y[11]~42_combout\,
	datac => \i14|Carry~35_combout\,
	datad => \i14|Carry~40_combout\,
	combout => \i14|Carry~41_combout\);

-- Location: LCCOMB_X42_Y22_N20
\i14|Carry~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~42_combout\ = (\i14|Carry~39_combout\) # ((\i13|Y[12]~45_combout\ & ((\i12|Y[12]~57_combout\) # (\i14|Carry~41_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~57_combout\,
	datab => \i13|Y[12]~45_combout\,
	datac => \i14|Carry~39_combout\,
	datad => \i14|Carry~41_combout\,
	combout => \i14|Carry~42_combout\);

-- Location: LCCOMB_X42_Y22_N30
\i14|Carry~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~43_combout\ = (\i12|Y[14]~63_combout\ & ((\i12|Y[13]~60_combout\ & ((\i13|Y[13]~48_combout\) # (\i14|Carry~42_combout\))) # (!\i12|Y[13]~60_combout\ & (\i13|Y[13]~48_combout\ & \i14|Carry~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[13]~60_combout\,
	datab => \i12|Y[14]~63_combout\,
	datac => \i13|Y[13]~48_combout\,
	datad => \i14|Carry~42_combout\,
	combout => \i14|Carry~43_combout\);

-- Location: LCCOMB_X42_Y22_N0
\i14|Carry~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~44_combout\ = (\i13|Y[12]~45_combout\ & ((\i12|Y[12]~57_combout\) # (\i14|Carry~41_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~57_combout\,
	datab => \i13|Y[12]~45_combout\,
	datad => \i14|Carry~41_combout\,
	combout => \i14|Carry~44_combout\);

-- Location: LCCOMB_X42_Y22_N2
\i14|Carry~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~45_combout\ = (\i13|Y[13]~48_combout\ & ((\i12|Y[13]~60_combout\) # ((\i14|Carry~39_combout\) # (\i14|Carry~44_combout\)))) # (!\i13|Y[13]~48_combout\ & (\i12|Y[13]~60_combout\ & ((\i14|Carry~39_combout\) # (\i14|Carry~44_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[13]~48_combout\,
	datab => \i12|Y[13]~60_combout\,
	datac => \i14|Carry~39_combout\,
	datad => \i14|Carry~44_combout\,
	combout => \i14|Carry~45_combout\);

-- Location: LCCOMB_X42_Y22_N16
\i14|Carry~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~46_combout\ = (\i13|Y[14]~51_combout\ & ((\i12|Y[14]~63_combout\) # (\i14|Carry~45_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[14]~63_combout\,
	datac => \i13|Y[14]~51_combout\,
	datad => \i14|Carry~45_combout\,
	combout => \i14|Carry~46_combout\);

-- Location: LCCOMB_X41_Y22_N24
\i14|Carry~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Carry~47_combout\ = (\i12|Y[15]~66_combout\ & ((\i13|Y[15]~54_combout\) # ((\i14|Carry~43_combout\) # (\i14|Carry~46_combout\)))) # (!\i12|Y[15]~66_combout\ & (\i13|Y[15]~54_combout\ & ((\i14|Carry~43_combout\) # (\i14|Carry~46_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[15]~66_combout\,
	datab => \i13|Y[15]~54_combout\,
	datac => \i14|Carry~43_combout\,
	datad => \i14|Carry~46_combout\,
	combout => \i14|Carry~47_combout\);

-- Location: LCCOMB_X41_Y22_N16
\i14|func_op[1]~77\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[1]~77_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\ & ((\i14|func_op[1]~76_combout\ & (\i14|Carry~75_combout\)) # (!\i14|func_op[1]~76_combout\ & ((\i14|Carry~47_combout\))))) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\ & (((\i14|func_op[1]~76_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Carry~75_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\,
	datac => \i14|func_op[1]~76_combout\,
	datad => \i14|Carry~47_combout\,
	combout => \i14|func_op[1]~77_combout\);

-- Location: LCCOMB_X41_Y22_N26
\i14|func_op[1]~83\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[1]~83_combout\ = (!\i7|opcode_s\(1) & ((\i7|opcode_s\(0) & ((\i14|func_op[1]~77_combout\))) # (!\i7|opcode_s\(0) & (\i14|Carry~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Carry~22_combout\,
	datab => \i7|opcode_s\(1),
	datac => \i7|opcode_s\(0),
	datad => \i14|func_op[1]~77_combout\,
	combout => \i14|func_op[1]~83_combout\);

-- Location: LCCOMB_X41_Y22_N8
\i14|func_op[1]~84\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[1]~84_combout\ = (\i7|opcode_s\(2) & (\i14|Carry~22_combout\)) # (!\i7|opcode_s\(2) & (\i14|func_op[1]~83_combout\ & ((\i14|Carry~22_combout\) # (\i7|opcode_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Carry~22_combout\,
	datab => \i7|opcode_s\(0),
	datac => \i7|opcode_s\(2),
	datad => \i14|func_op[1]~83_combout\,
	combout => \i14|func_op[1]~84_combout\);

-- Location: LCCOMB_X41_Y22_N30
\i14|func_op[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(1) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[1]~84_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(1),
	datab => \i14|func_op[1]~84_combout\,
	datac => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(1));

-- Location: FF_X41_Y22_N5
\i15|cs\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i14|func_op\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|cs~q\);

-- Location: LCCOMB_X39_Y21_N0
\i14|Add2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~0_combout\ = (\i14|Add1~0_combout\ & (\i15|cs~q\ $ (VCC))) # (!\i14|Add1~0_combout\ & (\i15|cs~q\ & VCC))
-- \i14|Add2~1\ = CARRY((\i14|Add1~0_combout\ & \i15|cs~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~0_combout\,
	datab => \i15|cs~q\,
	datad => VCC,
	combout => \i14|Add2~0_combout\,
	cout => \i14|Add2~1\);

-- Location: LCCOMB_X39_Y21_N2
\i14|Add2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~2_combout\ = (\i14|Add1~2_combout\ & (!\i14|Add2~1\)) # (!\i14|Add1~2_combout\ & ((\i14|Add2~1\) # (GND)))
-- \i14|Add2~3\ = CARRY((!\i14|Add2~1\) # (!\i14|Add1~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~2_combout\,
	datad => VCC,
	cin => \i14|Add2~1\,
	combout => \i14|Add2~2_combout\,
	cout => \i14|Add2~3\);

-- Location: LCCOMB_X39_Y21_N4
\i14|Add2~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~4_combout\ = (\i14|Add1~4_combout\ & (\i14|Add2~3\ $ (GND))) # (!\i14|Add1~4_combout\ & (!\i14|Add2~3\ & VCC))
-- \i14|Add2~5\ = CARRY((\i14|Add1~4_combout\ & !\i14|Add2~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add1~4_combout\,
	datad => VCC,
	cin => \i14|Add2~3\,
	combout => \i14|Add2~4_combout\,
	cout => \i14|Add2~5\);

-- Location: LCCOMB_X39_Y21_N6
\i14|Add2~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~6_combout\ = (\i14|Add1~6_combout\ & (!\i14|Add2~5\)) # (!\i14|Add1~6_combout\ & ((\i14|Add2~5\) # (GND)))
-- \i14|Add2~7\ = CARRY((!\i14|Add2~5\) # (!\i14|Add1~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~6_combout\,
	datad => VCC,
	cin => \i14|Add2~5\,
	combout => \i14|Add2~6_combout\,
	cout => \i14|Add2~7\);

-- Location: LCCOMB_X38_Y20_N12
\i14|func_op[6]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[6]~8_combout\ = (\i14|func_op[4]~6_combout\ & (((!\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[4]~6_combout\ & ((\i14|func_op[17]~7_combout\ & (!\i14|NotAnd_A_B~16_combout\)) # (!\i14|func_op[17]~7_combout\ & ((\i14|Add0~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~16_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|Add0~8_combout\,
	combout => \i14|func_op[6]~8_combout\);

-- Location: LCCOMB_X38_Y20_N26
\i14|func_op[6]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[6]~9_combout\ = (\i14|func_op[6]~8_combout\ & (((\i12|Y[4]~14_combout\) # (!\i14|func_op[4]~6_combout\)))) # (!\i14|func_op[6]~8_combout\ & (\i14|func_op[4]~6_combout\ & ((\i13|Y[4]~9_combout\) # (!\i12|Y[4]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[6]~8_combout\,
	datab => \i13|Y[4]~9_combout\,
	datac => \i12|Y[4]~14_combout\,
	datad => \i14|func_op[4]~6_combout\,
	combout => \i14|func_op[6]~9_combout\);

-- Location: LCCOMB_X39_Y18_N4
\i14|func_op[6]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[6]~10_combout\ = (\i14|func_op[4]~82_combout\ & (((\i14|func_op[4]~5_combout\)))) # (!\i14|func_op[4]~82_combout\ & ((\i14|func_op[4]~5_combout\ & (\i14|Add1~8_combout\)) # (!\i14|func_op[4]~5_combout\ & ((\i14|func_op[6]~9_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~8_combout\,
	datab => \i14|func_op[4]~82_combout\,
	datac => \i14|func_op[6]~9_combout\,
	datad => \i14|func_op[4]~5_combout\,
	combout => \i14|func_op[6]~10_combout\);

-- Location: LCCOMB_X39_Y18_N22
\i14|func_op[6]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[6]~11_combout\ = (\i14|func_op[6]~10_combout\ & ((\i14|Add2~8_combout\) # ((!\i14|func_op[4]~82_combout\)))) # (!\i14|func_op[6]~10_combout\ & (((\i14|Add3~8_combout\ & \i14|func_op[4]~82_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~8_combout\,
	datab => \i14|func_op[6]~10_combout\,
	datac => \i14|Add3~8_combout\,
	datad => \i14|func_op[4]~82_combout\,
	combout => \i14|func_op[6]~11_combout\);

-- Location: LCCOMB_X46_Y18_N20
\i14|func_op[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(6) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[6]~11_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|func_op[6]~11_combout\,
	datac => \i14|func_op\(6),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(6));

-- Location: LCCOMB_X46_Y18_N10
\i15|ALU_output_s[4]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|ALU_output_s[4]~feeder_combout\ = \i14|func_op\(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(6),
	combout => \i15|ALU_output_s[4]~feeder_combout\);

-- Location: FF_X46_Y18_N11
\i15|ALU_output_s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i15|ALU_output_s[4]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(4));

-- Location: LCCOMB_X42_Y18_N28
\i16|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux4~0_combout\ = (\i15|ALU_output_s\(1) & (!\i15|ALU_output_s\(0))) # (!\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(3)) # ((!\i15|ALU_output_s\(0) & \i15|ALU_output_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(0),
	datab => \i15|ALU_output_s\(3),
	datac => \i15|ALU_output_s\(2),
	datad => \i15|ALU_output_s\(1),
	combout => \i16|Mux4~0_combout\);

-- Location: LCCOMB_X42_Y18_N2
\i16|mem_out[4]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[4]~17_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (!\i16|Mux4~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[4]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|Mux4~0_combout\,
	datab => \i16|mem_out[4]~17_combout\,
	datad => \i16|LessThan0~3clkctrl_outclk\,
	combout => \i16|mem_out[4]~17_combout\);

-- Location: LCCOMB_X42_Y18_N10
\i16|mem_out[4]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[4]~18_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux4~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[4]~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|LessThan0~3_combout\,
	datab => \i16|Mux4~0_combout\,
	datad => \i16|mem_out[4]~17_combout\,
	combout => \i16|mem_out[4]~18_combout\);

-- Location: LCCOMB_X42_Y18_N0
\i17|Y[4]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[4]~0_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(4))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[4]~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i15|ALU_output_s\(4),
	datac => \i16|mem_out[4]~18_combout\,
	datad => \i15|sel_lines_s\(11),
	combout => \i17|Y[4]~0_combout\);

-- Location: FF_X42_Y18_N23
\i18|mux_output_s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[4]~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(4));

-- Location: LCCOMB_X45_Y19_N26
\i6|R8|F5|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F5|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Reset~input_o\,
	datad => \i18|mux_output_s\(4),
	combout => \i6|R8|F5|F1|B~0_combout\);

-- Location: FF_X47_Y20_N9
\i6|R7|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F5|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F5|F1|B~q\);

-- Location: LCCOMB_X45_Y16_N8
\i6|mux1|Y[4]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[4]~4_combout\ = (\i6|mux1|Y[10]~2_combout\ & (((\i6|mux1|Y[10]~3_combout\)))) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\ & (\i6|R5|F5|F1|B~q\)) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|R2|F5|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|R5|F5|F1|B~q\,
	datac => \i6|R2|F5|F1|B~q\,
	datad => \i6|mux1|Y[10]~3_combout\,
	combout => \i6|mux1|Y[4]~4_combout\);

-- Location: LCCOMB_X45_Y16_N6
\i6|mux1|Y[4]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[4]~5_combout\ = (\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[4]~4_combout\ & ((\i6|R4|F5|F1|B~q\))) # (!\i6|mux1|Y[4]~4_combout\ & (\i6|R6|F5|F1|B~q\)))) # (!\i6|mux1|Y[10]~2_combout\ & (((\i6|mux1|Y[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F5|F1|B~q\,
	datab => \i6|mux1|Y[10]~2_combout\,
	datac => \i6|R4|F5|F1|B~q\,
	datad => \i6|mux1|Y[4]~4_combout\,
	combout => \i6|mux1|Y[4]~5_combout\);

-- Location: LCCOMB_X45_Y20_N22
\i6|mux1|Y[4]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[4]~6_combout\ = (\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[10]~0_combout\) # ((\i6|R3|F5|F1|B~q\)))) # (!\i6|mux1|Y[10]~1_combout\ & (!\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[4]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|mux1|Y[10]~0_combout\,
	datac => \i6|R3|F5|F1|B~q\,
	datad => \i6|mux1|Y[4]~5_combout\,
	combout => \i6|mux1|Y[4]~6_combout\);

-- Location: LCCOMB_X46_Y20_N4
\i6|mux1|Y[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[4]~7_combout\ = (\i6|mux1|Y[4]~6_combout\ & ((\i6|R7|F5|F1|B~q\) # ((!\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[4]~6_combout\ & (((\i6|R8|F5|F1|B~q\ & \i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F5|F1|B~q\,
	datab => \i6|R8|F5|F1|B~q\,
	datac => \i6|mux1|Y[4]~6_combout\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[4]~7_combout\);

-- Location: LCCOMB_X46_Y20_N16
\i6|mux1|Y[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(4) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[4]~7_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[4]~7_combout\,
	datac => \i6|mux1|Y[15]~8clkctrl_outclk\,
	datad => \i6|mux1|Y\(4),
	combout => \i6|mux1|Y\(4));

-- Location: LCCOMB_X46_Y20_N12
\i7|D1_output_s[4]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D1_output_s[4]~feeder_combout\ = \i6|mux1|Y\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|mux1|Y\(4),
	combout => \i7|D1_output_s[4]~feeder_combout\);

-- Location: FF_X46_Y20_N13
\i7|D1_output_s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D1_output_s[4]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(4));

-- Location: LCCOMB_X42_Y18_N16
\i12|Y[4]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[4]~11_combout\ = (\i12|Y[12]~5_combout\ & (\i12|Y[12]~10_combout\)) # (!\i12|Y[12]~5_combout\ & ((\i12|Y[12]~10_combout\ & (\i14|func_op\(6))) # (!\i12|Y[12]~10_combout\ & ((\i17|Y[4]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i12|Y[12]~10_combout\,
	datac => \i14|func_op\(6),
	datad => \i17|Y[4]~0_combout\,
	combout => \i12|Y[4]~11_combout\);

-- Location: LCCOMB_X42_Y18_N22
\i12|Y[4]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[4]~12_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[4]~11_combout\ & ((\i18|mux_output_s\(4)))) # (!\i12|Y[4]~11_combout\ & (\i7|D1_output_s\(4))))) # (!\i12|Y[12]~5_combout\ & (((\i12|Y[4]~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i7|D1_output_s\(4),
	datac => \i18|mux_output_s\(4),
	datad => \i12|Y[4]~11_combout\,
	combout => \i12|Y[4]~12_combout\);

-- Location: LCCOMB_X42_Y18_N14
\i12|Y[4]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[4]~13_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a3\))) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i12|Y[4]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i12|Y[4]~12_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a3\,
	combout => \i12|Y[4]~13_combout\);

-- Location: LCCOMB_X42_Y18_N20
\i12|Y[4]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[4]~14_combout\ = (\i12|Y[4]~13_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datac => \i12|Y[4]~13_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\,
	combout => \i12|Y[4]~14_combout\);

-- Location: LCCOMB_X38_Y20_N20
\i14|func_op[7]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[7]~29_combout\ = (\i14|func_op[17]~7_combout\ & ((\i13|Y[5]~24_combout\ $ (!\i14|func_op[4]~6_combout\)) # (!\i12|Y[5]~33_combout\))) # (!\i14|func_op[17]~7_combout\ & (((\i14|func_op[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[5]~24_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i12|Y[5]~33_combout\,
	datad => \i14|func_op[17]~7_combout\,
	combout => \i14|func_op[7]~29_combout\);

-- Location: LCCOMB_X39_Y20_N12
\i14|func_op[7]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[7]~30_combout\ = (\i14|func_op[7]~29_combout\ & ((\i12|Y[5]~33_combout\) # ((\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[7]~29_combout\ & (((!\i14|func_op[17]~7_combout\ & \i14|Add0~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[7]~29_combout\,
	datab => \i12|Y[5]~33_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|Add0~10_combout\,
	combout => \i14|func_op[7]~30_combout\);

-- Location: LCCOMB_X39_Y20_N18
\i14|func_op[7]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[7]~31_combout\ = (\i14|func_op[4]~5_combout\ & (((\i14|func_op[4]~82_combout\)))) # (!\i14|func_op[4]~5_combout\ & ((\i14|func_op[4]~82_combout\ & (\i14|Add3~10_combout\)) # (!\i14|func_op[4]~82_combout\ & ((\i14|func_op[7]~30_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~5_combout\,
	datab => \i14|Add3~10_combout\,
	datac => \i14|func_op[4]~82_combout\,
	datad => \i14|func_op[7]~30_combout\,
	combout => \i14|func_op[7]~31_combout\);

-- Location: LCCOMB_X39_Y20_N16
\i14|func_op[7]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[7]~32_combout\ = (\i14|func_op[7]~31_combout\ & (((\i14|Add2~10_combout\) # (!\i14|func_op[4]~5_combout\)))) # (!\i14|func_op[7]~31_combout\ & (\i14|Add1~10_combout\ & (\i14|func_op[4]~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~10_combout\,
	datab => \i14|func_op[7]~31_combout\,
	datac => \i14|func_op[4]~5_combout\,
	datad => \i14|Add2~10_combout\,
	combout => \i14|func_op[7]~32_combout\);

-- Location: LCCOMB_X40_Y18_N16
\i14|func_op[7]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(7) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[7]~32_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|func_op\(7),
	datac => \i14|func_op[7]~32_combout\,
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(7));

-- Location: LCCOMB_X40_Y18_N8
\i15|ALU_output_s[5]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|ALU_output_s[5]~feeder_combout\ = \i14|func_op\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(7),
	combout => \i15|ALU_output_s[5]~feeder_combout\);

-- Location: FF_X40_Y18_N9
\i15|ALU_output_s[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i15|ALU_output_s[5]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(5));

-- Location: LCCOMB_X41_Y18_N24
\i17|Y[5]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[5]~5_combout\ = (\i15|sel_lines_s\(11) & ((\i15|ALU_output_s\(5)))) # (!\i15|sel_lines_s\(11) & (\i16|mem_out[5]~22_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|mem_out[5]~22_combout\,
	datab => \i15|sel_lines_s\(11),
	datad => \i15|ALU_output_s\(5),
	combout => \i17|Y[5]~5_combout\);

-- Location: LCCOMB_X45_Y17_N30
\i6|mux2|Y[5]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[5]~9_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\ & ((\i6|R5|F6|F1|B~q\))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|R2|F6|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F6|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R5|F6|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[5]~9_combout\);

-- Location: LCCOMB_X45_Y17_N20
\i6|mux2|Y[5]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[5]~10_combout\ = (\i6|mux2|Y[5]~9_combout\ & ((\i6|R4|F6|F1|B~q\) # ((!\i6|mux2|Y[2]~3_combout\)))) # (!\i6|mux2|Y[5]~9_combout\ & (((\i6|R6|F6|F1|B~q\ & \i6|mux2|Y[2]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[5]~9_combout\,
	datab => \i6|R4|F6|F1|B~q\,
	datac => \i6|R6|F6|F1|B~q\,
	datad => \i6|mux2|Y[2]~3_combout\,
	combout => \i6|mux2|Y[5]~10_combout\);

-- Location: LCCOMB_X46_Y19_N26
\i6|mux2|Y[5]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[5]~11_combout\ = (\i6|mux2|Y[2]~0_combout\ & (((\i6|R3|F6|F1|B~q\) # (\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[2]~0_combout\ & (\i6|mux2|Y[5]~10_combout\ & ((!\i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[5]~10_combout\,
	datac => \i6|R3|F6|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[5]~11_combout\);

-- Location: LCCOMB_X46_Y19_N0
\i6|mux2|Y[5]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[5]~12_combout\ = (\i6|mux2|Y[5]~11_combout\ & (((\i6|R7|F6|F1|B~q\) # (!\i6|mux2|Y[2]~1_combout\)))) # (!\i6|mux2|Y[5]~11_combout\ & (\i6|R8|F6|F1|B~q\ & ((\i6|mux2|Y[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R8|F6|F1|B~q\,
	datab => \i6|mux2|Y[5]~11_combout\,
	datac => \i6|R7|F6|F1|B~q\,
	datad => \i6|mux2|Y[2]~1_combout\,
	combout => \i6|mux2|Y[5]~12_combout\);

-- Location: LCCOMB_X46_Y19_N20
\i6|mux2|Y[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(5) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[5]~12_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y\(5),
	datac => \i6|mux2|Y[5]~12_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(5));

-- Location: FF_X48_Y19_N31
\i7|D2_output_s[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux2|Y\(5),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(5));

-- Location: LCCOMB_X42_Y21_N8
\i13|Y[5]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[5]~22_combout\ = (\i13|Y[9]~6_combout\ & (((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & ((\i13|Y[9]~5_combout\ & ((\i18|mux_output_s\(5)))) # (!\i13|Y[9]~5_combout\ & (\i7|D2_output_s\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(5),
	datab => \i13|Y[9]~6_combout\,
	datac => \i18|mux_output_s\(5),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[5]~22_combout\);

-- Location: LCCOMB_X42_Y21_N26
\i13|Y[5]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[5]~23_combout\ = (\i13|Y[9]~6_combout\ & ((\i13|Y[5]~22_combout\ & ((\i14|func_op\(7)))) # (!\i13|Y[5]~22_combout\ & (\i17|Y[5]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & (((\i13|Y[5]~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i17|Y[5]~5_combout\,
	datab => \i13|Y[9]~6_combout\,
	datac => \i13|Y[5]~22_combout\,
	datad => \i14|func_op\(7),
	combout => \i13|Y[5]~23_combout\);

-- Location: LCCOMB_X42_Y21_N20
\i13|Y[5]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[5]~24_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\ & ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\)))) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (((\i13|Y[5]~23_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\,
	datac => \i13|Y[5]~23_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	combout => \i13|Y[5]~24_combout\);

-- Location: LCCOMB_X40_Y22_N22
\i14|Z~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~3_combout\ = (\i14|Add1~10_combout\) # ((\i14|Add1~12_combout\) # ((\i14|Add1~14_combout\) # (\i14|Add1~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~10_combout\,
	datab => \i14|Add1~12_combout\,
	datac => \i14|Add1~14_combout\,
	datad => \i14|Add1~16_combout\,
	combout => \i14|Z~3_combout\);

-- Location: LCCOMB_X40_Y21_N30
\i14|Add1~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add1~30_combout\ = \i12|Y[15]~66_combout\ $ (\i14|Add1~29\ $ (!\i13|Y[15]~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[15]~66_combout\,
	datad => \i13|Y[15]~54_combout\,
	cin => \i14|Add1~29\,
	combout => \i14|Add1~30_combout\);

-- Location: LCCOMB_X40_Y22_N0
\i14|Z~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~5_combout\ = (\i14|Add1~26_combout\) # ((\i14|Add1~30_combout\) # ((\i14|Add1~24_combout\) # (\i14|Add1~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~26_combout\,
	datab => \i14|Add1~30_combout\,
	datac => \i14|Add1~24_combout\,
	datad => \i14|Add1~28_combout\,
	combout => \i14|Z~5_combout\);

-- Location: LCCOMB_X41_Y21_N8
\i14|Z~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~4_combout\ = (\i14|Add1~0_combout\) # ((\i14|Add1~22_combout\) # ((\i14|Add1~18_combout\) # (\i14|Add1~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~0_combout\,
	datab => \i14|Add1~22_combout\,
	datac => \i14|Add1~18_combout\,
	datad => \i14|Add1~20_combout\,
	combout => \i14|Z~4_combout\);

-- Location: LCCOMB_X39_Y18_N6
\i14|Z~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~2_combout\ = (\i14|Add1~4_combout\) # ((\i14|Add1~2_combout\) # ((\i14|Add1~8_combout\) # (\i14|Add1~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~4_combout\,
	datab => \i14|Add1~2_combout\,
	datac => \i14|Add1~8_combout\,
	datad => \i14|Add1~6_combout\,
	combout => \i14|Z~2_combout\);

-- Location: LCCOMB_X40_Y22_N26
\i14|Z~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~6_combout\ = (\i14|Z~3_combout\) # ((\i14|Z~5_combout\) # ((\i14|Z~4_combout\) # (\i14|Z~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Z~3_combout\,
	datab => \i14|Z~5_combout\,
	datac => \i14|Z~4_combout\,
	datad => \i14|Z~2_combout\,
	combout => \i14|Z~6_combout\);

-- Location: LCCOMB_X39_Y20_N0
\i14|Z~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~36_combout\ = (\i14|Add2~2_combout\) # ((\i14|Add2~8_combout\) # ((\i14|Add2~4_combout\) # (\i14|Add2~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~2_combout\,
	datab => \i14|Add2~8_combout\,
	datac => \i14|Add2~4_combout\,
	datad => \i14|Add2~6_combout\,
	combout => \i14|Z~36_combout\);

-- Location: LCCOMB_X39_Y20_N30
\i14|Z~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~37_combout\ = (\i14|Add2~16_combout\) # ((\i14|Add2~14_combout\) # ((\i14|Add2~12_combout\) # (\i14|Add2~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~16_combout\,
	datab => \i14|Add2~14_combout\,
	datac => \i14|Add2~12_combout\,
	datad => \i14|Add2~10_combout\,
	combout => \i14|Z~37_combout\);

-- Location: LCCOMB_X39_Y21_N30
\i14|Add2~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add2~30_combout\ = \i14|Add2~29\ $ (\i14|Add1~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \i14|Add1~30_combout\,
	cin => \i14|Add2~29\,
	combout => \i14|Add2~30_combout\);

-- Location: LCCOMB_X40_Y20_N30
\i14|Z~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~39_combout\ = (\i14|Add2~26_combout\) # ((\i14|Add2~30_combout\) # ((\i14|Add2~28_combout\) # (\i14|Add2~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~26_combout\,
	datab => \i14|Add2~30_combout\,
	datac => \i14|Add2~28_combout\,
	datad => \i14|Add2~24_combout\,
	combout => \i14|Z~39_combout\);

-- Location: LCCOMB_X38_Y21_N16
\i14|Z~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~38_combout\ = (\i14|Add2~20_combout\) # ((\i14|Add2~18_combout\) # ((\i14|Add2~0_combout\) # (\i14|Add2~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~20_combout\,
	datab => \i14|Add2~18_combout\,
	datac => \i14|Add2~0_combout\,
	datad => \i14|Add2~22_combout\,
	combout => \i14|Z~38_combout\);

-- Location: LCCOMB_X40_Y20_N16
\i14|Z~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~40_combout\ = (\i14|Z~36_combout\) # ((\i14|Z~37_combout\) # ((\i14|Z~39_combout\) # (\i14|Z~38_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Z~36_combout\,
	datab => \i14|Z~37_combout\,
	datac => \i14|Z~39_combout\,
	datad => \i14|Z~38_combout\,
	combout => \i14|Z~40_combout\);

-- Location: LCCOMB_X38_Y20_N6
\i14|Z~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~33_combout\ = (\i12|Y[7]~41_combout\) # ((\i12|Y[4]~14_combout\) # ((\i12|Y[5]~33_combout\) # (\i12|Y[6]~37_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[7]~41_combout\,
	datab => \i12|Y[4]~14_combout\,
	datac => \i12|Y[5]~33_combout\,
	datad => \i12|Y[6]~37_combout\,
	combout => \i14|Z~33_combout\);

-- Location: LCCOMB_X45_Y18_N28
\i14|Z~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~34_combout\ = (\i12|Y[0]~68_combout\) # ((\i12|Y[1]~67_combout\) # ((\i12|Y[2]~22_combout\) # (\i12|Y[8]~45_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[0]~68_combout\,
	datab => \i12|Y[1]~67_combout\,
	datac => \i12|Y[2]~22_combout\,
	datad => \i12|Y[8]~45_combout\,
	combout => \i14|Z~34_combout\);

-- Location: LCCOMB_X40_Y20_N8
\i14|Z~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~35_combout\ = (\i12|Y[3]~18_combout\) # ((\i14|Z~33_combout\) # (\i14|Z~34_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[3]~18_combout\,
	datac => \i14|Z~33_combout\,
	datad => \i14|Z~34_combout\,
	combout => \i14|Z~35_combout\);

-- Location: LCCOMB_X38_Y20_N14
\i14|Z~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~25_combout\ = (\i12|Y[7]~41_combout\ & (\i12|Y[0]~68_combout\ & (\i12|Y[5]~33_combout\ & \i12|Y[3]~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[7]~41_combout\,
	datab => \i12|Y[0]~68_combout\,
	datac => \i12|Y[5]~33_combout\,
	datad => \i12|Y[3]~18_combout\,
	combout => \i14|Z~25_combout\);

-- Location: LCCOMB_X38_Y21_N0
\i14|Z~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~23_combout\ = ((\i13|Y[7]~30_combout\) # (\i13|Y[6]~27_combout\)) # (!\i12|Y[6]~37_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[6]~37_combout\,
	datac => \i13|Y[7]~30_combout\,
	datad => \i13|Y[6]~27_combout\,
	combout => \i14|Z~23_combout\);

-- Location: LCCOMB_X38_Y21_N18
\i14|Z~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~24_combout\ = (\i13|Y[15]~54_combout\) # (((\i14|Z~23_combout\) # (!\i12|Y[15]~66_combout\)) # (!\i14|Carry~77_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[15]~54_combout\,
	datab => \i14|Carry~77_combout\,
	datac => \i12|Y[15]~66_combout\,
	datad => \i14|Z~23_combout\,
	combout => \i14|Z~24_combout\);

-- Location: LCCOMB_X43_Y20_N24
\i14|Z~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~17_combout\ = (\i13|Y[9]~36_combout\) # (((\i13|Y[10]~39_combout\) # (!\i12|Y[10]~51_combout\)) # (!\i12|Y[9]~48_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~36_combout\,
	datab => \i12|Y[9]~48_combout\,
	datac => \i13|Y[10]~39_combout\,
	datad => \i12|Y[10]~51_combout\,
	combout => \i14|Z~17_combout\);

-- Location: LCCOMB_X43_Y20_N22
\i14|Z~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~18_combout\ = ((\i13|Y[12]~45_combout\) # ((\i14|Z~17_combout\) # (!\i14|Z~41_combout\))) # (!\i12|Y[12]~57_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~57_combout\,
	datab => \i13|Y[12]~45_combout\,
	datac => \i14|Z~41_combout\,
	datad => \i14|Z~17_combout\,
	combout => \i14|Z~18_combout\);

-- Location: LCCOMB_X45_Y18_N4
\i14|Z~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~21_combout\ = (\i13|Y[2]~15_combout\) # ((\i13|Y[5]~24_combout\) # (!\i12|Y[2]~22_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i13|Y[2]~15_combout\,
	datac => \i12|Y[2]~22_combout\,
	datad => \i13|Y[5]~24_combout\,
	combout => \i14|Z~21_combout\);

-- Location: LCCOMB_X40_Y22_N8
\i14|Z~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~19_combout\ = (\i13|Y[1]~18_combout\) # ((\i13|Y[3]~12_combout\) # (!\i12|Y[1]~67_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i13|Y[1]~18_combout\,
	datac => \i12|Y[1]~67_combout\,
	datad => \i13|Y[3]~12_combout\,
	combout => \i14|Z~19_combout\);

-- Location: LCCOMB_X41_Y21_N12
\i14|Z~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~20_combout\ = (\i14|Z~19_combout\) # ((\i13|Y[13]~48_combout\) # ((!\i14|NotAnd_A_notB~0_combout\) # (!\i12|Y[13]~60_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Z~19_combout\,
	datab => \i13|Y[13]~48_combout\,
	datac => \i12|Y[13]~60_combout\,
	datad => \i14|NotAnd_A_notB~0_combout\,
	combout => \i14|Z~20_combout\);

-- Location: LCCOMB_X45_Y18_N2
\i14|Z~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~22_combout\ = (\i13|Y[0]~21_combout\) # (((\i14|Z~21_combout\) # (\i14|Z~20_combout\)) # (!\i14|Carry~52_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[0]~21_combout\,
	datab => \i14|Carry~52_combout\,
	datac => \i14|Z~21_combout\,
	datad => \i14|Z~20_combout\,
	combout => \i14|Z~22_combout\);

-- Location: LCCOMB_X39_Y20_N8
\i14|Z~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~26_combout\ = ((\i14|Z~24_combout\) # ((\i14|Z~18_combout\) # (\i14|Z~22_combout\))) # (!\i14|Z~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Z~25_combout\,
	datab => \i14|Z~24_combout\,
	datac => \i14|Z~18_combout\,
	datad => \i14|Z~22_combout\,
	combout => \i14|Z~26_combout\);

-- Location: FF_X46_Y16_N23
\i6|R4|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F16|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F16|F1|B~q\);

-- Location: FF_X46_Y17_N5
\i6|R6|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F16|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F16|F1|B~q\);

-- Location: FF_X46_Y16_N25
\i6|R2|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F16|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F16|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N4
\i6|mux2|Y[15]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[15]~50_combout\ = (\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\) # ((\i6|R6|F16|F1|B~q\)))) # (!\i6|mux2|Y[2]~3_combout\ & (!\i6|mux2|Y[2]~2_combout\ & ((\i6|R2|F16|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~3_combout\,
	datab => \i6|mux2|Y[2]~2_combout\,
	datac => \i6|R6|F16|F1|B~q\,
	datad => \i6|R2|F16|F1|B~q\,
	combout => \i6|mux2|Y[15]~50_combout\);

-- Location: LCCOMB_X46_Y17_N22
\i6|mux2|Y[15]~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[15]~51_combout\ = (\i6|mux2|Y[15]~50_combout\ & ((\i6|R4|F16|F1|B~q\) # ((!\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[15]~50_combout\ & (((\i6|R5|F16|F1|B~q\ & \i6|mux2|Y[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F16|F1|B~q\,
	datab => \i6|mux2|Y[15]~50_combout\,
	datac => \i6|R5|F16|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[15]~51_combout\);

-- Location: FF_X46_Y20_N15
\i6|R8|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F16|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F16|F1|B~q\);

-- Location: LCCOMB_X46_Y20_N14
\i6|mux2|Y[15]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[15]~52_combout\ = (\i6|mux2|Y[2]~1_combout\ & (((\i6|R8|F16|F1|B~q\) # (\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[2]~1_combout\ & (\i6|mux2|Y[15]~51_combout\ & ((!\i6|mux2|Y[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[15]~51_combout\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|R8|F16|F1|B~q\,
	datad => \i6|mux2|Y[2]~0_combout\,
	combout => \i6|mux2|Y[15]~52_combout\);

-- Location: FF_X47_Y20_N19
\i6|R7|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F16|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F16|F1|B~q\);

-- Location: FF_X46_Y19_N23
\i6|R3|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F16|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F16|F1|B~q\);

-- Location: LCCOMB_X46_Y20_N22
\i6|mux2|Y[15]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[15]~53_combout\ = (\i6|mux2|Y[15]~52_combout\ & ((\i6|R7|F16|F1|B~q\) # ((!\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[15]~52_combout\ & (((\i6|R3|F16|F1|B~q\ & \i6|mux2|Y[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[15]~52_combout\,
	datab => \i6|R7|F16|F1|B~q\,
	datac => \i6|R3|F16|F1|B~q\,
	datad => \i6|mux2|Y[2]~0_combout\,
	combout => \i6|mux2|Y[15]~53_combout\);

-- Location: LCCOMB_X46_Y20_N10
\i6|mux2|Y[15]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(15) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[15]~53_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(15),
	datac => \i6|mux2|Y[15]~53_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(15));

-- Location: LCCOMB_X46_Y20_N30
\i7|D2_output_s[15]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D2_output_s[15]~feeder_combout\ = \i6|mux2|Y\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux2|Y\(15),
	combout => \i7|D2_output_s[15]~feeder_combout\);

-- Location: FF_X46_Y20_N31
\i7|D2_output_s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D2_output_s[15]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(15));

-- Location: LCCOMB_X44_Y21_N0
\i13|Y[15]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[15]~52_combout\ = (\i13|Y[9]~5_combout\ & ((\i18|mux_output_s\(15)) # ((\i13|Y[9]~6_combout\)))) # (!\i13|Y[9]~5_combout\ & (((\i7|D2_output_s\(15) & !\i13|Y[9]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|mux_output_s\(15),
	datab => \i7|D2_output_s\(15),
	datac => \i13|Y[9]~5_combout\,
	datad => \i13|Y[9]~6_combout\,
	combout => \i13|Y[15]~52_combout\);

-- Location: LCCOMB_X44_Y21_N10
\i13|Y[15]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[15]~53_combout\ = (\i13|Y[15]~52_combout\ & ((\i14|func_op\(17)) # ((!\i13|Y[9]~6_combout\)))) # (!\i13|Y[15]~52_combout\ & (((\i17|Y[15]~15_combout\ & \i13|Y[9]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(17),
	datab => \i13|Y[15]~52_combout\,
	datac => \i17|Y[15]~15_combout\,
	datad => \i13|Y[9]~6_combout\,
	combout => \i13|Y[15]~53_combout\);

-- Location: LCCOMB_X44_Y21_N22
\i14|NotAnd_A_B~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~27_combout\ = (\i12|Y[15]~66_combout\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[15]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[15]~66_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i13|Y[15]~53_combout\,
	combout => \i14|NotAnd_A_B~27_combout\);

-- Location: LCCOMB_X38_Y20_N10
\i14|Z~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~31_combout\ = (((!\i14|NotAnd_A_B~27_combout\) # (!\i13|Y[7]~30_combout\)) # (!\i14|NotAnd_A_B~21_combout\)) # (!\i14|NotAnd_A_B~20_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~20_combout\,
	datab => \i14|NotAnd_A_B~21_combout\,
	datac => \i13|Y[7]~30_combout\,
	datad => \i14|NotAnd_A_B~27_combout\,
	combout => \i14|Z~31_combout\);

-- Location: LCCOMB_X38_Y20_N24
\i14|Z~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~30_combout\ = (((!\i14|NotAnd_A_B~16_combout\) # (!\i13|Y[0]~21_combout\)) # (!\i14|NotAnd_A_B~17_combout\)) # (!\i13|Y[5]~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[5]~24_combout\,
	datab => \i14|NotAnd_A_B~17_combout\,
	datac => \i13|Y[0]~21_combout\,
	datad => \i14|NotAnd_A_B~16_combout\,
	combout => \i14|Z~30_combout\);

-- Location: LCCOMB_X39_Y18_N0
\i14|NotAnd_A_B~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~18_combout\ = (\i12|Y[1]~67_combout\ & \i13|Y[1]~18_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i12|Y[1]~67_combout\,
	datac => \i13|Y[1]~18_combout\,
	combout => \i14|NotAnd_A_B~18_combout\);

-- Location: LCCOMB_X38_Y20_N30
\i14|Z~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~29_combout\ = (((!\i14|NotAnd_A_B~18_combout\) # (!\i14|NotAnd_A_B~26_combout\)) # (!\i14|NotAnd_A_B~25_combout\)) # (!\i13|Y[3]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[3]~12_combout\,
	datab => \i14|NotAnd_A_B~25_combout\,
	datac => \i14|NotAnd_A_B~26_combout\,
	datad => \i14|NotAnd_A_B~18_combout\,
	combout => \i14|Z~29_combout\);

-- Location: LCCOMB_X41_Y19_N30
\i14|NotAnd_A_B~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|NotAnd_A_B~22_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i12|Y[9]~48_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[9]~35_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i13|Y[9]~35_combout\,
	datad => \i12|Y[9]~48_combout\,
	combout => \i14|NotAnd_A_B~22_combout\);

-- Location: LCCOMB_X41_Y19_N12
\i14|Z~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~27_combout\ = (((!\i14|NotAnd_A_B~19_combout\) # (!\i14|NotAnd_A_B~24_combout\)) # (!\i14|NotAnd_A_B~23_combout\)) # (!\i14|NotAnd_A_B~22_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~22_combout\,
	datab => \i14|NotAnd_A_B~23_combout\,
	datac => \i14|NotAnd_A_B~24_combout\,
	datad => \i14|NotAnd_A_B~19_combout\,
	combout => \i14|Z~27_combout\);

-- Location: LCCOMB_X38_Y20_N16
\i14|Z~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~28_combout\ = (\i14|Z~27_combout\) # (!\i14|Z~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i14|Z~25_combout\,
	datad => \i14|Z~27_combout\,
	combout => \i14|Z~28_combout\);

-- Location: LCCOMB_X38_Y20_N28
\i14|Z~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~32_combout\ = (\i14|Z~31_combout\) # ((\i14|Z~30_combout\) # ((\i14|Z~29_combout\) # (\i14|Z~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Z~31_combout\,
	datab => \i14|Z~30_combout\,
	datac => \i14|Z~29_combout\,
	datad => \i14|Z~28_combout\,
	combout => \i14|Z~32_combout\);

-- Location: LCCOMB_X39_Y20_N6
\i14|func_op[0]~78\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[0]~78_combout\ = (\i14|func_op[17]~7_combout\ & ((\i14|func_op[4]~6_combout\ & (!\i14|Z~26_combout\)) # (!\i14|func_op[4]~6_combout\ & ((!\i14|Z~32_combout\))))) # (!\i14|func_op[17]~7_combout\ & (\i14|func_op[4]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110001101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[17]~7_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i14|Z~26_combout\,
	datad => \i14|Z~32_combout\,
	combout => \i14|func_op[0]~78_combout\);

-- Location: LCCOMB_X41_Y20_N30
\i14|Add0~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add0~30_combout\ = \i14|Add3~30_combout\ $ (\i14|Add0~29\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~30_combout\,
	cin => \i14|Add0~29\,
	combout => \i14|Add0~30_combout\);

-- Location: LCCOMB_X40_Y20_N26
\i14|Z~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~12_combout\ = (\i14|Add0~2_combout\) # ((\i14|Add0~8_combout\) # ((\i14|Add0~4_combout\) # (\i14|Add0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add0~2_combout\,
	datab => \i14|Add0~8_combout\,
	datac => \i14|Add0~4_combout\,
	datad => \i14|Add0~6_combout\,
	combout => \i14|Z~12_combout\);

-- Location: LCCOMB_X40_Y20_N28
\i14|Z~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~13_combout\ = (\i14|Add0~0_combout\) # ((\i14|Add0~10_combout\) # ((\i14|Add0~12_combout\) # (\i14|Add0~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add0~0_combout\,
	datab => \i14|Add0~10_combout\,
	datac => \i14|Add0~12_combout\,
	datad => \i14|Add0~14_combout\,
	combout => \i14|Z~13_combout\);

-- Location: LCCOMB_X40_Y20_N10
\i14|Z~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~14_combout\ = (\i14|Add0~16_combout\) # ((\i14|Add0~18_combout\) # ((\i14|Z~12_combout\) # (\i14|Z~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add0~16_combout\,
	datab => \i14|Add0~18_combout\,
	datac => \i14|Z~12_combout\,
	datad => \i14|Z~13_combout\,
	combout => \i14|Z~14_combout\);

-- Location: LCCOMB_X40_Y20_N24
\i14|Z~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~15_combout\ = (\i14|Add0~24_combout\) # ((\i14|Add0~22_combout\) # ((\i14|Add0~20_combout\) # (\i14|Z~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add0~24_combout\,
	datab => \i14|Add0~22_combout\,
	datac => \i14|Add0~20_combout\,
	datad => \i14|Z~14_combout\,
	combout => \i14|Z~15_combout\);

-- Location: LCCOMB_X40_Y20_N2
\i14|Z~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~16_combout\ = (\i14|Add0~26_combout\) # ((\i14|Add0~28_combout\) # ((\i14|Add0~30_combout\) # (\i14|Z~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add0~26_combout\,
	datab => \i14|Add0~28_combout\,
	datac => \i14|Add0~30_combout\,
	datad => \i14|Z~15_combout\,
	combout => \i14|Z~16_combout\);

-- Location: LCCOMB_X40_Y20_N14
\i14|func_op[0]~79\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[0]~79_combout\ = (\i14|func_op[17]~7_combout\ & (((\i14|func_op[0]~78_combout\)))) # (!\i14|func_op[17]~7_combout\ & ((\i14|func_op[0]~78_combout\ & (!\i14|Z~35_combout\)) # (!\i14|func_op[0]~78_combout\ & ((!\i14|Z~16_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[17]~7_combout\,
	datab => \i14|Z~35_combout\,
	datac => \i14|func_op[0]~78_combout\,
	datad => \i14|Z~16_combout\,
	combout => \i14|func_op[0]~79_combout\);

-- Location: LCCOMB_X38_Y20_N8
\i14|Z~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~10_combout\ = (\i14|Add3~26_combout\) # ((\i14|Add3~24_combout\) # ((\i14|Add3~30_combout\) # (\i14|Add3~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~26_combout\,
	datab => \i14|Add3~24_combout\,
	datac => \i14|Add3~30_combout\,
	datad => \i14|Add3~28_combout\,
	combout => \i14|Z~10_combout\);

-- Location: LCCOMB_X39_Y20_N4
\i14|Z~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~8_combout\ = (\i14|Add3~12_combout\) # ((\i14|Add3~16_combout\) # ((\i14|Add3~14_combout\) # (\i14|Add3~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~12_combout\,
	datab => \i14|Add3~16_combout\,
	datac => \i14|Add3~14_combout\,
	datad => \i14|Add3~10_combout\,
	combout => \i14|Z~8_combout\);

-- Location: LCCOMB_X39_Y18_N12
\i14|Z~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~7_combout\ = (\i14|Add3~8_combout\) # ((\i14|Add3~6_combout\) # ((\i14|Add3~4_combout\) # (\i14|Add3~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~8_combout\,
	datab => \i14|Add3~6_combout\,
	datac => \i14|Add3~4_combout\,
	datad => \i14|Add3~2_combout\,
	combout => \i14|Z~7_combout\);

-- Location: LCCOMB_X41_Y21_N26
\i14|Z~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~9_combout\ = (\i14|Add3~20_combout\) # ((\i14|Add3~22_combout\) # ((\i14|Add3~18_combout\) # (\i14|Add3~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~20_combout\,
	datab => \i14|Add3~22_combout\,
	datac => \i14|Add3~18_combout\,
	datad => \i14|Add3~0_combout\,
	combout => \i14|Z~9_combout\);

-- Location: LCCOMB_X39_Y20_N26
\i14|Z~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Z~11_combout\ = (\i14|Z~10_combout\) # ((\i14|Z~8_combout\) # ((\i14|Z~7_combout\) # (\i14|Z~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Z~10_combout\,
	datab => \i14|Z~8_combout\,
	datac => \i14|Z~7_combout\,
	datad => \i14|Z~9_combout\,
	combout => \i14|Z~11_combout\);

-- Location: LCCOMB_X40_Y20_N4
\i14|func_op[0]~80\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[0]~80_combout\ = (\i14|func_op[4]~5_combout\ & (((\i14|func_op[4]~82_combout\)))) # (!\i14|func_op[4]~5_combout\ & ((\i14|func_op[4]~82_combout\ & ((!\i14|Z~11_combout\))) # (!\i14|func_op[4]~82_combout\ & (\i14|func_op[0]~79_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[0]~79_combout\,
	datab => \i14|func_op[4]~5_combout\,
	datac => \i14|Z~11_combout\,
	datad => \i14|func_op[4]~82_combout\,
	combout => \i14|func_op[0]~80_combout\);

-- Location: LCCOMB_X40_Y20_N18
\i14|func_op[0]~81\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[0]~81_combout\ = (\i14|func_op[0]~80_combout\ & (((!\i14|func_op[4]~5_combout\) # (!\i14|Z~40_combout\)))) # (!\i14|func_op[0]~80_combout\ & (!\i14|Z~6_combout\ & ((\i14|func_op[4]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Z~6_combout\,
	datab => \i14|Z~40_combout\,
	datac => \i14|func_op[0]~80_combout\,
	datad => \i14|func_op[4]~5_combout\,
	combout => \i14|func_op[0]~81_combout\);

-- Location: LCCOMB_X40_Y20_N0
\i14|func_op[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(0) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[0]~81_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|func_op\(0),
	datac => \i14|func_op[0]~81_combout\,
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(0));

-- Location: LCCOMB_X40_Y20_N20
\i15|zs~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|zs~feeder_combout\ = \i14|func_op\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(0),
	combout => \i15|zs~feeder_combout\);

-- Location: FF_X40_Y20_N21
\i15|zs\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i15|zs~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|zs~q\);

-- Location: LCCOMB_X51_Y20_N18
\i18|zs~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i18|zs~feeder_combout\ = \i15|zs~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i15|zs~q\,
	combout => \i18|zs~feeder_combout\);

-- Location: FF_X51_Y20_N19
\i18|zs\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i18|zs~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|zs~q\);

-- Location: LCCOMB_X51_Y20_N10
\i20|Zs~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i20|Zs~feeder_combout\ = \i18|zs~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i18|zs~q\,
	combout => \i20|Zs~feeder_combout\);

-- Location: FF_X51_Y20_N11
\i20|Zs\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i20|Zs~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i20|Zs~q\);

-- Location: LCCOMB_X51_Y20_N12
\i18|cs~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i18|cs~feeder_combout\ = \i15|cs~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i15|cs~q\,
	combout => \i18|cs~feeder_combout\);

-- Location: FF_X51_Y20_N13
\i18|cs\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i18|cs~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|cs~q\);

-- Location: LCCOMB_X51_Y20_N20
\i19|Cs~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i19|Cs~feeder_combout\ = \i18|cs~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i18|cs~q\,
	combout => \i19|Cs~feeder_combout\);

-- Location: FF_X51_Y20_N21
\i19|Cs\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i19|Cs~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i19|Cs~q\);

-- Location: LCCOMB_X51_Y20_N22
\i15|sel_lines_s[14]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|sel_lines_s[14]~feeder_combout\ = \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a23\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a23\,
	combout => \i15|sel_lines_s[14]~feeder_combout\);

-- Location: FF_X51_Y20_N23
\i15|sel_lines_s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i15|sel_lines_s[14]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|sel_lines_s\(14));

-- Location: FF_X51_Y20_N27
\i18|sel_lines_s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i15|sel_lines_s\(14),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|sel_lines_s\(14));

-- Location: FF_X51_Y20_N25
\i15|sel_lines_s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a24\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|sel_lines_s\(15));

-- Location: LCCOMB_X51_Y20_N28
\i18|sel_lines_s[15]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i18|sel_lines_s[15]~feeder_combout\ = \i15|sel_lines_s\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i15|sel_lines_s\(15),
	combout => \i18|sel_lines_s[15]~feeder_combout\);

-- Location: FF_X51_Y20_N29
\i18|sel_lines_s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i18|sel_lines_s[15]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|sel_lines_s\(15));

-- Location: LCCOMB_X51_Y20_N26
\i22|Y~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i22|Y~0_combout\ = (\i18|sel_lines_s\(14) & (((\i19|Cs~q\ & !\i18|sel_lines_s\(15))))) # (!\i18|sel_lines_s\(14) & ((\i20|Zs~q\) # ((!\i18|sel_lines_s\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i20|Zs~q\,
	datab => \i19|Cs~q\,
	datac => \i18|sel_lines_s\(14),
	datad => \i18|sel_lines_s\(15),
	combout => \i22|Y~0_combout\);

-- Location: LCCOMB_X47_Y17_N24
\i6|generate_enf:6:and1|Y\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|generate_enf:6:and1|Y~combout\ = (\i22|Y~0_combout\ & (\i21|Y[1]~1_combout\ & (!\i21|Y[0]~5_combout\ & \i21|Y[2]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i22|Y~0_combout\,
	datab => \i21|Y[1]~1_combout\,
	datac => \i21|Y[0]~5_combout\,
	datad => \i21|Y[2]~3_combout\,
	combout => \i6|generate_enf:6:and1|Y~combout\);

-- Location: FF_X44_Y17_N19
\i6|R7|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F3|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F3|F1|B~q\);

-- Location: FF_X44_Y16_N5
\i6|R3|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F3|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F3|F1|B~q\);

-- Location: FF_X43_Y17_N29
\i6|R8|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F3|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F3|F1|B~q\);

-- Location: FF_X46_Y17_N1
\i6|R6|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F3|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:5:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R6|F3|F1|B~q\);

-- Location: FF_X45_Y16_N25
\i6|R2|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F3|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:1:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R2|F3|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N0
\i6|mux2|Y[2]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~54_combout\ = (\i6|mux2|Y[2]~3_combout\ & ((\i6|mux2|Y[2]~2_combout\) # ((\i6|R6|F3|F1|B~q\)))) # (!\i6|mux2|Y[2]~3_combout\ & (!\i6|mux2|Y[2]~2_combout\ & ((\i6|R2|F3|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~3_combout\,
	datab => \i6|mux2|Y[2]~2_combout\,
	datac => \i6|R6|F3|F1|B~q\,
	datad => \i6|R2|F3|F1|B~q\,
	combout => \i6|mux2|Y[2]~54_combout\);

-- Location: FF_X46_Y17_N3
\i6|R5|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F3|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F3|F1|B~q\);

-- Location: FF_X45_Y16_N23
\i6|R4|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F3|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:3:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R4|F3|F1|B~q\);

-- Location: LCCOMB_X46_Y17_N2
\i6|mux2|Y[2]~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~55_combout\ = (\i6|mux2|Y[2]~2_combout\ & ((\i6|mux2|Y[2]~54_combout\ & ((\i6|R4|F3|F1|B~q\))) # (!\i6|mux2|Y[2]~54_combout\ & (\i6|R5|F3|F1|B~q\)))) # (!\i6|mux2|Y[2]~2_combout\ & (\i6|mux2|Y[2]~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~2_combout\,
	datab => \i6|mux2|Y[2]~54_combout\,
	datac => \i6|R5|F3|F1|B~q\,
	datad => \i6|R4|F3|F1|B~q\,
	combout => \i6|mux2|Y[2]~55_combout\);

-- Location: LCCOMB_X43_Y17_N28
\i6|mux2|Y[2]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~56_combout\ = (\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[2]~0_combout\) # ((\i6|R8|F3|F1|B~q\)))) # (!\i6|mux2|Y[2]~1_combout\ & (!\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~55_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~1_combout\,
	datab => \i6|mux2|Y[2]~0_combout\,
	datac => \i6|R8|F3|F1|B~q\,
	datad => \i6|mux2|Y[2]~55_combout\,
	combout => \i6|mux2|Y[2]~56_combout\);

-- Location: LCCOMB_X43_Y18_N20
\i6|mux2|Y[2]~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[2]~57_combout\ = (\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~56_combout\ & (\i6|R7|F3|F1|B~q\)) # (!\i6|mux2|Y[2]~56_combout\ & ((\i6|R3|F3|F1|B~q\))))) # (!\i6|mux2|Y[2]~0_combout\ & (((\i6|mux2|Y[2]~56_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F3|F1|B~q\,
	datab => \i6|mux2|Y[2]~0_combout\,
	datac => \i6|R3|F3|F1|B~q\,
	datad => \i6|mux2|Y[2]~56_combout\,
	combout => \i6|mux2|Y[2]~57_combout\);

-- Location: LCCOMB_X43_Y18_N30
\i6|mux2|Y[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(2) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[2]~57_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(2),
	datab => \i6|mux2|Y[15]~8clkctrl_outclk\,
	datac => \i6|mux2|Y[2]~57_combout\,
	combout => \i6|mux2|Y\(2));

-- Location: FF_X43_Y18_N1
\i7|D2_output_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux2|Y\(2),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(2));

-- Location: LCCOMB_X43_Y18_N0
\i13|Y[2]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[2]~13_combout\ = (\i13|Y[9]~5_combout\ & (\i13|Y[9]~6_combout\)) # (!\i13|Y[9]~5_combout\ & ((\i13|Y[9]~6_combout\ & ((\i17|Y[2]~2_combout\))) # (!\i13|Y[9]~6_combout\ & (\i7|D2_output_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[9]~5_combout\,
	datab => \i13|Y[9]~6_combout\,
	datac => \i7|D2_output_s\(2),
	datad => \i17|Y[2]~2_combout\,
	combout => \i13|Y[2]~13_combout\);

-- Location: LCCOMB_X43_Y18_N4
\i13|Y[2]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[2]~14_combout\ = (\i13|Y[9]~5_combout\ & ((\i13|Y[2]~13_combout\ & ((\i14|func_op\(4)))) # (!\i13|Y[2]~13_combout\ & (\i18|mux_output_s\(2))))) # (!\i13|Y[9]~5_combout\ & (((\i13|Y[2]~13_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|mux_output_s\(2),
	datab => \i14|func_op\(4),
	datac => \i13|Y[9]~5_combout\,
	datad => \i13|Y[2]~13_combout\,
	combout => \i13|Y[2]~14_combout\);

-- Location: LCCOMB_X43_Y18_N26
\i13|Y[2]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[2]~15_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & (((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\)))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & 
-- ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i13|Y[2]~14_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\,
	datac => \i13|Y[2]~14_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i13|Y[2]~15_combout\);

-- Location: LCCOMB_X38_Y20_N0
\i14|func_op[4]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~17_combout\ = (\i14|func_op[4]~6_combout\ & (((!\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[4]~6_combout\ & ((\i14|func_op[17]~7_combout\ & (!\i14|NotAnd_A_B~17_combout\)) # (!\i14|func_op[17]~7_combout\ & ((\i14|Add0~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~17_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i14|Add0~4_combout\,
	datad => \i14|func_op[17]~7_combout\,
	combout => \i14|func_op[4]~17_combout\);

-- Location: LCCOMB_X38_Y20_N18
\i14|func_op[4]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~18_combout\ = (\i12|Y[2]~22_combout\ & ((\i14|func_op[4]~17_combout\) # ((\i13|Y[2]~15_combout\ & \i14|func_op[4]~6_combout\)))) # (!\i12|Y[2]~22_combout\ & (\i14|func_op[4]~17_combout\ $ (((\i14|func_op[4]~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[2]~22_combout\,
	datab => \i14|func_op[4]~17_combout\,
	datac => \i13|Y[2]~15_combout\,
	datad => \i14|func_op[4]~6_combout\,
	combout => \i14|func_op[4]~18_combout\);

-- Location: LCCOMB_X39_Y18_N16
\i14|func_op[4]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~19_combout\ = (\i14|func_op[4]~82_combout\ & (((\i14|func_op[4]~5_combout\)))) # (!\i14|func_op[4]~82_combout\ & ((\i14|func_op[4]~5_combout\ & (\i14|Add1~4_combout\)) # (!\i14|func_op[4]~5_combout\ & ((\i14|func_op[4]~18_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add1~4_combout\,
	datab => \i14|func_op[4]~82_combout\,
	datac => \i14|func_op[4]~18_combout\,
	datad => \i14|func_op[4]~5_combout\,
	combout => \i14|func_op[4]~19_combout\);

-- Location: LCCOMB_X39_Y18_N26
\i14|func_op[4]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~20_combout\ = (\i14|func_op[4]~19_combout\ & (((\i14|Add2~4_combout\) # (!\i14|func_op[4]~82_combout\)))) # (!\i14|func_op[4]~19_combout\ & (\i14|Add3~4_combout\ & ((\i14|func_op[4]~82_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~4_combout\,
	datab => \i14|func_op[4]~19_combout\,
	datac => \i14|Add2~4_combout\,
	datad => \i14|func_op[4]~82_combout\,
	combout => \i14|func_op[4]~20_combout\);

-- Location: LCCOMB_X45_Y18_N30
\i14|func_op[4]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(4) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[4]~20_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~20_combout\,
	datac => \i14|func_op\(4),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(4));

-- Location: FF_X41_Y17_N21
\i15|ALU_output_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i14|func_op\(4),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(2));

-- Location: LCCOMB_X41_Y17_N10
\i16|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux6~0_combout\ = (\i15|ALU_output_s\(3)) # ((\i15|ALU_output_s\(1) & (\i15|ALU_output_s\(2) & \i15|ALU_output_s\(0))) # (!\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(2)) # (\i15|ALU_output_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|ALU_output_s\(2),
	datac => \i15|ALU_output_s\(0),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux6~0_combout\);

-- Location: LCCOMB_X40_Y18_N0
\i16|mem_out[6]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[6]~25_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((!\i16|Mux6~0_combout\))) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|mem_out[6]~25_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|mem_out[6]~25_combout\,
	datac => \i16|Mux6~0_combout\,
	datad => \i16|LessThan0~3clkctrl_outclk\,
	combout => \i16|mem_out[6]~25_combout\);

-- Location: LCCOMB_X40_Y18_N20
\i16|mem_out[6]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[6]~26_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux6~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[6]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux6~0_combout\,
	datac => \i16|LessThan0~3_combout\,
	datad => \i16|mem_out[6]~25_combout\,
	combout => \i16|mem_out[6]~26_combout\);

-- Location: LCCOMB_X40_Y18_N24
\i15|ALU_output_s[6]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|ALU_output_s[6]~feeder_combout\ = \i14|func_op\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(8),
	combout => \i15|ALU_output_s[6]~feeder_combout\);

-- Location: FF_X40_Y18_N25
\i15|ALU_output_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i15|ALU_output_s[6]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(6));

-- Location: LCCOMB_X40_Y18_N30
\i17|Y[6]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[6]~6_combout\ = (\i15|sel_lines_s\(11) & ((\i15|ALU_output_s\(6)))) # (!\i15|sel_lines_s\(11) & (\i16|mem_out[6]~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|mem_out[6]~26_combout\,
	datac => \i15|sel_lines_s\(11),
	datad => \i15|ALU_output_s\(6),
	combout => \i17|Y[6]~6_combout\);

-- Location: FF_X40_Y18_N27
\i18|mux_output_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[6]~6_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(6));

-- Location: LCCOMB_X45_Y18_N20
\i6|R8|F7|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F7|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Reset~input_o\,
	datad => \i18|mux_output_s\(6),
	combout => \i6|R8|F7|F1|B~0_combout\);

-- Location: FF_X46_Y20_N21
\i6|R8|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F7|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F7|F1|B~q\);

-- Location: LCCOMB_X45_Y16_N4
\i6|mux1|Y[6]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[6]~29_combout\ = (\i6|mux1|Y[10]~2_combout\ & (\i6|mux1|Y[10]~3_combout\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\ & ((\i6|R5|F7|F1|B~q\))) # (!\i6|mux1|Y[10]~3_combout\ & (\i6|R2|F7|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F7|F1|B~q\,
	datad => \i6|R5|F7|F1|B~q\,
	combout => \i6|mux1|Y[6]~29_combout\);

-- Location: LCCOMB_X45_Y16_N10
\i6|mux1|Y[6]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[6]~30_combout\ = (\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[6]~29_combout\ & (\i6|R4|F7|F1|B~q\)) # (!\i6|mux1|Y[6]~29_combout\ & ((\i6|R6|F7|F1|B~q\))))) # (!\i6|mux1|Y[10]~2_combout\ & (\i6|mux1|Y[6]~29_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|mux1|Y[6]~29_combout\,
	datac => \i6|R4|F7|F1|B~q\,
	datad => \i6|R6|F7|F1|B~q\,
	combout => \i6|mux1|Y[6]~30_combout\);

-- Location: LCCOMB_X45_Y20_N16
\i6|mux1|Y[6]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[6]~31_combout\ = (\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[10]~0_combout\) # ((\i6|R3|F7|F1|B~q\)))) # (!\i6|mux1|Y[10]~1_combout\ & (!\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[6]~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|mux1|Y[10]~0_combout\,
	datac => \i6|R3|F7|F1|B~q\,
	datad => \i6|mux1|Y[6]~30_combout\,
	combout => \i6|mux1|Y[6]~31_combout\);

-- Location: LCCOMB_X45_Y20_N18
\i6|mux1|Y[6]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[6]~32_combout\ = (\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[6]~31_combout\ & ((\i6|R7|F7|F1|B~q\))) # (!\i6|mux1|Y[6]~31_combout\ & (\i6|R8|F7|F1|B~q\)))) # (!\i6|mux1|Y[10]~0_combout\ & (((\i6|mux1|Y[6]~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R8|F7|F1|B~q\,
	datab => \i6|R7|F7|F1|B~q\,
	datac => \i6|mux1|Y[10]~0_combout\,
	datad => \i6|mux1|Y[6]~31_combout\,
	combout => \i6|mux1|Y[6]~32_combout\);

-- Location: LCCOMB_X45_Y20_N30
\i6|mux1|Y[6]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(6) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[6]~32_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y\(6),
	datac => \i6|mux1|Y[6]~32_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(6));

-- Location: FF_X45_Y20_N21
\i7|D1_output_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(6),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(6));

-- Location: LCCOMB_X49_Y18_N2
\i32|Add0~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~17_combout\ = ((\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(6)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a5\))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a5\,
	datab => \i23|Mux0~0_combout\,
	datac => \i33|Y[15]~0_combout\,
	datad => \i7|D1_output_s\(6),
	combout => \i32|Add0~17_combout\);

-- Location: LCCOMB_X49_Y18_N8
\i32|Add0~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~16_combout\ = (\i33|Y[15]~0_combout\ & (((\i23|Mux2~1_combout\) # (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\)))) # (!\i33|Y[15]~0_combout\ & (\i6|R1|F6|F1|B~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i33|Y[15]~0_combout\,
	datab => \i6|R1|F6|F1|B~q\,
	datac => \i23|Mux2~1_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a14\,
	combout => \i32|Add0~16_combout\);

-- Location: LCCOMB_X49_Y18_N22
\i32|Add0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~5_combout\ = (\i33|Y[15]~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\) # ((\i23|Mux2~1_combout\)))) # (!\i33|Y[15]~0_combout\ & (((\i6|R1|F5|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i33|Y[15]~0_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a13\,
	datac => \i23|Mux2~1_combout\,
	datad => \i6|R1|F5|F1|B~q\,
	combout => \i32|Add0~5_combout\);

-- Location: LCCOMB_X49_Y18_N6
\i32|Add0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~7_combout\ = (\i33|Y[15]~0_combout\ & ((\i23|Mux2~1_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\)))) # (!\i33|Y[15]~0_combout\ & (((\i6|R1|F4|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux2~1_combout\,
	datab => \i6|R1|F4|F1|B~q\,
	datac => \i33|Y[15]~0_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a12\,
	combout => \i32|Add0~7_combout\);

-- Location: LCCOMB_X49_Y18_N20
\i32|Add0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~9_combout\ = (\i33|Y[15]~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\) # ((\i23|Mux2~1_combout\)))) # (!\i33|Y[15]~0_combout\ & (((\i6|R1|F3|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i33|Y[15]~0_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\,
	datac => \i23|Mux2~1_combout\,
	datad => \i6|R1|F3|F1|B~q\,
	combout => \i32|Add0~9_combout\);

-- Location: LCCOMB_X49_Y18_N10
\i32|Add0~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~11_combout\ = (\i33|Y[15]~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\) # ((\i23|Mux2~1_combout\)))) # (!\i33|Y[15]~0_combout\ & (((\i6|R1|F2|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\,
	datab => \i6|R1|F2|F1|B~q\,
	datac => \i33|Y[15]~0_combout\,
	datad => \i23|Mux2~1_combout\,
	combout => \i32|Add0~11_combout\);

-- Location: LCCOMB_X48_Y20_N0
\i32|Add0~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~13_combout\ = (\i23|Mux0~0_combout\ & (\i7|D1_output_s\(0))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i23|Mux0~0_combout\,
	datac => \i7|D1_output_s\(0),
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a9\,
	combout => \i32|Add0~13_combout\);

-- Location: LCCOMB_X48_Y20_N22
\i32|Add0~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~14_combout\ = (\i2|sel\(10) & (((\i32|Add0~13_combout\)))) # (!\i2|sel\(10) & ((\i30|output~1_combout\ & ((\i32|Add0~13_combout\))) # (!\i30|output~1_combout\ & (\i6|R1|F1|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F1|F1|B~q\,
	datab => \i32|Add0~13_combout\,
	datac => \i2|sel\(10),
	datad => \i30|output~1_combout\,
	combout => \i32|Add0~14_combout\);

-- Location: LCCOMB_X48_Y19_N0
\i6|R1|F1|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F1|F1|B~1_combout\ = (\i32|Add0~12_combout\ & (\i32|Add0~14_combout\ $ (VCC))) # (!\i32|Add0~12_combout\ & (\i32|Add0~14_combout\ & VCC))
-- \i6|R1|F1|F1|B~2\ = CARRY((\i32|Add0~12_combout\ & \i32|Add0~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~12_combout\,
	datab => \i32|Add0~14_combout\,
	datad => VCC,
	combout => \i6|R1|F1|F1|B~1_combout\,
	cout => \i6|R1|F1|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N2
\i6|R1|F2|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F2|F1|B~1_combout\ = (\i32|Add0~10_combout\ & ((\i32|Add0~11_combout\ & (\i6|R1|F1|F1|B~2\ & VCC)) # (!\i32|Add0~11_combout\ & (!\i6|R1|F1|F1|B~2\)))) # (!\i32|Add0~10_combout\ & ((\i32|Add0~11_combout\ & (!\i6|R1|F1|F1|B~2\)) # 
-- (!\i32|Add0~11_combout\ & ((\i6|R1|F1|F1|B~2\) # (GND)))))
-- \i6|R1|F2|F1|B~2\ = CARRY((\i32|Add0~10_combout\ & (!\i32|Add0~11_combout\ & !\i6|R1|F1|F1|B~2\)) # (!\i32|Add0~10_combout\ & ((!\i6|R1|F1|F1|B~2\) # (!\i32|Add0~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~10_combout\,
	datab => \i32|Add0~11_combout\,
	datad => VCC,
	cin => \i6|R1|F1|F1|B~2\,
	combout => \i6|R1|F2|F1|B~1_combout\,
	cout => \i6|R1|F2|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N4
\i6|R1|F3|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F3|F1|B~1_combout\ = ((\i32|Add0~8_combout\ $ (\i32|Add0~9_combout\ $ (!\i6|R1|F2|F1|B~2\)))) # (GND)
-- \i6|R1|F3|F1|B~2\ = CARRY((\i32|Add0~8_combout\ & ((\i32|Add0~9_combout\) # (!\i6|R1|F2|F1|B~2\))) # (!\i32|Add0~8_combout\ & (\i32|Add0~9_combout\ & !\i6|R1|F2|F1|B~2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~8_combout\,
	datab => \i32|Add0~9_combout\,
	datad => VCC,
	cin => \i6|R1|F2|F1|B~2\,
	combout => \i6|R1|F3|F1|B~1_combout\,
	cout => \i6|R1|F3|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N6
\i6|R1|F4|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F4|F1|B~1_combout\ = (\i32|Add0~6_combout\ & ((\i32|Add0~7_combout\ & (\i6|R1|F3|F1|B~2\ & VCC)) # (!\i32|Add0~7_combout\ & (!\i6|R1|F3|F1|B~2\)))) # (!\i32|Add0~6_combout\ & ((\i32|Add0~7_combout\ & (!\i6|R1|F3|F1|B~2\)) # (!\i32|Add0~7_combout\ & 
-- ((\i6|R1|F3|F1|B~2\) # (GND)))))
-- \i6|R1|F4|F1|B~2\ = CARRY((\i32|Add0~6_combout\ & (!\i32|Add0~7_combout\ & !\i6|R1|F3|F1|B~2\)) # (!\i32|Add0~6_combout\ & ((!\i6|R1|F3|F1|B~2\) # (!\i32|Add0~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~6_combout\,
	datab => \i32|Add0~7_combout\,
	datad => VCC,
	cin => \i6|R1|F3|F1|B~2\,
	combout => \i6|R1|F4|F1|B~1_combout\,
	cout => \i6|R1|F4|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N8
\i6|R1|F5|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F5|F1|B~1_combout\ = ((\i32|Add0~4_combout\ $ (\i32|Add0~5_combout\ $ (!\i6|R1|F4|F1|B~2\)))) # (GND)
-- \i6|R1|F5|F1|B~2\ = CARRY((\i32|Add0~4_combout\ & ((\i32|Add0~5_combout\) # (!\i6|R1|F4|F1|B~2\))) # (!\i32|Add0~4_combout\ & (\i32|Add0~5_combout\ & !\i6|R1|F4|F1|B~2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~4_combout\,
	datab => \i32|Add0~5_combout\,
	datad => VCC,
	cin => \i6|R1|F4|F1|B~2\,
	combout => \i6|R1|F5|F1|B~1_combout\,
	cout => \i6|R1|F5|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N10
\i6|R1|F6|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F6|F1|B~1_combout\ = (\i32|Add0~15_combout\ & ((\i32|Add0~16_combout\ & (\i6|R1|F5|F1|B~2\ & VCC)) # (!\i32|Add0~16_combout\ & (!\i6|R1|F5|F1|B~2\)))) # (!\i32|Add0~15_combout\ & ((\i32|Add0~16_combout\ & (!\i6|R1|F5|F1|B~2\)) # 
-- (!\i32|Add0~16_combout\ & ((\i6|R1|F5|F1|B~2\) # (GND)))))
-- \i6|R1|F6|F1|B~2\ = CARRY((\i32|Add0~15_combout\ & (!\i32|Add0~16_combout\ & !\i6|R1|F5|F1|B~2\)) # (!\i32|Add0~15_combout\ & ((!\i6|R1|F5|F1|B~2\) # (!\i32|Add0~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~15_combout\,
	datab => \i32|Add0~16_combout\,
	datad => VCC,
	cin => \i6|R1|F5|F1|B~2\,
	combout => \i6|R1|F6|F1|B~1_combout\,
	cout => \i6|R1|F6|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N12
\i6|R1|F7|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F7|F1|B~1_combout\ = ((\i32|Add0~18_combout\ $ (\i32|Add0~17_combout\ $ (!\i6|R1|F6|F1|B~2\)))) # (GND)
-- \i6|R1|F7|F1|B~2\ = CARRY((\i32|Add0~18_combout\ & ((\i32|Add0~17_combout\) # (!\i6|R1|F6|F1|B~2\))) # (!\i32|Add0~18_combout\ & (\i32|Add0~17_combout\ & !\i6|R1|F6|F1|B~2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~18_combout\,
	datab => \i32|Add0~17_combout\,
	datad => VCC,
	cin => \i6|R1|F6|F1|B~2\,
	combout => \i6|R1|F7|F1|B~1_combout\,
	cout => \i6|R1|F7|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N14
\i6|R1|F8|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F8|F1|B~1_combout\ = (\i32|Add0~38_combout\ & ((\i32|Add0~19_combout\ & (\i6|R1|F7|F1|B~2\ & VCC)) # (!\i32|Add0~19_combout\ & (!\i6|R1|F7|F1|B~2\)))) # (!\i32|Add0~38_combout\ & ((\i32|Add0~19_combout\ & (!\i6|R1|F7|F1|B~2\)) # 
-- (!\i32|Add0~19_combout\ & ((\i6|R1|F7|F1|B~2\) # (GND)))))
-- \i6|R1|F8|F1|B~2\ = CARRY((\i32|Add0~38_combout\ & (!\i32|Add0~19_combout\ & !\i6|R1|F7|F1|B~2\)) # (!\i32|Add0~38_combout\ & ((!\i6|R1|F7|F1|B~2\) # (!\i32|Add0~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~38_combout\,
	datab => \i32|Add0~19_combout\,
	datad => VCC,
	cin => \i6|R1|F7|F1|B~2\,
	combout => \i6|R1|F8|F1|B~1_combout\,
	cout => \i6|R1|F8|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N16
\i6|R1|F9|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F9|F1|B~1_combout\ = ((\i32|Add0~23_combout\ $ (\i32|Add0~21_combout\ $ (!\i6|R1|F8|F1|B~2\)))) # (GND)
-- \i6|R1|F9|F1|B~2\ = CARRY((\i32|Add0~23_combout\ & ((\i32|Add0~21_combout\) # (!\i6|R1|F8|F1|B~2\))) # (!\i32|Add0~23_combout\ & (\i32|Add0~21_combout\ & !\i6|R1|F8|F1|B~2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~23_combout\,
	datab => \i32|Add0~21_combout\,
	datad => VCC,
	cin => \i6|R1|F8|F1|B~2\,
	combout => \i6|R1|F9|F1|B~1_combout\,
	cout => \i6|R1|F9|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N18
\i6|R1|F10|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F10|F1|B~1_combout\ = (\i32|Add0~24_combout\ & ((\i32|Add0~39_combout\ & (\i6|R1|F9|F1|B~2\ & VCC)) # (!\i32|Add0~39_combout\ & (!\i6|R1|F9|F1|B~2\)))) # (!\i32|Add0~24_combout\ & ((\i32|Add0~39_combout\ & (!\i6|R1|F9|F1|B~2\)) # 
-- (!\i32|Add0~39_combout\ & ((\i6|R1|F9|F1|B~2\) # (GND)))))
-- \i6|R1|F10|F1|B~2\ = CARRY((\i32|Add0~24_combout\ & (!\i32|Add0~39_combout\ & !\i6|R1|F9|F1|B~2\)) # (!\i32|Add0~24_combout\ & ((!\i6|R1|F9|F1|B~2\) # (!\i32|Add0~39_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~24_combout\,
	datab => \i32|Add0~39_combout\,
	datad => VCC,
	cin => \i6|R1|F9|F1|B~2\,
	combout => \i6|R1|F10|F1|B~1_combout\,
	cout => \i6|R1|F10|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N20
\i6|R1|F11|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F11|F1|B~1_combout\ = ((\i32|Add0~27_combout\ $ (\i32|Add0~12_combout\ $ (!\i6|R1|F10|F1|B~2\)))) # (GND)
-- \i6|R1|F11|F1|B~2\ = CARRY((\i32|Add0~27_combout\ & ((\i32|Add0~12_combout\) # (!\i6|R1|F10|F1|B~2\))) # (!\i32|Add0~27_combout\ & (\i32|Add0~12_combout\ & !\i6|R1|F10|F1|B~2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~27_combout\,
	datab => \i32|Add0~12_combout\,
	datad => VCC,
	cin => \i6|R1|F10|F1|B~2\,
	combout => \i6|R1|F11|F1|B~1_combout\,
	cout => \i6|R1|F11|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N22
\i6|R1|F12|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F12|F1|B~1_combout\ = (\i32|Add0~12_combout\ & ((\i32|Add0~29_combout\ & (\i6|R1|F11|F1|B~2\ & VCC)) # (!\i32|Add0~29_combout\ & (!\i6|R1|F11|F1|B~2\)))) # (!\i32|Add0~12_combout\ & ((\i32|Add0~29_combout\ & (!\i6|R1|F11|F1|B~2\)) # 
-- (!\i32|Add0~29_combout\ & ((\i6|R1|F11|F1|B~2\) # (GND)))))
-- \i6|R1|F12|F1|B~2\ = CARRY((\i32|Add0~12_combout\ & (!\i32|Add0~29_combout\ & !\i6|R1|F11|F1|B~2\)) # (!\i32|Add0~12_combout\ & ((!\i6|R1|F11|F1|B~2\) # (!\i32|Add0~29_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~12_combout\,
	datab => \i32|Add0~29_combout\,
	datad => VCC,
	cin => \i6|R1|F11|F1|B~2\,
	combout => \i6|R1|F12|F1|B~1_combout\,
	cout => \i6|R1|F12|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N24
\i6|R1|F13|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F13|F1|B~1_combout\ = ((\i32|Add0~31_combout\ $ (\i32|Add0~12_combout\ $ (!\i6|R1|F12|F1|B~2\)))) # (GND)
-- \i6|R1|F13|F1|B~2\ = CARRY((\i32|Add0~31_combout\ & ((\i32|Add0~12_combout\) # (!\i6|R1|F12|F1|B~2\))) # (!\i32|Add0~31_combout\ & (\i32|Add0~12_combout\ & !\i6|R1|F12|F1|B~2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~31_combout\,
	datab => \i32|Add0~12_combout\,
	datad => VCC,
	cin => \i6|R1|F12|F1|B~2\,
	combout => \i6|R1|F13|F1|B~1_combout\,
	cout => \i6|R1|F13|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N26
\i6|R1|F14|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F14|F1|B~1_combout\ = (\i32|Add0~33_combout\ & ((\i32|Add0~12_combout\ & (\i6|R1|F13|F1|B~2\ & VCC)) # (!\i32|Add0~12_combout\ & (!\i6|R1|F13|F1|B~2\)))) # (!\i32|Add0~33_combout\ & ((\i32|Add0~12_combout\ & (!\i6|R1|F13|F1|B~2\)) # 
-- (!\i32|Add0~12_combout\ & ((\i6|R1|F13|F1|B~2\) # (GND)))))
-- \i6|R1|F14|F1|B~2\ = CARRY((\i32|Add0~33_combout\ & (!\i32|Add0~12_combout\ & !\i6|R1|F13|F1|B~2\)) # (!\i32|Add0~33_combout\ & ((!\i6|R1|F13|F1|B~2\) # (!\i32|Add0~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~33_combout\,
	datab => \i32|Add0~12_combout\,
	datad => VCC,
	cin => \i6|R1|F13|F1|B~2\,
	combout => \i6|R1|F14|F1|B~1_combout\,
	cout => \i6|R1|F14|F1|B~2\);

-- Location: LCCOMB_X48_Y19_N28
\i6|R1|F15|F1|B~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F15|F1|B~2_combout\ = ((\i32|Add0~12_combout\ $ (\i32|Add0~35_combout\ $ (!\i6|R1|F14|F1|B~2\)))) # (GND)
-- \i6|R1|F15|F1|B~3\ = CARRY((\i32|Add0~12_combout\ & ((\i32|Add0~35_combout\) # (!\i6|R1|F14|F1|B~2\))) # (!\i32|Add0~12_combout\ & (\i32|Add0~35_combout\ & !\i6|R1|F14|F1|B~2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~12_combout\,
	datab => \i32|Add0~35_combout\,
	datad => VCC,
	cin => \i6|R1|F14|F1|B~2\,
	combout => \i6|R1|F15|F1|B~2_combout\,
	cout => \i6|R1|F15|F1|B~3\);

-- Location: LCCOMB_X48_Y19_N30
\i6|R1|F16|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F16|F1|B~1_combout\ = \i32|Add0~12_combout\ $ (\i6|R1|F15|F1|B~3\ $ (\i32|Add0~37_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~12_combout\,
	datad => \i32|Add0~37_combout\,
	cin => \i6|R1|F15|F1|B~3\,
	combout => \i6|R1|F16|F1|B~1_combout\);

-- Location: LCCOMB_X47_Y19_N18
\i6|R1|F16|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F16|F1|B~feeder_combout\ = \i6|R1|F16|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F16|F1|B~1_combout\,
	combout => \i6|R1|F16|F1|B~feeder_combout\);

-- Location: LCCOMB_X49_Y19_N30
\i6|R1|F15|F1|B~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F15|F1|B~1_combout\ = (\i30|output~1_combout\ & (\i15|opcode_s\(0) $ (((\i15|opcode_s\(1)))))) # (!\i30|output~1_combout\ & (((\i2|sel\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|opcode_s\(0),
	datab => \i2|sel\(10),
	datac => \i15|opcode_s\(1),
	datad => \i30|output~1_combout\,
	combout => \i6|R1|F15|F1|B~1_combout\);

-- Location: FF_X47_Y19_N19
\i6|R1|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F16|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(15),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F16|F1|B~q\);

-- Location: LCCOMB_X44_Y19_N6
\i32|Add0~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~34_combout\ = (\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(14)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a20\,
	datab => \i7|D1_output_s\(14),
	datad => \i23|Mux0~0_combout\,
	combout => \i32|Add0~34_combout\);

-- Location: LCCOMB_X47_Y19_N12
\i32|Add0~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~35_combout\ = (\i2|sel\(10) & (\i32|Add0~34_combout\)) # (!\i2|sel\(10) & ((\i30|output~1_combout\ & (\i32|Add0~34_combout\)) # (!\i30|output~1_combout\ & ((\i6|R1|F15|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~34_combout\,
	datab => \i2|sel\(10),
	datac => \i6|R1|F15|F1|B~q\,
	datad => \i30|output~1_combout\,
	combout => \i32|Add0~35_combout\);

-- Location: LCCOMB_X47_Y19_N4
\i6|R1|F15|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F15|F1|B~feeder_combout\ = \i6|R1|F15|F1|B~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|R1|F15|F1|B~2_combout\,
	combout => \i6|R1|F15|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N5
\i6|R1|F15|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F15|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(14),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F15|F1|B~q\);

-- Location: LCCOMB_X51_Y18_N16
\i12|Y[1]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[1]~23_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & (((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\)))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & 
-- (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0~portbdataout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a11\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0~portbdataout\,
	combout => \i12|Y[1]~23_combout\);

-- Location: LCCOMB_X46_Y16_N16
\i6|mux1|Y[1]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[1]~17_combout\ = (\i6|mux1|Y[10]~3_combout\ & (((\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[10]~2_combout\ & (\i6|R6|F2|F1|B~q\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|R2|F2|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F2|F1|B~q\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F2|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[1]~17_combout\);

-- Location: LCCOMB_X46_Y16_N14
\i6|mux1|Y[1]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[1]~18_combout\ = (\i6|mux1|Y[1]~17_combout\ & (((\i6|R4|F2|F1|B~q\)) # (!\i6|mux1|Y[10]~3_combout\))) # (!\i6|mux1|Y[1]~17_combout\ & (\i6|mux1|Y[10]~3_combout\ & ((\i6|R5|F2|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[1]~17_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R4|F2|F1|B~q\,
	datad => \i6|R5|F2|F1|B~q\,
	combout => \i6|mux1|Y[1]~18_combout\);

-- Location: LCCOMB_X44_Y16_N6
\i6|mux1|Y[1]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[1]~19_combout\ = (\i6|mux1|Y[10]~1_combout\ & (\i6|mux1|Y[10]~0_combout\)) # (!\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[10]~0_combout\ & (\i6|R8|F2|F1|B~q\)) # (!\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[1]~18_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|mux1|Y[10]~0_combout\,
	datac => \i6|R8|F2|F1|B~q\,
	datad => \i6|mux1|Y[1]~18_combout\,
	combout => \i6|mux1|Y[1]~19_combout\);

-- Location: LCCOMB_X44_Y16_N0
\i6|mux1|Y[1]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[1]~20_combout\ = (\i6|mux1|Y[1]~19_combout\ & (((\i6|R7|F2|F1|B~q\) # (!\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[1]~19_combout\ & (\i6|R3|F2|F1|B~q\ & (\i6|mux1|Y[10]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[1]~19_combout\,
	datab => \i6|R3|F2|F1|B~q\,
	datac => \i6|mux1|Y[10]~1_combout\,
	datad => \i6|R7|F2|F1|B~q\,
	combout => \i6|mux1|Y[1]~20_combout\);

-- Location: LCCOMB_X44_Y16_N8
\i6|mux1|Y[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(1) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[1]~20_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y\(1),
	datac => \i6|mux1|Y[1]~20_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(1));

-- Location: FF_X44_Y18_N21
\i7|D1_output_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(1),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(1));

-- Location: LCCOMB_X44_Y18_N20
\i12|Y[1]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[1]~24_combout\ = (\i12|Y[12]~10_combout\ & (\i12|Y[12]~5_combout\)) # (!\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\ & (\i7|D1_output_s\(1))) # (!\i12|Y[12]~5_combout\ & ((\i17|Y[1]~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~10_combout\,
	datab => \i12|Y[12]~5_combout\,
	datac => \i7|D1_output_s\(1),
	datad => \i17|Y[1]~3_combout\,
	combout => \i12|Y[1]~24_combout\);

-- Location: LCCOMB_X44_Y18_N28
\i12|Y[1]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[1]~25_combout\ = (\i12|Y[12]~10_combout\ & ((\i12|Y[1]~24_combout\ & ((\i18|mux_output_s\(1)))) # (!\i12|Y[1]~24_combout\ & (\i14|func_op\(3))))) # (!\i12|Y[12]~10_combout\ & (((\i12|Y[1]~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(3),
	datab => \i18|mux_output_s\(1),
	datac => \i12|Y[12]~10_combout\,
	datad => \i12|Y[1]~24_combout\,
	combout => \i12|Y[1]~25_combout\);

-- Location: LCCOMB_X44_Y18_N30
\i12|Y[1]~67\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[1]~67_combout\ = (\i12|Y[1]~23_combout\) # ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & \i12|Y[1]~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[1]~23_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datad => \i12|Y[1]~25_combout\,
	combout => \i12|Y[1]~67_combout\);

-- Location: LCCOMB_X39_Y18_N14
\i14|func_op[3]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[3]~21_combout\ = (\i14|func_op[17]~7_combout\ & (!\i14|NotAnd_A_B~18_combout\ & ((!\i14|func_op[4]~6_combout\)))) # (!\i14|func_op[17]~7_combout\ & (((\i14|Add0~2_combout\) # (\i14|func_op[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~18_combout\,
	datab => \i14|Add0~2_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|func_op[4]~6_combout\,
	combout => \i14|func_op[3]~21_combout\);

-- Location: LCCOMB_X39_Y18_N8
\i14|func_op[3]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[3]~22_combout\ = (\i14|func_op[3]~21_combout\ & (((\i12|Y[1]~67_combout\) # (!\i14|func_op[4]~6_combout\)))) # (!\i14|func_op[3]~21_combout\ & (\i14|func_op[4]~6_combout\ & ((\i13|Y[1]~18_combout\) # (!\i12|Y[1]~67_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[3]~21_combout\,
	datab => \i13|Y[1]~18_combout\,
	datac => \i14|func_op[4]~6_combout\,
	datad => \i12|Y[1]~67_combout\,
	combout => \i14|func_op[3]~22_combout\);

-- Location: LCCOMB_X39_Y18_N10
\i14|func_op[3]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[3]~23_combout\ = (\i14|func_op[4]~5_combout\ & ((\i14|func_op[4]~82_combout\) # ((\i14|Add1~2_combout\)))) # (!\i14|func_op[4]~5_combout\ & (!\i14|func_op[4]~82_combout\ & (\i14|func_op[3]~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~5_combout\,
	datab => \i14|func_op[4]~82_combout\,
	datac => \i14|func_op[3]~22_combout\,
	datad => \i14|Add1~2_combout\,
	combout => \i14|func_op[3]~23_combout\);

-- Location: LCCOMB_X39_Y18_N24
\i14|func_op[3]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[3]~24_combout\ = (\i14|func_op[4]~82_combout\ & ((\i14|func_op[3]~23_combout\ & ((\i14|Add2~2_combout\))) # (!\i14|func_op[3]~23_combout\ & (\i14|Add3~2_combout\)))) # (!\i14|func_op[4]~82_combout\ & (((\i14|func_op[3]~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~2_combout\,
	datab => \i14|func_op[4]~82_combout\,
	datac => \i14|func_op[3]~23_combout\,
	datad => \i14|Add2~2_combout\,
	combout => \i14|func_op[3]~24_combout\);

-- Location: LCCOMB_X39_Y18_N30
\i14|func_op[3]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(3) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[3]~24_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(3),
	datac => \i14|func_op[3]~24_combout\,
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(3));

-- Location: FF_X41_Y17_N31
\i15|ALU_output_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i14|func_op\(3),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(1));

-- Location: LCCOMB_X41_Y17_N18
\i16|Mux12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux12~0_combout\ = (\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(0)) # ((\i15|ALU_output_s\(3))))) # (!\i15|ALU_output_s\(1) & (\i15|ALU_output_s\(0) & ((\i15|ALU_output_s\(3)) # (\i15|ALU_output_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|ALU_output_s\(0),
	datac => \i15|ALU_output_s\(3),
	datad => \i15|ALU_output_s\(2),
	combout => \i16|Mux12~0_combout\);

-- Location: LCCOMB_X41_Y17_N28
\i16|mem_out[12]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[12]~49_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((!\i16|Mux12~0_combout\))) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|mem_out[12]~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|mem_out[12]~49_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|Mux12~0_combout\,
	combout => \i16|mem_out[12]~49_combout\);

-- Location: LCCOMB_X40_Y19_N4
\i16|mem_out[12]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[12]~50_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux12~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[12]~49_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|LessThan0~3_combout\,
	datab => \i16|Mux12~0_combout\,
	datad => \i16|mem_out[12]~49_combout\,
	combout => \i16|mem_out[12]~50_combout\);

-- Location: FF_X40_Y19_N17
\i15|ALU_output_s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i14|func_op\(14),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(12));

-- Location: LCCOMB_X40_Y19_N10
\i17|Y[12]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[12]~12_combout\ = (\i15|sel_lines_s\(11) & ((\i15|ALU_output_s\(12)))) # (!\i15|sel_lines_s\(11) & (\i16|mem_out[12]~50_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|mem_out[12]~50_combout\,
	datab => \i15|ALU_output_s\(12),
	datad => \i15|sel_lines_s\(11),
	combout => \i17|Y[12]~12_combout\);

-- Location: FF_X40_Y19_N1
\i18|mux_output_s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[12]~12_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(12));

-- Location: LCCOMB_X44_Y17_N10
\i6|R8|F13|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F13|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Reset~input_o\,
	datad => \i18|mux_output_s\(12),
	combout => \i6|R8|F13|F1|B~0_combout\);

-- Location: FF_X47_Y20_N15
\i6|R7|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F13|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F13|F1|B~q\);

-- Location: LCCOMB_X46_Y16_N12
\i6|mux1|Y[12]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[12]~53_combout\ = (\i6|mux1|Y[10]~3_combout\ & (((\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[10]~2_combout\ & (\i6|R6|F13|F1|B~q\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|R2|F13|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F13|F1|B~q\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F13|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[12]~53_combout\);

-- Location: LCCOMB_X46_Y16_N6
\i6|mux1|Y[12]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[12]~54_combout\ = (\i6|mux1|Y[12]~53_combout\ & (((\i6|R4|F13|F1|B~q\)) # (!\i6|mux1|Y[10]~3_combout\))) # (!\i6|mux1|Y[12]~53_combout\ & (\i6|mux1|Y[10]~3_combout\ & ((\i6|R5|F13|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[12]~53_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R4|F13|F1|B~q\,
	datad => \i6|R5|F13|F1|B~q\,
	combout => \i6|mux1|Y[12]~54_combout\);

-- Location: LCCOMB_X47_Y20_N24
\i6|mux1|Y[12]~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[12]~55_combout\ = (\i6|mux1|Y[10]~0_combout\ & (((\i6|R8|F13|F1|B~q\) # (\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[10]~0_combout\ & (\i6|mux1|Y[12]~54_combout\ & ((!\i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[12]~54_combout\,
	datab => \i6|mux1|Y[10]~0_combout\,
	datac => \i6|R8|F13|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[12]~55_combout\);

-- Location: LCCOMB_X48_Y20_N6
\i6|mux1|Y[12]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[12]~56_combout\ = (\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[12]~55_combout\ & (\i6|R7|F13|F1|B~q\)) # (!\i6|mux1|Y[12]~55_combout\ & ((\i6|R3|F13|F1|B~q\))))) # (!\i6|mux1|Y[10]~1_combout\ & (((\i6|mux1|Y[12]~55_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|R7|F13|F1|B~q\,
	datac => \i6|R3|F13|F1|B~q\,
	datad => \i6|mux1|Y[12]~55_combout\,
	combout => \i6|mux1|Y[12]~56_combout\);

-- Location: LCCOMB_X48_Y20_N10
\i6|mux1|Y[12]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(12) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[12]~56_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y\(12),
	datac => \i6|mux1|Y[12]~56_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(12));

-- Location: LCCOMB_X48_Y20_N30
\i7|D1_output_s[12]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D1_output_s[12]~feeder_combout\ = \i6|mux1|Y\(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|mux1|Y\(12),
	combout => \i7|D1_output_s[12]~feeder_combout\);

-- Location: FF_X48_Y20_N31
\i7|D1_output_s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D1_output_s[12]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(12));

-- Location: LCCOMB_X48_Y20_N24
\i32|Add0~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~30_combout\ = (\i23|Mux0~0_combout\ & (\i7|D1_output_s\(12))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a18\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i23|Mux0~0_combout\,
	datac => \i7|D1_output_s\(12),
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a18\,
	combout => \i32|Add0~30_combout\);

-- Location: LCCOMB_X48_Y20_N2
\i32|Add0~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~31_combout\ = (\i2|sel\(10) & (((\i32|Add0~30_combout\)))) # (!\i2|sel\(10) & ((\i30|output~1_combout\ & ((\i32|Add0~30_combout\))) # (!\i30|output~1_combout\ & (\i6|R1|F13|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel\(10),
	datab => \i6|R1|F13|F1|B~q\,
	datac => \i32|Add0~30_combout\,
	datad => \i30|output~1_combout\,
	combout => \i32|Add0~31_combout\);

-- Location: LCCOMB_X47_Y19_N24
\i6|R1|F13|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F13|F1|B~feeder_combout\ = \i6|R1|F13|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|R1|F13|F1|B~1_combout\,
	combout => \i6|R1|F13|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N25
\i6|R1|F13|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F13|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(12),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F13|F1|B~q\);

-- Location: LCCOMB_X43_Y19_N16
\i32|Add0~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~28_combout\ = (\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(11)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a17\,
	datac => \i7|D1_output_s\(11),
	datad => \i23|Mux0~0_combout\,
	combout => \i32|Add0~28_combout\);

-- Location: LCCOMB_X44_Y19_N22
\i32|Add0~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~29_combout\ = (\i30|output~1_combout\ & (((\i32|Add0~28_combout\)))) # (!\i30|output~1_combout\ & ((\i2|sel\(10) & (\i32|Add0~28_combout\)) # (!\i2|sel\(10) & ((\i6|R1|F12|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i30|output~1_combout\,
	datab => \i2|sel\(10),
	datac => \i32|Add0~28_combout\,
	datad => \i6|R1|F12|F1|B~q\,
	combout => \i32|Add0~29_combout\);

-- Location: LCCOMB_X47_Y19_N8
\i6|R1|F12|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F12|F1|B~feeder_combout\ = \i6|R1|F12|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R1|F12|F1|B~1_combout\,
	combout => \i6|R1|F12|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N9
\i6|R1|F12|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F12|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(11),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F12|F1|B~q\);

-- Location: LCCOMB_X45_Y17_N2
\i6|mux2|Y[0]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[0]~62_combout\ = (\i6|mux2|Y[2]~3_combout\ & (((\i6|R6|F1|F1|B~q\) # (\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[2]~3_combout\ & (\i6|R2|F1|F1|B~q\ & ((!\i6|mux2|Y[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R2|F1|F1|B~q\,
	datab => \i6|mux2|Y[2]~3_combout\,
	datac => \i6|R6|F1|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[0]~62_combout\);

-- Location: LCCOMB_X45_Y17_N8
\i6|mux2|Y[0]~63\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[0]~63_combout\ = (\i6|mux2|Y[0]~62_combout\ & ((\i6|R4|F1|F1|B~q\) # ((!\i6|mux2|Y[2]~2_combout\)))) # (!\i6|mux2|Y[0]~62_combout\ & (((\i6|R5|F1|F1|B~q\ & \i6|mux2|Y[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R4|F1|F1|B~q\,
	datab => \i6|mux2|Y[0]~62_combout\,
	datac => \i6|R5|F1|F1|B~q\,
	datad => \i6|mux2|Y[2]~2_combout\,
	combout => \i6|mux2|Y[0]~63_combout\);

-- Location: LCCOMB_X44_Y16_N22
\i6|mux2|Y[0]~64\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[0]~64_combout\ = (\i6|mux2|Y[2]~0_combout\ & (\i6|mux2|Y[2]~1_combout\)) # (!\i6|mux2|Y[2]~0_combout\ & ((\i6|mux2|Y[2]~1_combout\ & (\i6|R8|F1|F1|B~q\)) # (!\i6|mux2|Y[2]~1_combout\ & ((\i6|mux2|Y[0]~63_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[2]~0_combout\,
	datab => \i6|mux2|Y[2]~1_combout\,
	datac => \i6|R8|F1|F1|B~q\,
	datad => \i6|mux2|Y[0]~63_combout\,
	combout => \i6|mux2|Y[0]~64_combout\);

-- Location: LCCOMB_X44_Y16_N24
\i6|mux2|Y[0]~65\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y[0]~65_combout\ = (\i6|mux2|Y[0]~64_combout\ & ((\i6|R7|F1|F1|B~q\) # ((!\i6|mux2|Y[2]~0_combout\)))) # (!\i6|mux2|Y[0]~64_combout\ & (((\i6|mux2|Y[2]~0_combout\ & \i6|R3|F1|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y[0]~64_combout\,
	datab => \i6|R7|F1|F1|B~q\,
	datac => \i6|mux2|Y[2]~0_combout\,
	datad => \i6|R3|F1|F1|B~q\,
	combout => \i6|mux2|Y[0]~65_combout\);

-- Location: LCCOMB_X44_Y16_N26
\i6|mux2|Y[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux2|Y\(0) = (GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & ((\i6|mux2|Y[0]~65_combout\))) # (!GLOBAL(\i6|mux2|Y[15]~8clkctrl_outclk\) & (\i6|mux2|Y\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux2|Y\(0),
	datac => \i6|mux2|Y[0]~65_combout\,
	datad => \i6|mux2|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux2|Y\(0));

-- Location: FF_X43_Y18_N7
\i7|D2_output_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux2|Y\(0),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D2_output_s\(0));

-- Location: LCCOMB_X43_Y18_N6
\i13|Y[0]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[0]~19_combout\ = (\i13|Y[9]~6_combout\ & ((\i17|Y[0]~4_combout\) # ((\i13|Y[9]~5_combout\)))) # (!\i13|Y[9]~6_combout\ & (((\i7|D2_output_s\(0) & !\i13|Y[9]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i17|Y[0]~4_combout\,
	datab => \i13|Y[9]~6_combout\,
	datac => \i7|D2_output_s\(0),
	datad => \i13|Y[9]~5_combout\,
	combout => \i13|Y[0]~19_combout\);

-- Location: LCCOMB_X43_Y18_N28
\i13|Y[0]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[0]~20_combout\ = (\i13|Y[9]~5_combout\ & ((\i13|Y[0]~19_combout\ & ((\i14|func_op\(2)))) # (!\i13|Y[0]~19_combout\ & (\i18|mux_output_s\(0))))) # (!\i13|Y[9]~5_combout\ & (((\i13|Y[0]~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|mux_output_s\(0),
	datab => \i14|func_op\(2),
	datac => \i13|Y[9]~5_combout\,
	datad => \i13|Y[0]~19_combout\,
	combout => \i13|Y[0]~20_combout\);

-- Location: LCCOMB_X43_Y18_N14
\i13|Y[0]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[0]~21_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & 
-- ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\)) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i13|Y[0]~20_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a10\,
	datad => \i13|Y[0]~20_combout\,
	combout => \i13|Y[0]~21_combout\);

-- Location: LCCOMB_X45_Y18_N16
\i14|func_op[2]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[2]~25_combout\ = (\i14|func_op[17]~7_combout\ & ((\i13|Y[0]~21_combout\ $ (!\i14|func_op[4]~6_combout\)) # (!\i12|Y[0]~68_combout\))) # (!\i14|func_op[17]~7_combout\ & (((\i14|func_op[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111101110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i13|Y[0]~21_combout\,
	datab => \i12|Y[0]~68_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|func_op[4]~6_combout\,
	combout => \i14|func_op[2]~25_combout\);

-- Location: LCCOMB_X45_Y18_N26
\i14|func_op[2]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[2]~26_combout\ = (\i14|func_op[2]~25_combout\ & ((\i12|Y[0]~68_combout\) # ((\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[2]~25_combout\ & (((!\i14|func_op[17]~7_combout\ & \i14|Add0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[0]~68_combout\,
	datab => \i14|func_op[2]~25_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|Add0~0_combout\,
	combout => \i14|func_op[2]~26_combout\);

-- Location: LCCOMB_X41_Y21_N24
\i14|func_op[2]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[2]~27_combout\ = (\i14|func_op[4]~5_combout\ & (((\i14|func_op[4]~82_combout\)))) # (!\i14|func_op[4]~5_combout\ & ((\i14|func_op[4]~82_combout\ & ((\i14|Add3~0_combout\))) # (!\i14|func_op[4]~82_combout\ & (\i14|func_op[2]~26_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[2]~26_combout\,
	datab => \i14|Add3~0_combout\,
	datac => \i14|func_op[4]~5_combout\,
	datad => \i14|func_op[4]~82_combout\,
	combout => \i14|func_op[2]~27_combout\);

-- Location: LCCOMB_X42_Y21_N14
\i14|func_op[2]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[2]~28_combout\ = (\i14|func_op[4]~5_combout\ & ((\i14|func_op[2]~27_combout\ & (\i14|Add2~0_combout\)) # (!\i14|func_op[2]~27_combout\ & ((\i14|Add1~0_combout\))))) # (!\i14|func_op[4]~5_combout\ & (((\i14|func_op[2]~27_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~0_combout\,
	datab => \i14|Add1~0_combout\,
	datac => \i14|func_op[4]~5_combout\,
	datad => \i14|func_op[2]~27_combout\,
	combout => \i14|func_op[2]~28_combout\);

-- Location: LCCOMB_X42_Y21_N22
\i14|func_op[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(2) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[2]~28_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|func_op[2]~28_combout\,
	datac => \i14|func_op\(2),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(2));

-- Location: FF_X41_Y17_N9
\i15|ALU_output_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i14|func_op\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(0));

-- Location: LCCOMB_X41_Y17_N22
\i16|Mux10~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux10~0_combout\ = (!\i15|ALU_output_s\(3) & ((\i15|ALU_output_s\(0) & (!\i15|ALU_output_s\(2))) # (!\i15|ALU_output_s\(0) & (\i15|ALU_output_s\(2) & \i15|ALU_output_s\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(0),
	datab => \i15|ALU_output_s\(2),
	datac => \i15|ALU_output_s\(1),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux10~0_combout\);

-- Location: LCCOMB_X41_Y17_N26
\i16|mem_out[10]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[10]~41_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|Mux10~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[10]~41_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux10~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[10]~41_combout\,
	combout => \i16|mem_out[10]~41_combout\);

-- Location: LCCOMB_X41_Y17_N24
\i16|mem_out[10]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[10]~42_combout\ = (\i16|LessThan0~3_combout\ & (\i16|Mux10~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[10]~41_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|LessThan0~3_combout\,
	datab => \i16|Mux10~0_combout\,
	datad => \i16|mem_out[10]~41_combout\,
	combout => \i16|mem_out[10]~42_combout\);

-- Location: FF_X42_Y17_N17
\i15|ALU_output_s[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i14|func_op\(12),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(10));

-- Location: LCCOMB_X41_Y17_N2
\i17|Y[10]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[10]~10_combout\ = (\i15|sel_lines_s\(11) & ((\i15|ALU_output_s\(10)))) # (!\i15|sel_lines_s\(11) & (\i16|mem_out[10]~42_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|mem_out[10]~42_combout\,
	datac => \i15|sel_lines_s\(11),
	datad => \i15|ALU_output_s\(10),
	combout => \i17|Y[10]~10_combout\);

-- Location: FF_X41_Y17_N25
\i18|mux_output_s[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[10]~10_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(10));

-- Location: LCCOMB_X45_Y19_N10
\i6|R8|F11|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F11|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Reset~input_o\,
	datad => \i18|mux_output_s\(10),
	combout => \i6|R8|F11|F1|B~0_combout\);

-- Location: FF_X45_Y21_N29
\i6|R8|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F11|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F11|F1|B~q\);

-- Location: LCCOMB_X46_Y16_N8
\i6|mux1|Y[10]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~45_combout\ = (\i6|mux1|Y[10]~3_combout\ & (((\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[10]~2_combout\ & (\i6|R6|F11|F1|B~q\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|R2|F11|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F11|F1|B~q\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F11|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[10]~45_combout\);

-- Location: LCCOMB_X46_Y16_N26
\i6|mux1|Y[10]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~46_combout\ = (\i6|mux1|Y[10]~45_combout\ & (((\i6|R4|F11|F1|B~q\) # (!\i6|mux1|Y[10]~3_combout\)))) # (!\i6|mux1|Y[10]~45_combout\ & (\i6|R5|F11|F1|B~q\ & ((\i6|mux1|Y[10]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~45_combout\,
	datab => \i6|R5|F11|F1|B~q\,
	datac => \i6|R4|F11|F1|B~q\,
	datad => \i6|mux1|Y[10]~3_combout\,
	combout => \i6|mux1|Y[10]~46_combout\);

-- Location: LCCOMB_X45_Y21_N28
\i6|mux1|Y[10]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~47_combout\ = (\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[10]~1_combout\) # ((\i6|R8|F11|F1|B~q\)))) # (!\i6|mux1|Y[10]~0_combout\ & (!\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[10]~46_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~0_combout\,
	datab => \i6|mux1|Y[10]~1_combout\,
	datac => \i6|R8|F11|F1|B~q\,
	datad => \i6|mux1|Y[10]~46_combout\,
	combout => \i6|mux1|Y[10]~47_combout\);

-- Location: LCCOMB_X45_Y21_N6
\i6|mux1|Y[10]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~48_combout\ = (\i6|mux1|Y[10]~47_combout\ & (((\i6|R7|F11|F1|B~q\) # (!\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[10]~47_combout\ & (\i6|R3|F11|F1|B~q\ & (\i6|mux1|Y[10]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~47_combout\,
	datab => \i6|R3|F11|F1|B~q\,
	datac => \i6|mux1|Y[10]~1_combout\,
	datad => \i6|R7|F11|F1|B~q\,
	combout => \i6|mux1|Y[10]~48_combout\);

-- Location: LCCOMB_X45_Y21_N12
\i6|mux1|Y[10]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(10) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[10]~48_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~48_combout\,
	datac => \i6|mux1|Y\(10),
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(10));

-- Location: LCCOMB_X45_Y21_N20
\i7|D1_output_s[10]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D1_output_s[10]~feeder_combout\ = \i6|mux1|Y\(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|mux1|Y\(10),
	combout => \i7|D1_output_s[10]~feeder_combout\);

-- Location: FF_X45_Y21_N21
\i7|D1_output_s[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D1_output_s[10]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(10));

-- Location: LCCOMB_X45_Y21_N30
\i32|Add0~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~26_combout\ = (\i23|Mux0~0_combout\ & (\i7|D1_output_s\(10))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a16\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i7|D1_output_s\(10),
	datac => \i23|Mux0~0_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a16\,
	combout => \i32|Add0~26_combout\);

-- Location: LCCOMB_X49_Y19_N8
\i32|Add0~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~27_combout\ = (\i30|output~1_combout\ & (((\i32|Add0~26_combout\)))) # (!\i30|output~1_combout\ & ((\i2|sel\(10) & (\i32|Add0~26_combout\)) # (!\i2|sel\(10) & ((\i6|R1|F11|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i30|output~1_combout\,
	datab => \i2|sel\(10),
	datac => \i32|Add0~26_combout\,
	datad => \i6|R1|F11|F1|B~q\,
	combout => \i32|Add0~27_combout\);

-- Location: LCCOMB_X47_Y19_N6
\i6|R1|F11|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F11|F1|B~feeder_combout\ = \i6|R1|F11|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|R1|F11|F1|B~1_combout\,
	combout => \i6|R1|F11|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N7
\i6|R1|F11|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F11|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(10),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F11|F1|B~q\);

-- Location: FF_X44_Y18_N25
\i15|instr_5_3_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|instr_5_3_s\(2));

-- Location: LCCOMB_X47_Y18_N18
\i8|process_0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~3_combout\ = (\i15|instr_5_3_s\(1) & (\i7|instr_11_9_s\(1) & (\i7|instr_11_9_s\(0) $ (!\i15|instr_5_3_s\(0))))) # (!\i15|instr_5_3_s\(1) & (!\i7|instr_11_9_s\(1) & (\i7|instr_11_9_s\(0) $ (!\i15|instr_5_3_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|instr_5_3_s\(1),
	datab => \i7|instr_11_9_s\(0),
	datac => \i15|instr_5_3_s\(0),
	datad => \i7|instr_11_9_s\(1),
	combout => \i8|process_0~3_combout\);

-- Location: LCCOMB_X44_Y18_N24
\i8|process_0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|process_0~4_combout\ = (\i8|process_0~2_combout\ & (\i8|process_0~3_combout\ & (\i7|instr_11_9_s\(2) $ (!\i15|instr_5_3_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_11_9_s\(2),
	datab => \i8|process_0~2_combout\,
	datac => \i15|instr_5_3_s\(2),
	datad => \i8|process_0~3_combout\,
	combout => \i8|process_0~4_combout\);

-- Location: LCCOMB_X44_Y18_N22
\i8|output[15]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i8|output[15]~0_combout\ = (\i8|process_0~7_combout\) # (\i8|process_0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \i8|process_0~7_combout\,
	datad => \i8|process_0~4_combout\,
	combout => \i8|output[15]~0_combout\);

-- Location: LCCOMB_X46_Y18_N16
\i12|Y[12]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~6_combout\ = (\i5|instr_11_9_s\(1) & (\i18|instr_5_3_s\(1) & (\i18|instr_5_3_s\(0) $ (!\i5|instr_11_9_s\(0))))) # (!\i5|instr_11_9_s\(1) & (!\i18|instr_5_3_s\(1) & (\i18|instr_5_3_s\(0) $ (!\i5|instr_11_9_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_11_9_s\(1),
	datab => \i18|instr_5_3_s\(0),
	datac => \i18|instr_5_3_s\(1),
	datad => \i5|instr_11_9_s\(0),
	combout => \i12|Y[12]~6_combout\);

-- Location: LCCOMB_X46_Y18_N22
\i12|Y[12]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~7_combout\ = (\i8|process_0~0_combout\ & (\i12|Y[12]~6_combout\ & (\i5|instr_11_9_s\(2) $ (!\i18|instr_5_3_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_11_9_s\(2),
	datab => \i18|instr_5_3_s\(2),
	datac => \i8|process_0~0_combout\,
	datad => \i12|Y[12]~6_combout\,
	combout => \i12|Y[12]~7_combout\);

-- Location: LCCOMB_X47_Y16_N28
\i12|Y[12]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~8_combout\ = (\i18|instr_11_9_s\(1) & (\i5|instr_11_9_s\(1) & (\i5|instr_11_9_s\(0) $ (!\i18|instr_11_9_s\(0))))) # (!\i18|instr_11_9_s\(1) & (!\i5|instr_11_9_s\(1) & (\i5|instr_11_9_s\(0) $ (!\i18|instr_11_9_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i18|instr_11_9_s\(1),
	datab => \i5|instr_11_9_s\(0),
	datac => \i18|instr_11_9_s\(0),
	datad => \i5|instr_11_9_s\(1),
	combout => \i12|Y[12]~8_combout\);

-- Location: LCCOMB_X44_Y18_N12
\i12|Y[12]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~9_combout\ = (\i8|process_0~8_combout\ & (\i12|Y[12]~8_combout\ & (\i5|instr_11_9_s\(2) $ (!\i18|instr_11_9_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i5|instr_11_9_s\(2),
	datab => \i8|process_0~8_combout\,
	datac => \i18|instr_11_9_s\(2),
	datad => \i12|Y[12]~8_combout\,
	combout => \i12|Y[12]~9_combout\);

-- Location: LCCOMB_X44_Y18_N26
\i12|Y[12]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[12]~10_combout\ = (\i8|output[15]~0_combout\) # ((\i12|Y[12]~5_combout\ & ((\i12|Y[12]~7_combout\) # (\i12|Y[12]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i8|output[15]~0_combout\,
	datab => \i12|Y[12]~5_combout\,
	datac => \i12|Y[12]~7_combout\,
	datad => \i12|Y[12]~9_combout\,
	combout => \i12|Y[12]~10_combout\);

-- Location: LCCOMB_X42_Y17_N6
\i12|Y[9]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[9]~46_combout\ = (\i12|Y[12]~10_combout\ & (((\i12|Y[12]~5_combout\)))) # (!\i12|Y[12]~10_combout\ & ((\i12|Y[12]~5_combout\ & (\i7|D1_output_s\(9))) # (!\i12|Y[12]~5_combout\ & ((\i17|Y[9]~9_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(9),
	datab => \i12|Y[12]~10_combout\,
	datac => \i17|Y[9]~9_combout\,
	datad => \i12|Y[12]~5_combout\,
	combout => \i12|Y[9]~46_combout\);

-- Location: LCCOMB_X42_Y17_N26
\i12|Y[9]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[9]~47_combout\ = (\i12|Y[9]~46_combout\ & (((\i18|mux_output_s\(9))) # (!\i12|Y[12]~10_combout\))) # (!\i12|Y[9]~46_combout\ & (\i12|Y[12]~10_combout\ & ((\i14|func_op\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[9]~46_combout\,
	datab => \i12|Y[12]~10_combout\,
	datac => \i18|mux_output_s\(9),
	datad => \i14|func_op\(11),
	combout => \i12|Y[9]~47_combout\);

-- Location: LCCOMB_X42_Y17_N18
\i12|Y[9]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[9]~48_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a8\))) # 
-- (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & (\i12|Y[9]~47_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[9]~47_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a8\,
	combout => \i12|Y[9]~48_combout\);

-- Location: LCCOMB_X41_Y21_N2
\i14|func_op[11]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[11]~47_combout\ = (\i14|func_op[17]~46_combout\ & (!\i14|NotAnd_A_B~22_combout\ & (\i14|func_op[17]~45_combout\))) # (!\i14|func_op[17]~46_combout\ & (((\i14|Add0~18_combout\) # (!\i14|func_op[17]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~22_combout\,
	datab => \i14|func_op[17]~46_combout\,
	datac => \i14|func_op[17]~45_combout\,
	datad => \i14|Add0~18_combout\,
	combout => \i14|func_op[11]~47_combout\);

-- Location: LCCOMB_X41_Y21_N0
\i14|func_op[11]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[11]~48_combout\ = (\i14|func_op[11]~47_combout\ & (((\i14|Add1~18_combout\) # (!\i14|func_op[4]~4_combout\)))) # (!\i14|func_op[11]~47_combout\ & (\i14|Add2~18_combout\ & ((\i14|func_op[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~18_combout\,
	datab => \i14|func_op[11]~47_combout\,
	datac => \i14|Add1~18_combout\,
	datad => \i14|func_op[4]~4_combout\,
	combout => \i14|func_op[11]~48_combout\);

-- Location: LCCOMB_X41_Y21_N30
\i14|func_op[11]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[11]~50_combout\ = (\i14|func_op[17]~49_combout\ & (((\i13|Y[9]~36_combout\)) # (!\i12|Y[9]~48_combout\))) # (!\i14|func_op[17]~49_combout\ & (((\i14|func_op[11]~48_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[9]~48_combout\,
	datab => \i14|func_op[11]~48_combout\,
	datac => \i13|Y[9]~36_combout\,
	datad => \i14|func_op[17]~49_combout\,
	combout => \i14|func_op[11]~50_combout\);

-- Location: LCCOMB_X41_Y21_N4
\i14|func_op[11]~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[11]~51_combout\ = (\i14|func_op[4]~3_combout\ & ((\i14|Add3~18_combout\))) # (!\i14|func_op[4]~3_combout\ & (\i14|func_op[11]~50_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[11]~50_combout\,
	datab => \i14|func_op[4]~3_combout\,
	datac => \i14|Add3~18_combout\,
	combout => \i14|func_op[11]~51_combout\);

-- Location: LCCOMB_X42_Y17_N10
\i14|func_op[11]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(11) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[11]~51_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(11),
	datab => \i14|func_op[11]~51_combout\,
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(11));

-- Location: LCCOMB_X42_Y17_N8
\i15|ALU_output_s[9]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|ALU_output_s[9]~feeder_combout\ = \i14|func_op\(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(11),
	combout => \i15|ALU_output_s[9]~feeder_combout\);

-- Location: FF_X42_Y17_N9
\i15|ALU_output_s[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i15|ALU_output_s[9]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(9));

-- Location: LCCOMB_X41_Y17_N30
\i16|Mux9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux9~0_combout\ = (\i15|ALU_output_s\(0) & (((\i15|ALU_output_s\(1)) # (\i15|ALU_output_s\(3))))) # (!\i15|ALU_output_s\(0) & (\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(2)) # (\i15|ALU_output_s\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(0),
	datab => \i15|ALU_output_s\(2),
	datac => \i15|ALU_output_s\(1),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux9~0_combout\);

-- Location: LCCOMB_X42_Y17_N2
\i16|mem_out[9]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[9]~37_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (!\i16|Mux9~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[9]~37_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|Mux9~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[9]~37_combout\,
	combout => \i16|mem_out[9]~37_combout\);

-- Location: LCCOMB_X42_Y17_N20
\i16|mem_out[9]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[9]~38_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux9~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[9]~37_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~3_combout\,
	datac => \i16|Mux9~0_combout\,
	datad => \i16|mem_out[9]~37_combout\,
	combout => \i16|mem_out[9]~38_combout\);

-- Location: LCCOMB_X42_Y17_N16
\i17|Y[9]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[9]~9_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(9))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[9]~38_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(9),
	datab => \i15|sel_lines_s\(11),
	datad => \i16|mem_out[9]~38_combout\,
	combout => \i17|Y[9]~9_combout\);

-- Location: FF_X42_Y17_N27
\i18|mux_output_s[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[9]~9_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(9));

-- Location: LCCOMB_X45_Y19_N28
\i6|R8|F10|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F10|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Reset~input_o\,
	datad => \i18|mux_output_s\(9),
	combout => \i6|R8|F10|F1|B~0_combout\);

-- Location: FF_X46_Y19_N15
\i6|R3|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F10|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:2:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R3|F10|F1|B~q\);

-- Location: LCCOMB_X46_Y16_N4
\i6|mux1|Y[9]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[9]~41_combout\ = (\i6|mux1|Y[10]~3_combout\ & (((\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|mux1|Y[10]~2_combout\ & (\i6|R6|F10|F1|B~q\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|R2|F10|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F10|F1|B~q\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F10|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[9]~41_combout\);

-- Location: LCCOMB_X46_Y16_N10
\i6|mux1|Y[9]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[9]~42_combout\ = (\i6|mux1|Y[9]~41_combout\ & (((\i6|R4|F10|F1|B~q\) # (!\i6|mux1|Y[10]~3_combout\)))) # (!\i6|mux1|Y[9]~41_combout\ & (\i6|R5|F10|F1|B~q\ & ((\i6|mux1|Y[10]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[9]~41_combout\,
	datab => \i6|R5|F10|F1|B~q\,
	datac => \i6|R4|F10|F1|B~q\,
	datad => \i6|mux1|Y[10]~3_combout\,
	combout => \i6|mux1|Y[9]~42_combout\);

-- Location: LCCOMB_X45_Y19_N20
\i6|mux1|Y[9]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[9]~43_combout\ = (\i6|mux1|Y[10]~0_combout\ & (((\i6|R8|F10|F1|B~q\) # (\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[10]~0_combout\ & (\i6|mux1|Y[9]~42_combout\ & ((!\i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~0_combout\,
	datab => \i6|mux1|Y[9]~42_combout\,
	datac => \i6|R8|F10|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[9]~43_combout\);

-- Location: LCCOMB_X45_Y19_N22
\i6|mux1|Y[9]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[9]~44_combout\ = (\i6|mux1|Y[9]~43_combout\ & (((\i6|R7|F10|F1|B~q\) # (!\i6|mux1|Y[10]~1_combout\)))) # (!\i6|mux1|Y[9]~43_combout\ & (\i6|R3|F10|F1|B~q\ & ((\i6|mux1|Y[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R3|F10|F1|B~q\,
	datab => \i6|mux1|Y[9]~43_combout\,
	datac => \i6|R7|F10|F1|B~q\,
	datad => \i6|mux1|Y[10]~1_combout\,
	combout => \i6|mux1|Y[9]~44_combout\);

-- Location: LCCOMB_X45_Y19_N8
\i6|mux1|Y[9]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(9) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[9]~44_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y\(9),
	datac => \i6|mux1|Y[9]~44_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(9));

-- Location: FF_X45_Y19_N11
\i7|D1_output_s[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(9),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(9));

-- Location: LCCOMB_X49_Y19_N10
\i32|Add0~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~24_combout\ = ((\i23|Mux0~0_combout\ & (\i7|D1_output_s\(9))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a8\)))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux0~0_combout\,
	datab => \i7|D1_output_s\(9),
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a8\,
	datad => \i33|Y[15]~0_combout\,
	combout => \i32|Add0~24_combout\);

-- Location: LCCOMB_X49_Y19_N22
\i6|R1|F10|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F10|F1|B~feeder_combout\ = \i6|R1|F10|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|R1|F10|F1|B~1_combout\,
	combout => \i6|R1|F10|F1|B~feeder_combout\);

-- Location: FF_X49_Y19_N23
\i6|R1|F10|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R1|F10|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(9),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F10|F1|B~q\);

-- Location: LCCOMB_X43_Y20_N30
\i12|Y[8]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[8]~42_combout\ = (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & (\i7|instr_8_0_s\(8))) # (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & 
-- ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a7\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|instr_8_0_s\(8),
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a7\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	combout => \i12|Y[8]~42_combout\);

-- Location: LCCOMB_X43_Y20_N16
\i12|Y[8]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[8]~43_combout\ = (\i12|Y[12]~5_combout\ & (\i12|Y[12]~10_combout\)) # (!\i12|Y[12]~5_combout\ & ((\i12|Y[12]~10_combout\ & (\i14|func_op\(10))) # (!\i12|Y[12]~10_combout\ & ((\i17|Y[8]~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i12|Y[12]~10_combout\,
	datac => \i14|func_op\(10),
	datad => \i17|Y[8]~8_combout\,
	combout => \i12|Y[8]~43_combout\);

-- Location: LCCOMB_X43_Y20_N28
\i12|Y[8]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[8]~44_combout\ = (\i12|Y[12]~5_combout\ & ((\i12|Y[8]~43_combout\ & (\i18|mux_output_s\(8))) # (!\i12|Y[8]~43_combout\ & ((\i7|D1_output_s\(8)))))) # (!\i12|Y[12]~5_combout\ & (\i12|Y[8]~43_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[12]~5_combout\,
	datab => \i12|Y[8]~43_combout\,
	datac => \i18|mux_output_s\(8),
	datad => \i7|D1_output_s\(8),
	combout => \i12|Y[8]~44_combout\);

-- Location: LCCOMB_X43_Y20_N14
\i12|Y[8]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i12|Y[8]~45_combout\ = (\i12|Y[8]~42_combout\) # ((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\ & (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\ & \i12|Y[8]~44_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a29\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a28\,
	datac => \i12|Y[8]~42_combout\,
	datad => \i12|Y[8]~44_combout\,
	combout => \i12|Y[8]~45_combout\);

-- Location: LCCOMB_X43_Y20_N18
\i14|func_op[10]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[10]~41_combout\ = (\i14|func_op[4]~6_combout\ & (((!\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[4]~6_combout\ & ((\i14|func_op[17]~7_combout\ & ((!\i14|NotAnd_A_B~21_combout\))) # (!\i14|func_op[17]~7_combout\ & 
-- (\i14|Add0~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add0~16_combout\,
	datab => \i14|func_op[4]~6_combout\,
	datac => \i14|NotAnd_A_B~21_combout\,
	datad => \i14|func_op[17]~7_combout\,
	combout => \i14|func_op[10]~41_combout\);

-- Location: LCCOMB_X43_Y20_N0
\i14|func_op[10]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[10]~42_combout\ = (\i12|Y[8]~45_combout\ & ((\i14|func_op[10]~41_combout\) # ((\i13|Y[8]~33_combout\ & \i14|func_op[4]~6_combout\)))) # (!\i12|Y[8]~45_combout\ & (\i14|func_op[10]~41_combout\ $ (((\i14|func_op[4]~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[8]~45_combout\,
	datab => \i14|func_op[10]~41_combout\,
	datac => \i13|Y[8]~33_combout\,
	datad => \i14|func_op[4]~6_combout\,
	combout => \i14|func_op[10]~42_combout\);

-- Location: LCCOMB_X39_Y20_N28
\i14|func_op[10]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[10]~43_combout\ = (\i14|func_op[4]~5_combout\ & (((\i14|func_op[4]~82_combout\) # (\i14|Add1~16_combout\)))) # (!\i14|func_op[4]~5_combout\ & (\i14|func_op[10]~42_combout\ & (!\i14|func_op[4]~82_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~5_combout\,
	datab => \i14|func_op[10]~42_combout\,
	datac => \i14|func_op[4]~82_combout\,
	datad => \i14|Add1~16_combout\,
	combout => \i14|func_op[10]~43_combout\);

-- Location: LCCOMB_X39_Y20_N14
\i14|func_op[10]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[10]~44_combout\ = (\i14|func_op[4]~82_combout\ & ((\i14|func_op[10]~43_combout\ & (\i14|Add2~16_combout\)) # (!\i14|func_op[10]~43_combout\ & ((\i14|Add3~16_combout\))))) # (!\i14|func_op[4]~82_combout\ & (((\i14|func_op[10]~43_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add2~16_combout\,
	datab => \i14|Add3~16_combout\,
	datac => \i14|func_op[4]~82_combout\,
	datad => \i14|func_op[10]~43_combout\,
	combout => \i14|func_op[10]~44_combout\);

-- Location: LCCOMB_X42_Y17_N4
\i14|func_op[10]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(10) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[10]~44_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[10]~44_combout\,
	datac => \i14|func_op\(10),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(10));

-- Location: FF_X42_Y17_N13
\i15|ALU_output_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i14|func_op\(10),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(8));

-- Location: LCCOMB_X43_Y20_N26
\i16|Mux8~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux8~0_combout\ = (\i15|ALU_output_s\(0) & ((\i15|ALU_output_s\(1) & ((\i15|ALU_output_s\(2)))) # (!\i15|ALU_output_s\(1) & (!\i15|ALU_output_s\(3) & !\i15|ALU_output_s\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|ALU_output_s\(3),
	datac => \i15|ALU_output_s\(0),
	datad => \i15|ALU_output_s\(2),
	combout => \i16|Mux8~0_combout\);

-- Location: LCCOMB_X43_Y20_N10
\i16|mem_out[8]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[8]~33_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|Mux8~0_combout\)) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|mem_out[8]~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|Mux8~0_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|mem_out[8]~33_combout\,
	combout => \i16|mem_out[8]~33_combout\);

-- Location: LCCOMB_X43_Y20_N20
\i16|mem_out[8]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[8]~34_combout\ = (\i16|LessThan0~3_combout\ & (\i16|Mux8~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[8]~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|LessThan0~3_combout\,
	datac => \i16|Mux8~0_combout\,
	datad => \i16|mem_out[8]~33_combout\,
	combout => \i16|mem_out[8]~34_combout\);

-- Location: LCCOMB_X43_Y20_N2
\i17|Y[8]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[8]~8_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(8))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[8]~34_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(8),
	datab => \i16|mem_out[8]~34_combout\,
	datac => \i15|sel_lines_s\(11),
	combout => \i17|Y[8]~8_combout\);

-- Location: FF_X43_Y20_N29
\i18|mux_output_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[8]~8_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(8));

-- Location: LCCOMB_X47_Y20_N16
\i6|R8|F9|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F9|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Reset~input_o\,
	datac => \i18|mux_output_s\(8),
	combout => \i6|R8|F9|F1|B~0_combout\);

-- Location: LCCOMB_X47_Y20_N10
\i6|R7|F9|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R7|F9|F1|B~feeder_combout\ = \i6|R8|F9|F1|B~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R8|F9|F1|B~0_combout\,
	combout => \i6|R7|F9|F1|B~feeder_combout\);

-- Location: FF_X47_Y20_N11
\i6|R7|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R7|F9|F1|B~feeder_combout\,
	ena => \i6|generate_enf:6:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R7|F9|F1|B~q\);

-- Location: LCCOMB_X45_Y16_N20
\i6|mux1|Y[8]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[8]~37_combout\ = (\i6|mux1|Y[10]~2_combout\ & (((\i6|mux1|Y[10]~3_combout\)))) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\ & (\i6|R5|F9|F1|B~q\)) # (!\i6|mux1|Y[10]~3_combout\ & ((\i6|R2|F9|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|R5|F9|F1|B~q\,
	datac => \i6|R2|F9|F1|B~q\,
	datad => \i6|mux1|Y[10]~3_combout\,
	combout => \i6|mux1|Y[8]~37_combout\);

-- Location: LCCOMB_X45_Y16_N30
\i6|mux1|Y[8]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[8]~38_combout\ = (\i6|mux1|Y[8]~37_combout\ & (((\i6|R4|F9|F1|B~q\) # (!\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[8]~37_combout\ & (\i6|R6|F9|F1|B~q\ & ((\i6|mux1|Y[10]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[8]~37_combout\,
	datab => \i6|R6|F9|F1|B~q\,
	datac => \i6|R4|F9|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[8]~38_combout\);

-- Location: LCCOMB_X44_Y16_N28
\i6|mux1|Y[8]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[8]~39_combout\ = (\i6|mux1|Y[10]~1_combout\ & (((\i6|R3|F9|F1|B~q\) # (\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[10]~1_combout\ & (\i6|mux1|Y[8]~38_combout\ & ((!\i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|mux1|Y[8]~38_combout\,
	datac => \i6|R3|F9|F1|B~q\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[8]~39_combout\);

-- Location: LCCOMB_X45_Y19_N24
\i6|mux1|Y[8]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[8]~40_combout\ = (\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[8]~39_combout\ & (\i6|R7|F9|F1|B~q\)) # (!\i6|mux1|Y[8]~39_combout\ & ((\i6|R8|F9|F1|B~q\))))) # (!\i6|mux1|Y[10]~0_combout\ & (((\i6|mux1|Y[8]~39_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R7|F9|F1|B~q\,
	datab => \i6|R8|F9|F1|B~q\,
	datac => \i6|mux1|Y[10]~0_combout\,
	datad => \i6|mux1|Y[8]~39_combout\,
	combout => \i6|mux1|Y[8]~40_combout\);

-- Location: LCCOMB_X45_Y19_N4
\i6|mux1|Y[8]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(8) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[8]~40_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y[8]~40_combout\,
	datac => \i6|mux1|Y\(8),
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(8));

-- Location: FF_X45_Y19_N31
\i7|D1_output_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(8),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(8));

-- Location: LCCOMB_X48_Y20_N12
\i32|Add0~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~21_combout\ = ((\i23|Mux0~0_combout\ & (\i7|D1_output_s\(8))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a7\)))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(8),
	datab => \i23|Mux0~0_combout\,
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a7\,
	datad => \i33|Y[15]~0_combout\,
	combout => \i32|Add0~21_combout\);

-- Location: LCCOMB_X47_Y19_N16
\i6|R1|F9|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F9|F1|B~feeder_combout\ = \i6|R1|F9|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F9|F1|B~1_combout\,
	combout => \i6|R1|F9|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N17
\i6|R1|F9|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F9|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(8),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F9|F1|B~q\);

-- Location: LCCOMB_X49_Y19_N20
\i32|Add0~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~19_combout\ = ((\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(7)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a6\))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux0~0_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a6\,
	datac => \i7|D1_output_s\(7),
	datad => \i33|Y[15]~0_combout\,
	combout => \i32|Add0~19_combout\);

-- Location: LCCOMB_X47_Y19_N2
\i6|R1|F8|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F8|F1|B~feeder_combout\ = \i6|R1|F8|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R1|F8|F1|B~1_combout\,
	combout => \i6|R1|F8|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N3
\i6|R1|F8|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F8|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(7),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F8|F1|B~q\);

-- Location: LCCOMB_X39_Y19_N26
\i14|func_op[4]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~2_combout\ = (!\i7|opcode_s\(1) & (((!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\ & !\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\)) # (!\i7|opcode_s\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(1),
	datab => \i7|opcode_s\(0),
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a25\,
	combout => \i14|func_op[4]~2_combout\);

-- Location: LCCOMB_X39_Y19_N18
\i14|func_op[4]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[4]~5_combout\ = (!\i14|func_op[4]~2_combout\ & (!\i7|opcode_s\(3) & (!\i7|opcode_s\(2) & \i14|func_op[4]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~2_combout\,
	datab => \i7|opcode_s\(3),
	datac => \i7|opcode_s\(2),
	datad => \i14|func_op[4]~4_combout\,
	combout => \i14|func_op[4]~5_combout\);

-- Location: LCCOMB_X40_Y20_N6
\i14|func_op[5]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[5]~13_combout\ = (\i14|func_op[17]~7_combout\ & ((\i14|func_op[4]~6_combout\ $ (!\i13|Y[3]~12_combout\)) # (!\i12|Y[3]~18_combout\))) # (!\i14|func_op[17]~7_combout\ & (\i14|func_op[4]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101001111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~6_combout\,
	datab => \i12|Y[3]~18_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i13|Y[3]~12_combout\,
	combout => \i14|func_op[5]~13_combout\);

-- Location: LCCOMB_X40_Y20_N12
\i14|func_op[5]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[5]~14_combout\ = (\i14|func_op[5]~13_combout\ & ((\i12|Y[3]~18_combout\) # ((\i14|func_op[17]~7_combout\)))) # (!\i14|func_op[5]~13_combout\ & (((!\i14|func_op[17]~7_combout\ & \i14|Add0~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[5]~13_combout\,
	datab => \i12|Y[3]~18_combout\,
	datac => \i14|func_op[17]~7_combout\,
	datad => \i14|Add0~6_combout\,
	combout => \i14|func_op[5]~14_combout\);

-- Location: LCCOMB_X39_Y18_N28
\i14|func_op[5]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[5]~15_combout\ = (\i14|func_op[4]~82_combout\ & ((\i14|Add3~6_combout\) # ((\i14|func_op[4]~5_combout\)))) # (!\i14|func_op[4]~82_combout\ & (((\i14|func_op[5]~14_combout\ & !\i14|func_op[4]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|Add3~6_combout\,
	datab => \i14|func_op[4]~82_combout\,
	datac => \i14|func_op[5]~14_combout\,
	datad => \i14|func_op[4]~5_combout\,
	combout => \i14|func_op[5]~15_combout\);

-- Location: LCCOMB_X39_Y18_N2
\i14|func_op[5]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[5]~16_combout\ = (\i14|func_op[4]~5_combout\ & ((\i14|func_op[5]~15_combout\ & (\i14|Add2~6_combout\)) # (!\i14|func_op[5]~15_combout\ & ((\i14|Add1~6_combout\))))) # (!\i14|func_op[4]~5_combout\ & (\i14|func_op[5]~15_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[4]~5_combout\,
	datab => \i14|func_op[5]~15_combout\,
	datac => \i14|Add2~6_combout\,
	datad => \i14|Add1~6_combout\,
	combout => \i14|func_op[5]~16_combout\);

-- Location: LCCOMB_X43_Y21_N30
\i14|func_op[5]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(5) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op[5]~16_combout\)) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[5]~16_combout\,
	datac => \i14|func_op\(5),
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(5));

-- Location: FF_X41_Y17_N19
\i15|ALU_output_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i14|func_op\(5),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(3));

-- Location: LCCOMB_X44_Y21_N8
\i16|Mux15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux15~0_combout\ = (\i15|ALU_output_s\(1)) # ((\i15|ALU_output_s\(3) & !\i15|ALU_output_s\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(3),
	datac => \i15|ALU_output_s\(1),
	datad => \i15|ALU_output_s\(0),
	combout => \i16|Mux15~0_combout\);

-- Location: LCCOMB_X44_Y21_N18
\i16|mem_out[15]~61\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[15]~61_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((!\i16|Mux15~0_combout\))) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|mem_out[15]~61_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|mem_out[15]~61_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|Mux15~0_combout\,
	combout => \i16|mem_out[15]~61_combout\);

-- Location: LCCOMB_X44_Y21_N14
\i16|mem_out[15]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[15]~62_combout\ = (\i16|LessThan0~3_combout\ & (!\i16|Mux15~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[15]~61_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~3_combout\,
	datac => \i16|Mux15~0_combout\,
	datad => \i16|mem_out[15]~61_combout\,
	combout => \i16|mem_out[15]~62_combout\);

-- Location: LCCOMB_X44_Y21_N4
\i17|Y[15]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[15]~15_combout\ = (\i15|sel_lines_s\(11) & (\i15|ALU_output_s\(15))) # (!\i15|sel_lines_s\(11) & ((\i16|mem_out[15]~62_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(15),
	datab => \i16|mem_out[15]~62_combout\,
	datad => \i15|sel_lines_s\(11),
	combout => \i17|Y[15]~15_combout\);

-- Location: FF_X44_Y21_N27
\i18|mux_output_s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[15]~15_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(15));

-- Location: LCCOMB_X47_Y20_N30
\i6|R8|F16|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F16|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Reset~input_o\,
	datad => \i18|mux_output_s\(15),
	combout => \i6|R8|F16|F1|B~0_combout\);

-- Location: FF_X46_Y17_N23
\i6|R5|F16|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F16|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:4:and1|Y~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R5|F16|F1|B~q\);

-- Location: LCCOMB_X46_Y16_N24
\i6|mux1|Y[15]~65\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[15]~65_combout\ = (\i6|mux1|Y[10]~3_combout\ & ((\i6|R5|F16|F1|B~q\) # ((\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[10]~3_combout\ & (((\i6|R2|F16|F1|B~q\ & !\i6|mux1|Y[10]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~3_combout\,
	datab => \i6|R5|F16|F1|B~q\,
	datac => \i6|R2|F16|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[15]~65_combout\);

-- Location: LCCOMB_X46_Y16_N22
\i6|mux1|Y[15]~66\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[15]~66_combout\ = (\i6|mux1|Y[15]~65_combout\ & (((\i6|R4|F16|F1|B~q\) # (!\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[15]~65_combout\ & (\i6|R6|F16|F1|B~q\ & ((\i6|mux1|Y[10]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[15]~65_combout\,
	datab => \i6|R6|F16|F1|B~q\,
	datac => \i6|R4|F16|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[15]~66_combout\);

-- Location: LCCOMB_X46_Y19_N22
\i6|mux1|Y[15]~67\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[15]~67_combout\ = (\i6|mux1|Y[10]~1_combout\ & (((\i6|R3|F16|F1|B~q\) # (\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[10]~1_combout\ & (\i6|mux1|Y[15]~66_combout\ & ((!\i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~1_combout\,
	datab => \i6|mux1|Y[15]~66_combout\,
	datac => \i6|R3|F16|F1|B~q\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[15]~67_combout\);

-- Location: LCCOMB_X46_Y20_N28
\i6|mux1|Y[15]~68\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[15]~68_combout\ = (\i6|mux1|Y[15]~67_combout\ & ((\i6|R7|F16|F1|B~q\) # ((!\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[15]~67_combout\ & (((\i6|R8|F16|F1|B~q\ & \i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[15]~67_combout\,
	datab => \i6|R7|F16|F1|B~q\,
	datac => \i6|R8|F16|F1|B~q\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[15]~68_combout\);

-- Location: LCCOMB_X46_Y20_N0
\i6|mux1|Y[15]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(15) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[15]~68_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y[15]~68_combout\,
	datac => \i6|mux1|Y[15]~8clkctrl_outclk\,
	datad => \i6|mux1|Y\(15),
	combout => \i6|mux1|Y\(15));

-- Location: LCCOMB_X46_Y20_N8
\i7|D1_output_s[15]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|D1_output_s[15]~feeder_combout\ = \i6|mux1|Y\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|mux1|Y\(15),
	combout => \i7|D1_output_s[15]~feeder_combout\);

-- Location: FF_X46_Y20_N9
\i7|D1_output_s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i7|D1_output_s[15]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(15));

-- Location: LCCOMB_X46_Y21_N0
\i23|LessThan1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~1_cout\ = CARRY((\i7|D1_output_s\(0) & !\i7|D2_output_s\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(0),
	datab => \i7|D2_output_s\(0),
	datad => VCC,
	cout => \i23|LessThan1~1_cout\);

-- Location: LCCOMB_X46_Y21_N2
\i23|LessThan1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~3_cout\ = CARRY((\i7|D1_output_s\(1) & (\i7|D2_output_s\(1) & !\i23|LessThan1~1_cout\)) # (!\i7|D1_output_s\(1) & ((\i7|D2_output_s\(1)) # (!\i23|LessThan1~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(1),
	datab => \i7|D2_output_s\(1),
	datad => VCC,
	cin => \i23|LessThan1~1_cout\,
	cout => \i23|LessThan1~3_cout\);

-- Location: LCCOMB_X46_Y21_N4
\i23|LessThan1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~5_cout\ = CARRY((\i7|D2_output_s\(2) & (\i7|D1_output_s\(2) & !\i23|LessThan1~3_cout\)) # (!\i7|D2_output_s\(2) & ((\i7|D1_output_s\(2)) # (!\i23|LessThan1~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(2),
	datab => \i7|D1_output_s\(2),
	datad => VCC,
	cin => \i23|LessThan1~3_cout\,
	cout => \i23|LessThan1~5_cout\);

-- Location: LCCOMB_X46_Y21_N6
\i23|LessThan1~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~7_cout\ = CARRY((\i7|D1_output_s\(3) & (\i7|D2_output_s\(3) & !\i23|LessThan1~5_cout\)) # (!\i7|D1_output_s\(3) & ((\i7|D2_output_s\(3)) # (!\i23|LessThan1~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(3),
	datab => \i7|D2_output_s\(3),
	datad => VCC,
	cin => \i23|LessThan1~5_cout\,
	cout => \i23|LessThan1~7_cout\);

-- Location: LCCOMB_X46_Y21_N8
\i23|LessThan1~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~9_cout\ = CARRY((\i7|D1_output_s\(4) & ((!\i23|LessThan1~7_cout\) # (!\i7|D2_output_s\(4)))) # (!\i7|D1_output_s\(4) & (!\i7|D2_output_s\(4) & !\i23|LessThan1~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(4),
	datab => \i7|D2_output_s\(4),
	datad => VCC,
	cin => \i23|LessThan1~7_cout\,
	cout => \i23|LessThan1~9_cout\);

-- Location: LCCOMB_X46_Y21_N10
\i23|LessThan1~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~11_cout\ = CARRY((\i7|D2_output_s\(5) & ((!\i23|LessThan1~9_cout\) # (!\i7|D1_output_s\(5)))) # (!\i7|D2_output_s\(5) & (!\i7|D1_output_s\(5) & !\i23|LessThan1~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(5),
	datab => \i7|D1_output_s\(5),
	datad => VCC,
	cin => \i23|LessThan1~9_cout\,
	cout => \i23|LessThan1~11_cout\);

-- Location: LCCOMB_X46_Y21_N12
\i23|LessThan1~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~13_cout\ = CARRY((\i7|D2_output_s\(6) & (\i7|D1_output_s\(6) & !\i23|LessThan1~11_cout\)) # (!\i7|D2_output_s\(6) & ((\i7|D1_output_s\(6)) # (!\i23|LessThan1~11_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(6),
	datab => \i7|D1_output_s\(6),
	datad => VCC,
	cin => \i23|LessThan1~11_cout\,
	cout => \i23|LessThan1~13_cout\);

-- Location: LCCOMB_X46_Y21_N14
\i23|LessThan1~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~15_cout\ = CARRY((\i7|D1_output_s\(7) & (\i7|D2_output_s\(7) & !\i23|LessThan1~13_cout\)) # (!\i7|D1_output_s\(7) & ((\i7|D2_output_s\(7)) # (!\i23|LessThan1~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(7),
	datab => \i7|D2_output_s\(7),
	datad => VCC,
	cin => \i23|LessThan1~13_cout\,
	cout => \i23|LessThan1~15_cout\);

-- Location: LCCOMB_X46_Y21_N16
\i23|LessThan1~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~17_cout\ = CARRY((\i7|D1_output_s\(8) & ((!\i23|LessThan1~15_cout\) # (!\i7|D2_output_s\(8)))) # (!\i7|D1_output_s\(8) & (!\i7|D2_output_s\(8) & !\i23|LessThan1~15_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(8),
	datab => \i7|D2_output_s\(8),
	datad => VCC,
	cin => \i23|LessThan1~15_cout\,
	cout => \i23|LessThan1~17_cout\);

-- Location: LCCOMB_X46_Y21_N18
\i23|LessThan1~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~19_cout\ = CARRY((\i7|D2_output_s\(9) & ((!\i23|LessThan1~17_cout\) # (!\i7|D1_output_s\(9)))) # (!\i7|D2_output_s\(9) & (!\i7|D1_output_s\(9) & !\i23|LessThan1~17_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(9),
	datab => \i7|D1_output_s\(9),
	datad => VCC,
	cin => \i23|LessThan1~17_cout\,
	cout => \i23|LessThan1~19_cout\);

-- Location: LCCOMB_X46_Y21_N20
\i23|LessThan1~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~21_cout\ = CARRY((\i7|D2_output_s\(10) & (\i7|D1_output_s\(10) & !\i23|LessThan1~19_cout\)) # (!\i7|D2_output_s\(10) & ((\i7|D1_output_s\(10)) # (!\i23|LessThan1~19_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(10),
	datab => \i7|D1_output_s\(10),
	datad => VCC,
	cin => \i23|LessThan1~19_cout\,
	cout => \i23|LessThan1~21_cout\);

-- Location: LCCOMB_X46_Y21_N22
\i23|LessThan1~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~23_cout\ = CARRY((\i7|D2_output_s\(11) & ((!\i23|LessThan1~21_cout\) # (!\i7|D1_output_s\(11)))) # (!\i7|D2_output_s\(11) & (!\i7|D1_output_s\(11) & !\i23|LessThan1~21_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(11),
	datab => \i7|D1_output_s\(11),
	datad => VCC,
	cin => \i23|LessThan1~21_cout\,
	cout => \i23|LessThan1~23_cout\);

-- Location: LCCOMB_X46_Y21_N24
\i23|LessThan1~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~25_cout\ = CARRY((\i7|D2_output_s\(12) & (\i7|D1_output_s\(12) & !\i23|LessThan1~23_cout\)) # (!\i7|D2_output_s\(12) & ((\i7|D1_output_s\(12)) # (!\i23|LessThan1~23_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(12),
	datab => \i7|D1_output_s\(12),
	datad => VCC,
	cin => \i23|LessThan1~23_cout\,
	cout => \i23|LessThan1~25_cout\);

-- Location: LCCOMB_X46_Y21_N26
\i23|LessThan1~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~27_cout\ = CARRY((\i7|D2_output_s\(13) & ((!\i23|LessThan1~25_cout\) # (!\i7|D1_output_s\(13)))) # (!\i7|D2_output_s\(13) & (!\i7|D1_output_s\(13) & !\i23|LessThan1~25_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(13),
	datab => \i7|D1_output_s\(13),
	datad => VCC,
	cin => \i23|LessThan1~25_cout\,
	cout => \i23|LessThan1~27_cout\);

-- Location: LCCOMB_X46_Y21_N28
\i23|LessThan1~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~29_cout\ = CARRY((\i7|D1_output_s\(14) & ((!\i23|LessThan1~27_cout\) # (!\i7|D2_output_s\(14)))) # (!\i7|D1_output_s\(14) & (!\i7|D2_output_s\(14) & !\i23|LessThan1~27_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(14),
	datab => \i7|D2_output_s\(14),
	datad => VCC,
	cin => \i23|LessThan1~27_cout\,
	cout => \i23|LessThan1~29_cout\);

-- Location: LCCOMB_X46_Y21_N30
\i23|LessThan1~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan1~30_combout\ = (\i7|D1_output_s\(15) & ((\i23|LessThan1~29_cout\) # (!\i7|D2_output_s\(15)))) # (!\i7|D1_output_s\(15) & (\i23|LessThan1~29_cout\ & !\i7|D2_output_s\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i7|D1_output_s\(15),
	datad => \i7|D2_output_s\(15),
	cin => \i23|LessThan1~29_cout\,
	combout => \i23|LessThan1~30_combout\);

-- Location: LCCOMB_X47_Y21_N0
\i23|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~1_cout\ = CARRY((!\i7|D1_output_s\(0) & \i7|D2_output_s\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(0),
	datab => \i7|D2_output_s\(0),
	datad => VCC,
	cout => \i23|LessThan0~1_cout\);

-- Location: LCCOMB_X47_Y21_N2
\i23|LessThan0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~3_cout\ = CARRY((\i7|D1_output_s\(1) & ((!\i23|LessThan0~1_cout\) # (!\i7|D2_output_s\(1)))) # (!\i7|D1_output_s\(1) & (!\i7|D2_output_s\(1) & !\i23|LessThan0~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(1),
	datab => \i7|D2_output_s\(1),
	datad => VCC,
	cin => \i23|LessThan0~1_cout\,
	cout => \i23|LessThan0~3_cout\);

-- Location: LCCOMB_X47_Y21_N4
\i23|LessThan0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~5_cout\ = CARRY((\i7|D2_output_s\(2) & ((!\i23|LessThan0~3_cout\) # (!\i7|D1_output_s\(2)))) # (!\i7|D2_output_s\(2) & (!\i7|D1_output_s\(2) & !\i23|LessThan0~3_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(2),
	datab => \i7|D1_output_s\(2),
	datad => VCC,
	cin => \i23|LessThan0~3_cout\,
	cout => \i23|LessThan0~5_cout\);

-- Location: LCCOMB_X47_Y21_N6
\i23|LessThan0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~7_cout\ = CARRY((\i7|D1_output_s\(3) & ((!\i23|LessThan0~5_cout\) # (!\i7|D2_output_s\(3)))) # (!\i7|D1_output_s\(3) & (!\i7|D2_output_s\(3) & !\i23|LessThan0~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(3),
	datab => \i7|D2_output_s\(3),
	datad => VCC,
	cin => \i23|LessThan0~5_cout\,
	cout => \i23|LessThan0~7_cout\);

-- Location: LCCOMB_X47_Y21_N8
\i23|LessThan0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~9_cout\ = CARRY((\i7|D1_output_s\(4) & (\i7|D2_output_s\(4) & !\i23|LessThan0~7_cout\)) # (!\i7|D1_output_s\(4) & ((\i7|D2_output_s\(4)) # (!\i23|LessThan0~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(4),
	datab => \i7|D2_output_s\(4),
	datad => VCC,
	cin => \i23|LessThan0~7_cout\,
	cout => \i23|LessThan0~9_cout\);

-- Location: LCCOMB_X47_Y21_N10
\i23|LessThan0~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~11_cout\ = CARRY((\i7|D1_output_s\(5) & ((!\i23|LessThan0~9_cout\) # (!\i7|D2_output_s\(5)))) # (!\i7|D1_output_s\(5) & (!\i7|D2_output_s\(5) & !\i23|LessThan0~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(5),
	datab => \i7|D2_output_s\(5),
	datad => VCC,
	cin => \i23|LessThan0~9_cout\,
	cout => \i23|LessThan0~11_cout\);

-- Location: LCCOMB_X47_Y21_N12
\i23|LessThan0~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~13_cout\ = CARRY((\i7|D1_output_s\(6) & (\i7|D2_output_s\(6) & !\i23|LessThan0~11_cout\)) # (!\i7|D1_output_s\(6) & ((\i7|D2_output_s\(6)) # (!\i23|LessThan0~11_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(6),
	datab => \i7|D2_output_s\(6),
	datad => VCC,
	cin => \i23|LessThan0~11_cout\,
	cout => \i23|LessThan0~13_cout\);

-- Location: LCCOMB_X47_Y21_N14
\i23|LessThan0~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~15_cout\ = CARRY((\i7|D2_output_s\(7) & (\i7|D1_output_s\(7) & !\i23|LessThan0~13_cout\)) # (!\i7|D2_output_s\(7) & ((\i7|D1_output_s\(7)) # (!\i23|LessThan0~13_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(7),
	datab => \i7|D1_output_s\(7),
	datad => VCC,
	cin => \i23|LessThan0~13_cout\,
	cout => \i23|LessThan0~15_cout\);

-- Location: LCCOMB_X47_Y21_N16
\i23|LessThan0~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~17_cout\ = CARRY((\i7|D1_output_s\(8) & (\i7|D2_output_s\(8) & !\i23|LessThan0~15_cout\)) # (!\i7|D1_output_s\(8) & ((\i7|D2_output_s\(8)) # (!\i23|LessThan0~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(8),
	datab => \i7|D2_output_s\(8),
	datad => VCC,
	cin => \i23|LessThan0~15_cout\,
	cout => \i23|LessThan0~17_cout\);

-- Location: LCCOMB_X47_Y21_N18
\i23|LessThan0~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~19_cout\ = CARRY((\i7|D1_output_s\(9) & ((!\i23|LessThan0~17_cout\) # (!\i7|D2_output_s\(9)))) # (!\i7|D1_output_s\(9) & (!\i7|D2_output_s\(9) & !\i23|LessThan0~17_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(9),
	datab => \i7|D2_output_s\(9),
	datad => VCC,
	cin => \i23|LessThan0~17_cout\,
	cout => \i23|LessThan0~19_cout\);

-- Location: LCCOMB_X47_Y21_N20
\i23|LessThan0~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~21_cout\ = CARRY((\i7|D2_output_s\(10) & ((!\i23|LessThan0~19_cout\) # (!\i7|D1_output_s\(10)))) # (!\i7|D2_output_s\(10) & (!\i7|D1_output_s\(10) & !\i23|LessThan0~19_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(10),
	datab => \i7|D1_output_s\(10),
	datad => VCC,
	cin => \i23|LessThan0~19_cout\,
	cout => \i23|LessThan0~21_cout\);

-- Location: LCCOMB_X47_Y21_N22
\i23|LessThan0~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~23_cout\ = CARRY((\i7|D2_output_s\(11) & (\i7|D1_output_s\(11) & !\i23|LessThan0~21_cout\)) # (!\i7|D2_output_s\(11) & ((\i7|D1_output_s\(11)) # (!\i23|LessThan0~21_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(11),
	datab => \i7|D1_output_s\(11),
	datad => VCC,
	cin => \i23|LessThan0~21_cout\,
	cout => \i23|LessThan0~23_cout\);

-- Location: LCCOMB_X47_Y21_N24
\i23|LessThan0~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~25_cout\ = CARRY((\i7|D2_output_s\(12) & ((!\i23|LessThan0~23_cout\) # (!\i7|D1_output_s\(12)))) # (!\i7|D2_output_s\(12) & (!\i7|D1_output_s\(12) & !\i23|LessThan0~23_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(12),
	datab => \i7|D1_output_s\(12),
	datad => VCC,
	cin => \i23|LessThan0~23_cout\,
	cout => \i23|LessThan0~25_cout\);

-- Location: LCCOMB_X47_Y21_N26
\i23|LessThan0~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~27_cout\ = CARRY((\i7|D2_output_s\(13) & (\i7|D1_output_s\(13) & !\i23|LessThan0~25_cout\)) # (!\i7|D2_output_s\(13) & ((\i7|D1_output_s\(13)) # (!\i23|LessThan0~25_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(13),
	datab => \i7|D1_output_s\(13),
	datad => VCC,
	cin => \i23|LessThan0~25_cout\,
	cout => \i23|LessThan0~27_cout\);

-- Location: LCCOMB_X47_Y21_N28
\i23|LessThan0~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~29_cout\ = CARRY((\i7|D2_output_s\(14) & ((!\i23|LessThan0~27_cout\) # (!\i7|D1_output_s\(14)))) # (!\i7|D2_output_s\(14) & (!\i7|D1_output_s\(14) & !\i23|LessThan0~27_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(14),
	datab => \i7|D1_output_s\(14),
	datad => VCC,
	cin => \i23|LessThan0~27_cout\,
	cout => \i23|LessThan0~29_cout\);

-- Location: LCCOMB_X47_Y21_N30
\i23|LessThan0~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|LessThan0~30_combout\ = (\i7|D2_output_s\(15) & ((\i23|LessThan0~29_cout\) # (!\i7|D1_output_s\(15)))) # (!\i7|D2_output_s\(15) & (\i23|LessThan0~29_cout\ & !\i7|D1_output_s\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i7|D2_output_s\(15),
	datad => \i7|D1_output_s\(15),
	cin => \i23|LessThan0~29_cout\,
	combout => \i23|LessThan0~30_combout\);

-- Location: LCCOMB_X49_Y20_N12
\i23|outp[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|outp[0]~0_combout\ = (\i23|LessThan1~30_combout\) # (\i23|LessThan0~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i23|LessThan1~30_combout\,
	datad => \i23|LessThan0~30_combout\,
	combout => \i23|outp[0]~0_combout\);

-- Location: LCCOMB_X45_Y21_N10
\i23|Equal0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~6_combout\ = (\i7|D1_output_s\(11) & (\i7|D2_output_s\(11) & (\i7|D2_output_s\(10) $ (!\i7|D1_output_s\(10))))) # (!\i7|D1_output_s\(11) & (!\i7|D2_output_s\(11) & (\i7|D2_output_s\(10) $ (!\i7|D1_output_s\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(11),
	datab => \i7|D2_output_s\(10),
	datac => \i7|D2_output_s\(11),
	datad => \i7|D1_output_s\(10),
	combout => \i23|Equal0~6_combout\);

-- Location: LCCOMB_X44_Y20_N4
\i23|Equal0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~8_combout\ = \i7|D1_output_s\(12) $ (\i7|D2_output_s\(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i7|D1_output_s\(12),
	datad => \i7|D2_output_s\(12),
	combout => \i23|Equal0~8_combout\);

-- Location: LCCOMB_X44_Y19_N24
\i23|Equal0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~7_combout\ = (\i7|D2_output_s\(15) & (\i7|D1_output_s\(15) & (\i7|D2_output_s\(14) $ (!\i7|D1_output_s\(14))))) # (!\i7|D2_output_s\(15) & (!\i7|D1_output_s\(15) & (\i7|D2_output_s\(14) $ (!\i7|D1_output_s\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(15),
	datab => \i7|D2_output_s\(14),
	datac => \i7|D1_output_s\(14),
	datad => \i7|D1_output_s\(15),
	combout => \i23|Equal0~7_combout\);

-- Location: LCCOMB_X44_Y20_N20
\i23|Equal0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~9_combout\ = (!\i23|Equal0~8_combout\ & (\i23|Equal0~7_combout\ & (\i7|D2_output_s\(13) $ (!\i7|D1_output_s\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(13),
	datab => \i7|D1_output_s\(13),
	datac => \i23|Equal0~8_combout\,
	datad => \i23|Equal0~7_combout\,
	combout => \i23|Equal0~9_combout\);

-- Location: LCCOMB_X45_Y19_N30
\i23|Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~5_combout\ = (\i7|D1_output_s\(9) & (\i7|D2_output_s\(9) & (\i7|D2_output_s\(8) $ (!\i7|D1_output_s\(8))))) # (!\i7|D1_output_s\(9) & (!\i7|D2_output_s\(9) & (\i7|D2_output_s\(8) $ (!\i7|D1_output_s\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(9),
	datab => \i7|D2_output_s\(8),
	datac => \i7|D1_output_s\(8),
	datad => \i7|D2_output_s\(9),
	combout => \i23|Equal0~5_combout\);

-- Location: LCCOMB_X46_Y20_N24
\i23|Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~2_combout\ = (\i7|D1_output_s\(5) & (\i7|D2_output_s\(5) & (\i7|D2_output_s\(4) $ (!\i7|D1_output_s\(4))))) # (!\i7|D1_output_s\(5) & (!\i7|D2_output_s\(5) & (\i7|D2_output_s\(4) $ (!\i7|D1_output_s\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(5),
	datab => \i7|D2_output_s\(4),
	datac => \i7|D2_output_s\(5),
	datad => \i7|D1_output_s\(4),
	combout => \i23|Equal0~2_combout\);

-- Location: LCCOMB_X45_Y20_N0
\i23|Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~3_combout\ = (\i7|D2_output_s\(6) & (\i7|D1_output_s\(6) & (\i7|D2_output_s\(7) $ (!\i7|D1_output_s\(7))))) # (!\i7|D2_output_s\(6) & (!\i7|D1_output_s\(6) & (\i7|D2_output_s\(7) $ (!\i7|D1_output_s\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(6),
	datab => \i7|D2_output_s\(7),
	datac => \i7|D1_output_s\(7),
	datad => \i7|D1_output_s\(6),
	combout => \i23|Equal0~3_combout\);

-- Location: LCCOMB_X48_Y20_N26
\i23|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~0_combout\ = (\i7|D2_output_s\(1) & (\i7|D1_output_s\(1) & (\i7|D1_output_s\(0) $ (!\i7|D2_output_s\(0))))) # (!\i7|D2_output_s\(1) & (!\i7|D1_output_s\(1) & (\i7|D1_output_s\(0) $ (!\i7|D2_output_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D2_output_s\(1),
	datab => \i7|D1_output_s\(1),
	datac => \i7|D1_output_s\(0),
	datad => \i7|D2_output_s\(0),
	combout => \i23|Equal0~0_combout\);

-- Location: LCCOMB_X49_Y20_N20
\i23|Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~1_combout\ = (\i7|D1_output_s\(2) & (\i7|D2_output_s\(2) & (\i7|D2_output_s\(3) $ (!\i7|D1_output_s\(3))))) # (!\i7|D1_output_s\(2) & (!\i7|D2_output_s\(2) & (\i7|D2_output_s\(3) $ (!\i7|D1_output_s\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(2),
	datab => \i7|D2_output_s\(2),
	datac => \i7|D2_output_s\(3),
	datad => \i7|D1_output_s\(3),
	combout => \i23|Equal0~1_combout\);

-- Location: LCCOMB_X49_Y20_N18
\i23|Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~4_combout\ = (\i23|Equal0~2_combout\ & (\i23|Equal0~3_combout\ & (\i23|Equal0~0_combout\ & \i23|Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Equal0~2_combout\,
	datab => \i23|Equal0~3_combout\,
	datac => \i23|Equal0~0_combout\,
	datad => \i23|Equal0~1_combout\,
	combout => \i23|Equal0~4_combout\);

-- Location: LCCOMB_X49_Y20_N0
\i23|Equal0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Equal0~10_combout\ = (\i23|Equal0~6_combout\ & (\i23|Equal0~9_combout\ & (\i23|Equal0~5_combout\ & \i23|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Equal0~6_combout\,
	datab => \i23|Equal0~9_combout\,
	datac => \i23|Equal0~5_combout\,
	datad => \i23|Equal0~4_combout\,
	combout => \i23|Equal0~10_combout\);

-- Location: LCCOMB_X49_Y20_N14
\i23|comb~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|comb~0_combout\ = (\i23|LessThan0~30_combout\) # (\i23|Equal0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|LessThan0~30_combout\,
	datad => \i23|Equal0~10_combout\,
	combout => \i23|comb~0_combout\);

-- Location: LCCOMB_X49_Y20_N10
\i23|outp[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|outp\(1) = (!\i23|comb~0_combout\ & ((\i23|outp[0]~0_combout\) # (\i23|outp\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|outp[0]~0_combout\,
	datac => \i23|comb~0_combout\,
	datad => \i23|outp\(1),
	combout => \i23|outp\(1));

-- Location: LCCOMB_X49_Y20_N16
\i23|outp[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|outp\(0) = (!\i23|Equal0~10_combout\ & ((\i23|outp[0]~0_combout\) # (\i23|outp\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|outp[0]~0_combout\,
	datab => \i23|Equal0~10_combout\,
	datad => \i23|outp\(0),
	combout => \i23|outp\(0));

-- Location: LCCOMB_X49_Y18_N18
\i23|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Mux2~0_combout\ = (\i23|outp\(1) & (((!\i7|opcode_s\(1))) # (!\i7|opcode_s\(0)))) # (!\i23|outp\(1) & (!\i7|opcode_s\(1) & (\i7|opcode_s\(0) $ (\i23|outp\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(0),
	datab => \i23|outp\(1),
	datac => \i23|outp\(0),
	datad => \i7|opcode_s\(1),
	combout => \i23|Mux2~0_combout\);

-- Location: LCCOMB_X49_Y18_N24
\i23|Mux2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Mux2~1_combout\ = (\i7|opcode_s\(3) & (\i23|Mux2~0_combout\ & !\i7|opcode_s\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i7|opcode_s\(3),
	datac => \i23|Mux2~0_combout\,
	datad => \i7|opcode_s\(2),
	combout => \i23|Mux2~1_combout\);

-- Location: LCCOMB_X49_Y18_N16
\i32|Add0~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~18_combout\ = (\i33|Y[15]~0_combout\ & ((\i23|Mux2~1_combout\) # ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\)))) # (!\i33|Y[15]~0_combout\ & (((\i6|R1|F7|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux2~1_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a15\,
	datac => \i33|Y[15]~0_combout\,
	datad => \i6|R1|F7|F1|B~q\,
	combout => \i32|Add0~18_combout\);

-- Location: LCCOMB_X47_Y19_N28
\i6|R1|F7|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F7|F1|B~feeder_combout\ = \i6|R1|F7|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F7|F1|B~1_combout\,
	combout => \i6|R1|F7|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N29
\i6|R1|F7|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F7|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(6),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F7|F1|B~q\);

-- Location: LCCOMB_X49_Y18_N30
\i32|Add0~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~15_combout\ = ((\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(5)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a4\))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a4\,
	datab => \i7|D1_output_s\(5),
	datac => \i23|Mux0~0_combout\,
	datad => \i33|Y[15]~0_combout\,
	combout => \i32|Add0~15_combout\);

-- Location: LCCOMB_X47_Y19_N10
\i6|R1|F6|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F6|F1|B~feeder_combout\ = \i6|R1|F6|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R1|F6|F1|B~1_combout\,
	combout => \i6|R1|F6|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N11
\i6|R1|F6|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F6|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(5),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F6|F1|B~q\);

-- Location: LCCOMB_X49_Y19_N16
\i32|Add0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~4_combout\ = ((\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(4)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a3\))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux0~0_combout\,
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a3\,
	datac => \i7|D1_output_s\(4),
	datad => \i33|Y[15]~0_combout\,
	combout => \i32|Add0~4_combout\);

-- Location: LCCOMB_X47_Y19_N14
\i6|R1|F5|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F5|F1|B~feeder_combout\ = \i6|R1|F5|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R1|F5|F1|B~1_combout\,
	combout => \i6|R1|F5|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N15
\i6|R1|F5|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F5|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(4),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F5|F1|B~q\);

-- Location: LCCOMB_X49_Y19_N12
\i32|Add0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~10_combout\ = ((\i23|Mux0~0_combout\ & ((\i7|D1_output_s\(1)))) # (!\i23|Mux0~0_combout\ & (\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0~portbdataout\))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a0~portbdataout\,
	datab => \i23|Mux0~0_combout\,
	datac => \i7|D1_output_s\(1),
	datad => \i33|Y[15]~0_combout\,
	combout => \i32|Add0~10_combout\);

-- Location: LCCOMB_X49_Y17_N10
\i6|R1|F2|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F2|F1|B~feeder_combout\ = \i6|R1|F2|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F2|F1|B~1_combout\,
	combout => \i6|R1|F2|F1|B~feeder_combout\);

-- Location: FF_X49_Y17_N11
\i6|R1|F2|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R1|F2|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(1),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F2|F1|B~q\);

-- Location: LCCOMB_X52_Y18_N8
\i1|Mux13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux13~0_combout\ = (\i6|R1|F1|F1|B~q\ & ((\i6|R1|F4|F1|B~q\) # ((\i6|R1|F3|F1|B~q\ & \i6|R1|F2|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F4|F1|B~q\,
	datab => \i6|R1|F1|F1|B~q\,
	datac => \i6|R1|F3|F1|B~q\,
	datad => \i6|R1|F2|F1|B~q\,
	combout => \i1|Mux13~0_combout\);

-- Location: LCCOMB_X52_Y18_N10
\i1|mem_out[13]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[13]~53_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux13~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[13]~53_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[13]~53_combout\,
	datac => \i1|Mux13~0_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[13]~53_combout\);

-- Location: LCCOMB_X52_Y18_N20
\i1|mem_out[13]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[13]~54_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux13~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[13]~53_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|Mux13~0_combout\,
	datac => \i1|LessThan0~3_combout\,
	datad => \i1|mem_out[13]~53_combout\,
	combout => \i1|mem_out[13]~54_combout\);

-- Location: FF_X52_Y18_N21
\i3|inss[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[13]~54_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(13));

-- Location: FF_X49_Y18_N27
\i5|opcode_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i3|inss\(13),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|opcode_s\(1));

-- Location: LCCOMB_X46_Y18_N0
\i7|opcode_s[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i7|opcode_s[1]~feeder_combout\ = \i5|opcode_s\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i5|opcode_s\(1),
	combout => \i7|opcode_s[1]~feeder_combout\);

-- Location: FF_X46_Y18_N1
\i7|opcode_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i7|opcode_s[1]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|opcode_s\(1));

-- Location: LCCOMB_X49_Y18_N4
\i23|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i23|Mux0~0_combout\ = (\i7|opcode_s\(1) & (\i7|opcode_s\(3) & (\i7|opcode_s\(0) & \i7|opcode_s\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|opcode_s\(1),
	datab => \i7|opcode_s\(3),
	datac => \i7|opcode_s\(0),
	datad => \i7|opcode_s\(2),
	combout => \i23|Mux0~0_combout\);

-- Location: LCCOMB_X49_Y18_N12
\i32|Add0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~6_combout\ = ((\i23|Mux0~0_combout\ & (\i7|D1_output_s\(3))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a2\)))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i23|Mux0~0_combout\,
	datab => \i7|D1_output_s\(3),
	datac => \i33|Y[15]~0_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a2\,
	combout => \i32|Add0~6_combout\);

-- Location: LCCOMB_X49_Y17_N0
\i6|R1|F4|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F4|F1|B~feeder_combout\ = \i6|R1|F4|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R1|F4|F1|B~1_combout\,
	combout => \i6|R1|F4|F1|B~feeder_combout\);

-- Location: FF_X49_Y17_N1
\i6|R1|F4|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R1|F4|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(3),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F4|F1|B~q\);

-- Location: LCCOMB_X49_Y17_N12
\i1|Mux12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux12~0_combout\ = (\i6|R1|F4|F1|B~q\ & (((!\i6|R1|F1|F1|B~q\)))) # (!\i6|R1|F4|F1|B~q\ & (\i6|R1|F3|F1|B~q\ & ((!\i6|R1|F1|F1|B~q\) # (!\i6|R1|F2|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F4|F1|B~q\,
	datab => \i6|R1|F2|F1|B~q\,
	datac => \i6|R1|F3|F1|B~q\,
	datad => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux12~0_combout\);

-- Location: LCCOMB_X49_Y17_N2
\i1|mem_out[12]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[12]~49_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|Mux12~0_combout\)) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|mem_out[12]~49_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|Mux12~0_combout\,
	datab => \i1|mem_out[12]~49_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[12]~49_combout\);

-- Location: LCCOMB_X51_Y17_N26
\i1|mem_out[12]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[12]~50_combout\ = (\i1|LessThan0~3_combout\ & ((\i1|Mux12~0_combout\))) # (!\i1|LessThan0~3_combout\ & (\i1|mem_out[12]~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|LessThan0~3_combout\,
	datac => \i1|mem_out[12]~49_combout\,
	datad => \i1|Mux12~0_combout\,
	combout => \i1|mem_out[12]~50_combout\);

-- Location: LCCOMB_X53_Y19_N30
\i2|sel[15]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[15]~6_combout\ = ((\i1|mem_out[12]~50_combout\ & (\i1|mem_out[14]~58_combout\ & \i1|mem_out[15]~62_combout\))) # (!\i1|mem_out[13]~54_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[14]~58_combout\,
	datac => \i1|mem_out[13]~54_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|sel[15]~6_combout\);

-- Location: LCCOMB_X53_Y19_N0
\i2|sel[10]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel[10]~7_combout\ = (\i1|mem_out[13]~54_combout\ & ((\i1|mem_out[14]~58_combout\) # ((!\i1|mem_out[12]~50_combout\ & \i2|sel[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[12]~50_combout\,
	datab => \i1|mem_out[14]~58_combout\,
	datac => \i1|mem_out[13]~54_combout\,
	datad => \i2|sel[4]~4_combout\,
	combout => \i2|sel[10]~7_combout\);

-- Location: LCCOMB_X53_Y19_N24
\i2|comb~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~9_combout\ = (\i2|sel[15]~6_combout\ & ((\i2|sel[10]~7_combout\) # ((\i1|mem_out[15]~62_combout\)))) # (!\i2|sel[15]~6_combout\ & (\i2|sel[11]~5_combout\ & ((\i2|sel[10]~7_combout\) # (\i1|mem_out[15]~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[15]~6_combout\,
	datab => \i2|sel[10]~7_combout\,
	datac => \i2|sel[11]~5_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|comb~9_combout\);

-- Location: LCCOMB_X53_Y19_N22
\i2|comb~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|comb~8_combout\ = (!\i2|sel[10]~7_combout\ & (!\i1|mem_out[15]~62_combout\ & ((\i2|sel[15]~6_combout\) # (\i2|sel[11]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i2|sel[15]~6_combout\,
	datab => \i2|sel[10]~7_combout\,
	datac => \i2|sel[11]~5_combout\,
	datad => \i1|mem_out[15]~62_combout\,
	combout => \i2|comb~8_combout\);

-- Location: LCCOMB_X53_Y19_N2
\i2|sel[10]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i2|sel\(10) = (!\i2|comb~8_combout\ & ((\i2|comb~9_combout\) # (\i2|sel\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|comb~9_combout\,
	datac => \i2|comb~8_combout\,
	datad => \i2|sel\(10),
	combout => \i2|sel\(10));

-- Location: LCCOMB_X49_Y18_N28
\i32|Add0~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~12_combout\ = (\i23|Mux2~1_combout\) # ((!\i2|sel\(10) & !\i30|output~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i2|sel\(10),
	datac => \i23|Mux2~1_combout\,
	datad => \i30|output~1_combout\,
	combout => \i32|Add0~12_combout\);

-- Location: LCCOMB_X51_Y17_N20
\i6|R1|F1|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F1|F1|B~feeder_combout\ = \i6|R1|F1|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F1|F1|B~1_combout\,
	combout => \i6|R1|F1|F1|B~feeder_combout\);

-- Location: FF_X51_Y17_N21
\i6|R1|F1|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R1|F1|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(0),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F1|F1|B~q\);

-- Location: LCCOMB_X48_Y17_N22
\i1|Mux14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux14~0_combout\ = (\i6|R1|F1|F1|B~q\ & ((\i6|R1|F4|F1|B~q\) # (\i6|R1|F2|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F1|F1|B~q\,
	datab => \i6|R1|F4|F1|B~q\,
	datac => \i6|R1|F2|F1|B~q\,
	combout => \i1|Mux14~0_combout\);

-- Location: LCCOMB_X48_Y17_N26
\i1|mem_out[14]~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[14]~57_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|Mux14~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[14]~57_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[14]~57_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|Mux14~0_combout\,
	combout => \i1|mem_out[14]~57_combout\);

-- Location: LCCOMB_X48_Y17_N16
\i1|mem_out[14]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[14]~58_combout\ = (\i1|LessThan0~3_combout\ & ((\i1|Mux14~0_combout\))) # (!\i1|LessThan0~3_combout\ & (\i1|mem_out[14]~57_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[14]~57_combout\,
	datab => \i1|Mux14~0_combout\,
	datac => \i1|LessThan0~3_combout\,
	combout => \i1|mem_out[14]~58_combout\);

-- Location: FF_X48_Y17_N17
\i3|inss[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[14]~58_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(14));

-- Location: LCCOMB_X48_Y17_N18
\i5|opcode_s[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i5|opcode_s[2]~feeder_combout\ = \i3|inss\(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|inss\(14),
	combout => \i5|opcode_s[2]~feeder_combout\);

-- Location: FF_X48_Y17_N19
\i5|opcode_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i5|opcode_s[2]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|opcode_s\(2));

-- Location: FF_X48_Y19_N5
\i7|opcode_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i5|opcode_s\(2),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|opcode_s\(2));

-- Location: FF_X48_Y18_N23
\i15|opcode_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i7|opcode_s\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|opcode_s\(2));

-- Location: LCCOMB_X48_Y18_N8
\i95|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i95|Equal0~0_combout\ = ((\i15|opcode_s\(1)) # ((\i15|opcode_s\(0)) # (\i15|opcode_s\(3)))) # (!\i15|opcode_s\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|opcode_s\(2),
	datab => \i15|opcode_s\(1),
	datac => \i15|opcode_s\(0),
	datad => \i15|opcode_s\(3),
	combout => \i95|Equal0~0_combout\);

-- Location: LCCOMB_X44_Y21_N20
\i13|Y[15]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i13|Y[15]~54_combout\ = (!\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\) # (\i13|Y[15]~53_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a26\,
	datac => \i13|Y[15]~53_combout\,
	datad => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a27\,
	combout => \i13|Y[15]~54_combout\);

-- Location: LCCOMB_X42_Y20_N30
\i14|Add3~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|Add3~30_combout\ = \i13|Y[15]~54_combout\ $ (\i14|Add3~29\ $ (\i12|Y[15]~66_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \i13|Y[15]~54_combout\,
	datad => \i12|Y[15]~66_combout\,
	cin => \i14|Add3~29\,
	combout => \i14|Add3~30_combout\);

-- Location: LCCOMB_X40_Y22_N12
\i14|func_op[17]~72\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~72_combout\ = (\i14|func_op[17]~46_combout\ & (!\i14|NotAnd_A_B~27_combout\ & ((\i14|func_op[17]~45_combout\)))) # (!\i14|func_op[17]~46_combout\ & (((\i14|Add0~30_combout\) # (!\i14|func_op[17]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|NotAnd_A_B~27_combout\,
	datab => \i14|func_op[17]~46_combout\,
	datac => \i14|Add0~30_combout\,
	datad => \i14|func_op[17]~45_combout\,
	combout => \i14|func_op[17]~72_combout\);

-- Location: LCCOMB_X40_Y22_N2
\i14|func_op[17]~73\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~73_combout\ = (\i14|func_op[17]~72_combout\ & ((\i14|Add1~30_combout\) # ((!\i14|func_op[4]~4_combout\)))) # (!\i14|func_op[17]~72_combout\ & (((\i14|func_op[4]~4_combout\ & \i14|Add2~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op[17]~72_combout\,
	datab => \i14|Add1~30_combout\,
	datac => \i14|func_op[4]~4_combout\,
	datad => \i14|Add2~30_combout\,
	combout => \i14|func_op[17]~73_combout\);

-- Location: LCCOMB_X40_Y22_N28
\i14|func_op[17]~74\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~74_combout\ = (\i14|func_op[17]~49_combout\ & (((\i13|Y[15]~54_combout\)) # (!\i12|Y[15]~66_combout\))) # (!\i14|func_op[17]~49_combout\ & (((\i14|func_op[17]~73_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i12|Y[15]~66_combout\,
	datab => \i13|Y[15]~54_combout\,
	datac => \i14|func_op[17]~73_combout\,
	datad => \i14|func_op[17]~49_combout\,
	combout => \i14|func_op[17]~74_combout\);

-- Location: LCCOMB_X44_Y21_N2
\i14|func_op[17]~75\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op[17]~75_combout\ = (\i14|func_op[4]~3_combout\ & (\i14|Add3~30_combout\)) # (!\i14|func_op[4]~3_combout\ & ((\i14|func_op[17]~74_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i14|Add3~30_combout\,
	datac => \i14|func_op[17]~74_combout\,
	datad => \i14|func_op[4]~3_combout\,
	combout => \i14|func_op[17]~75_combout\);

-- Location: LCCOMB_X44_Y21_N12
\i14|func_op[17]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i14|func_op\(17) = (GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & ((\i14|func_op[17]~75_combout\))) # (!GLOBAL(\i14|func_op[17]~12clkctrl_outclk\) & (\i14|func_op\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i14|func_op\(17),
	datac => \i14|func_op[17]~75_combout\,
	datad => \i14|func_op[17]~12clkctrl_outclk\,
	combout => \i14|func_op\(17));

-- Location: FF_X40_Y19_N11
\i15|ALU_output_s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	asdata => \i14|func_op\(17),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(15));

-- Location: LCCOMB_X40_Y19_N22
\i15|ALU_output_s[13]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i15|ALU_output_s[13]~feeder_combout\ = \i14|func_op\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i14|func_op\(15),
	combout => \i15|ALU_output_s[13]~feeder_combout\);

-- Location: FF_X40_Y19_N23
\i15|ALU_output_s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i15|ALU_output_s[13]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i15|ALU_output_s\(13));

-- Location: LCCOMB_X40_Y19_N30
\i16|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|LessThan0~2_combout\ = (!\i15|ALU_output_s\(15) & (!\i15|ALU_output_s\(13) & (!\i15|ALU_output_s\(14) & !\i15|ALU_output_s\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(15),
	datab => \i15|ALU_output_s\(13),
	datac => \i15|ALU_output_s\(14),
	datad => \i15|ALU_output_s\(12),
	combout => \i16|LessThan0~2_combout\);

-- Location: LCCOMB_X40_Y18_N6
\i16|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|LessThan0~0_combout\ = (!\i15|ALU_output_s\(7) & (!\i15|ALU_output_s\(6) & (!\i15|ALU_output_s\(5) & !\i15|ALU_output_s\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(7),
	datab => \i15|ALU_output_s\(6),
	datac => \i15|ALU_output_s\(5),
	datad => \i15|ALU_output_s\(4),
	combout => \i16|LessThan0~0_combout\);

-- Location: LCCOMB_X42_Y17_N0
\i16|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|LessThan0~1_combout\ = (!\i15|ALU_output_s\(8) & (!\i15|ALU_output_s\(11) & (!\i15|ALU_output_s\(9) & !\i15|ALU_output_s\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(8),
	datab => \i15|ALU_output_s\(11),
	datac => \i15|ALU_output_s\(9),
	datad => \i15|ALU_output_s\(10),
	combout => \i16|LessThan0~1_combout\);

-- Location: LCCOMB_X41_Y18_N14
\i16|LessThan0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|LessThan0~3_combout\ = (\i16|LessThan0~2_combout\ & (\i16|LessThan0~0_combout\ & \i16|LessThan0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~2_combout\,
	datac => \i16|LessThan0~0_combout\,
	datad => \i16|LessThan0~1_combout\,
	combout => \i16|LessThan0~3_combout\);

-- Location: LCCOMB_X41_Y17_N8
\i16|Mux13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|Mux13~0_combout\ = (!\i15|ALU_output_s\(1) & (!\i15|ALU_output_s\(3) & (\i15|ALU_output_s\(2) $ (\i15|ALU_output_s\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i15|ALU_output_s\(1),
	datab => \i15|ALU_output_s\(2),
	datac => \i15|ALU_output_s\(0),
	datad => \i15|ALU_output_s\(3),
	combout => \i16|Mux13~0_combout\);

-- Location: LCCOMB_X41_Y17_N6
\i16|mem_out[13]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[13]~53_combout\ = (GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & ((\i16|Mux13~0_combout\))) # (!GLOBAL(\i16|LessThan0~3clkctrl_outclk\) & (\i16|mem_out[13]~53_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i16|mem_out[13]~53_combout\,
	datac => \i16|LessThan0~3clkctrl_outclk\,
	datad => \i16|Mux13~0_combout\,
	combout => \i16|mem_out[13]~53_combout\);

-- Location: LCCOMB_X42_Y19_N12
\i16|mem_out[13]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i16|mem_out[13]~54_combout\ = (\i16|LessThan0~3_combout\ & (\i16|Mux13~0_combout\)) # (!\i16|LessThan0~3_combout\ & ((\i16|mem_out[13]~53_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|LessThan0~3_combout\,
	datac => \i16|Mux13~0_combout\,
	datad => \i16|mem_out[13]~53_combout\,
	combout => \i16|mem_out[13]~54_combout\);

-- Location: LCCOMB_X42_Y19_N26
\i17|Y[13]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i17|Y[13]~13_combout\ = (\i15|sel_lines_s\(11) & ((\i15|ALU_output_s\(13)))) # (!\i15|sel_lines_s\(11) & (\i16|mem_out[13]~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i16|mem_out[13]~54_combout\,
	datac => \i15|sel_lines_s\(11),
	datad => \i15|ALU_output_s\(13),
	combout => \i17|Y[13]~13_combout\);

-- Location: FF_X42_Y19_N1
\i18|mux_output_s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i17|Y[13]~13_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i18|mux_output_s\(13));

-- Location: LCCOMB_X45_Y20_N2
\i6|R8|F14|F1|B~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R8|F14|F1|B~0_combout\ = (!\Reset~input_o\ & \i18|mux_output_s\(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Reset~input_o\,
	datad => \i18|mux_output_s\(13),
	combout => \i6|R8|F14|F1|B~0_combout\);

-- Location: FF_X44_Y20_N11
\i6|R8|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|R8|F14|F1|B~0_combout\,
	sload => VCC,
	ena => \i6|generate_enf:7:and1|Y~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R8|F14|F1|B~q\);

-- Location: LCCOMB_X45_Y16_N28
\i6|mux1|Y[13]~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[13]~57_combout\ = (\i6|mux1|Y[10]~2_combout\ & (\i6|mux1|Y[10]~3_combout\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\ & ((\i6|R5|F14|F1|B~q\))) # (!\i6|mux1|Y[10]~3_combout\ & (\i6|R2|F14|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F14|F1|B~q\,
	datad => \i6|R5|F14|F1|B~q\,
	combout => \i6|mux1|Y[13]~57_combout\);

-- Location: LCCOMB_X45_Y16_N14
\i6|mux1|Y[13]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[13]~58_combout\ = (\i6|mux1|Y[13]~57_combout\ & (((\i6|R4|F14|F1|B~q\) # (!\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[13]~57_combout\ & (\i6|R6|F14|F1|B~q\ & ((\i6|mux1|Y[10]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R6|F14|F1|B~q\,
	datab => \i6|mux1|Y[13]~57_combout\,
	datac => \i6|R4|F14|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[13]~58_combout\);

-- Location: LCCOMB_X44_Y20_N0
\i6|mux1|Y[13]~59\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[13]~59_combout\ = (\i6|mux1|Y[10]~0_combout\ & (\i6|mux1|Y[10]~1_combout\)) # (!\i6|mux1|Y[10]~0_combout\ & ((\i6|mux1|Y[10]~1_combout\ & (\i6|R3|F14|F1|B~q\)) # (!\i6|mux1|Y[10]~1_combout\ & ((\i6|mux1|Y[13]~58_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~0_combout\,
	datab => \i6|mux1|Y[10]~1_combout\,
	datac => \i6|R3|F14|F1|B~q\,
	datad => \i6|mux1|Y[13]~58_combout\,
	combout => \i6|mux1|Y[13]~59_combout\);

-- Location: LCCOMB_X44_Y20_N18
\i6|mux1|Y[13]~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[13]~60_combout\ = (\i6|mux1|Y[13]~59_combout\ & (((\i6|R7|F14|F1|B~q\) # (!\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[13]~59_combout\ & (\i6|R8|F14|F1|B~q\ & (\i6|mux1|Y[10]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R8|F14|F1|B~q\,
	datab => \i6|mux1|Y[13]~59_combout\,
	datac => \i6|mux1|Y[10]~0_combout\,
	datad => \i6|R7|F14|F1|B~q\,
	combout => \i6|mux1|Y[13]~60_combout\);

-- Location: LCCOMB_X44_Y20_N26
\i6|mux1|Y[13]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(13) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y[13]~60_combout\)) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[13]~60_combout\,
	datac => \i6|mux1|Y\(13),
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(13));

-- Location: FF_X44_Y20_N5
\i7|D1_output_s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(13),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(13));

-- Location: LCCOMB_X44_Y20_N6
\i32|Add0~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~32_combout\ = (\i23|Mux0~0_combout\ & (\i7|D1_output_s\(13))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a19\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i7|D1_output_s\(13),
	datac => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a19\,
	datad => \i23|Mux0~0_combout\,
	combout => \i32|Add0~32_combout\);

-- Location: LCCOMB_X44_Y20_N28
\i32|Add0~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~33_combout\ = (\i2|sel\(10) & (\i32|Add0~32_combout\)) # (!\i2|sel\(10) & ((\i30|output~1_combout\ & (\i32|Add0~32_combout\)) # (!\i30|output~1_combout\ & ((\i6|R1|F14|F1|B~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i32|Add0~32_combout\,
	datab => \i2|sel\(10),
	datac => \i6|R1|F14|F1|B~q\,
	datad => \i30|output~1_combout\,
	combout => \i32|Add0~33_combout\);

-- Location: LCCOMB_X47_Y19_N26
\i6|R1|F14|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F14|F1|B~feeder_combout\ = \i6|R1|F14|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|R1|F14|F1|B~1_combout\,
	combout => \i6|R1|F14|F1|B~feeder_combout\);

-- Location: FF_X47_Y19_N27
\i6|R1|F14|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~input_o\,
	d => \i6|R1|F14|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(13),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F14|F1|B~q\);

-- Location: LCCOMB_X47_Y19_N30
\i1|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|LessThan0~2_combout\ = (!\i6|R1|F14|F1|B~q\ & (!\i6|R1|F13|F1|B~q\ & (!\i6|R1|F15|F1|B~q\ & !\i6|R1|F16|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F14|F1|B~q\,
	datab => \i6|R1|F13|F1|B~q\,
	datac => \i6|R1|F15|F1|B~q\,
	datad => \i6|R1|F16|F1|B~q\,
	combout => \i1|LessThan0~2_combout\);

-- Location: LCCOMB_X47_Y19_N22
\i1|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|LessThan0~0_combout\ = (!\i6|R1|F6|F1|B~q\ & (!\i6|R1|F7|F1|B~q\ & (!\i6|R1|F5|F1|B~q\ & !\i6|R1|F8|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F6|F1|B~q\,
	datab => \i6|R1|F7|F1|B~q\,
	datac => \i6|R1|F5|F1|B~q\,
	datad => \i6|R1|F8|F1|B~q\,
	combout => \i1|LessThan0~0_combout\);

-- Location: LCCOMB_X47_Y19_N20
\i1|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|LessThan0~1_combout\ = (!\i6|R1|F11|F1|B~q\ & (!\i6|R1|F9|F1|B~q\ & (!\i6|R1|F12|F1|B~q\ & !\i6|R1|F10|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F11|F1|B~q\,
	datab => \i6|R1|F9|F1|B~q\,
	datac => \i6|R1|F12|F1|B~q\,
	datad => \i6|R1|F10|F1|B~q\,
	combout => \i1|LessThan0~1_combout\);

-- Location: LCCOMB_X47_Y19_N0
\i1|LessThan0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|LessThan0~3_combout\ = (\i1|LessThan0~2_combout\ & (\i1|LessThan0~0_combout\ & \i1|LessThan0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|LessThan0~2_combout\,
	datac => \i1|LessThan0~0_combout\,
	datad => \i1|LessThan0~1_combout\,
	combout => \i1|LessThan0~3_combout\);

-- Location: CLKCTRL_G5
\i1|LessThan0~3clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \i1|LessThan0~3clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \i1|LessThan0~3clkctrl_outclk\);

-- Location: LCCOMB_X49_Y19_N28
\i1|Mux9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux9~0_combout\ = (\i6|R1|F3|F1|B~q\ & (((\i6|R1|F1|F1|B~q\)))) # (!\i6|R1|F3|F1|B~q\ & ((\i6|R1|F4|F1|B~q\ & ((\i6|R1|F1|F1|B~q\))) # (!\i6|R1|F4|F1|B~q\ & (\i6|R1|F2|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F2|F1|B~q\,
	datab => \i6|R1|F3|F1|B~q\,
	datac => \i6|R1|F4|F1|B~q\,
	datad => \i6|R1|F1|F1|B~q\,
	combout => \i1|Mux9~0_combout\);

-- Location: LCCOMB_X49_Y19_N26
\i1|mem_out[9]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[9]~37_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((!\i1|Mux9~0_combout\))) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|mem_out[9]~37_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[9]~37_combout\,
	datac => \i1|LessThan0~3clkctrl_outclk\,
	datad => \i1|Mux9~0_combout\,
	combout => \i1|mem_out[9]~37_combout\);

-- Location: LCCOMB_X49_Y19_N24
\i1|mem_out[9]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[9]~38_combout\ = (\i1|LessThan0~3_combout\ & ((!\i1|Mux9~0_combout\))) # (!\i1|LessThan0~3_combout\ & (\i1|mem_out[9]~37_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|mem_out[9]~37_combout\,
	datab => \i1|LessThan0~3_combout\,
	datad => \i1|Mux9~0_combout\,
	combout => \i1|mem_out[9]~38_combout\);

-- Location: FF_X49_Y19_N25
\i3|inss[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i1|mem_out[9]~38_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i3|inss\(9));

-- Location: LCCOMB_X47_Y16_N16
\i5|instr_11_9_s[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i5|instr_11_9_s[0]~feeder_combout\ = \i3|inss\(9)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i3|inss\(9),
	combout => \i5|instr_11_9_s[0]~feeder_combout\);

-- Location: FF_X47_Y16_N17
\i5|instr_11_9_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i5|instr_11_9_s[0]~feeder_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i5|instr_11_9_s\(0));

-- Location: LCCOMB_X46_Y16_N20
\i6|mux1|Y[10]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[10]~2_combout\ = (\i5|instr_11_9_s\(0) & ((\i5|instr_11_9_s\(1)) # (\i5|instr_11_9_s\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i5|instr_11_9_s\(0),
	datac => \i5|instr_11_9_s\(1),
	datad => \i5|instr_11_9_s\(2),
	combout => \i6|mux1|Y[10]~2_combout\);

-- Location: LCCOMB_X45_Y16_N24
\i6|mux1|Y[2]~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[2]~13_combout\ = (\i6|mux1|Y[10]~2_combout\ & (\i6|mux1|Y[10]~3_combout\)) # (!\i6|mux1|Y[10]~2_combout\ & ((\i6|mux1|Y[10]~3_combout\ & ((\i6|R5|F3|F1|B~q\))) # (!\i6|mux1|Y[10]~3_combout\ & (\i6|R2|F3|F1|B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[10]~2_combout\,
	datab => \i6|mux1|Y[10]~3_combout\,
	datac => \i6|R2|F3|F1|B~q\,
	datad => \i6|R5|F3|F1|B~q\,
	combout => \i6|mux1|Y[2]~13_combout\);

-- Location: LCCOMB_X45_Y16_N22
\i6|mux1|Y[2]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[2]~14_combout\ = (\i6|mux1|Y[2]~13_combout\ & (((\i6|R4|F3|F1|B~q\) # (!\i6|mux1|Y[10]~2_combout\)))) # (!\i6|mux1|Y[2]~13_combout\ & (\i6|R6|F3|F1|B~q\ & ((\i6|mux1|Y[10]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[2]~13_combout\,
	datab => \i6|R6|F3|F1|B~q\,
	datac => \i6|R4|F3|F1|B~q\,
	datad => \i6|mux1|Y[10]~2_combout\,
	combout => \i6|mux1|Y[2]~14_combout\);

-- Location: LCCOMB_X44_Y16_N4
\i6|mux1|Y[2]~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[2]~15_combout\ = (\i6|mux1|Y[10]~1_combout\ & (((\i6|R3|F3|F1|B~q\) # (\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[10]~1_combout\ & (\i6|mux1|Y[2]~14_combout\ & ((!\i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[2]~14_combout\,
	datab => \i6|mux1|Y[10]~1_combout\,
	datac => \i6|R3|F3|F1|B~q\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[2]~15_combout\);

-- Location: LCCOMB_X44_Y16_N10
\i6|mux1|Y[2]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y[2]~16_combout\ = (\i6|mux1|Y[2]~15_combout\ & (((\i6|R7|F3|F1|B~q\) # (!\i6|mux1|Y[10]~0_combout\)))) # (!\i6|mux1|Y[2]~15_combout\ & (\i6|R8|F3|F1|B~q\ & ((\i6|mux1|Y[10]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|mux1|Y[2]~15_combout\,
	datab => \i6|R8|F3|F1|B~q\,
	datac => \i6|R7|F3|F1|B~q\,
	datad => \i6|mux1|Y[10]~0_combout\,
	combout => \i6|mux1|Y[2]~16_combout\);

-- Location: LCCOMB_X44_Y16_N14
\i6|mux1|Y[2]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|mux1|Y\(2) = (GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & ((\i6|mux1|Y[2]~16_combout\))) # (!GLOBAL(\i6|mux1|Y[15]~8clkctrl_outclk\) & (\i6|mux1|Y\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \i6|mux1|Y\(2),
	datac => \i6|mux1|Y[2]~16_combout\,
	datad => \i6|mux1|Y[15]~8clkctrl_outclk\,
	combout => \i6|mux1|Y\(2));

-- Location: FF_X45_Y18_N1
\i7|D1_output_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	asdata => \i6|mux1|Y\(2),
	sload => VCC,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i7|D1_output_s\(2));

-- Location: LCCOMB_X46_Y19_N16
\i32|Add0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i32|Add0~8_combout\ = ((\i23|Mux0~0_combout\ & (\i7|D1_output_s\(2))) # (!\i23|Mux0~0_combout\ & ((\i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\)))) # (!\i33|Y[15]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i7|D1_output_s\(2),
	datab => \i3|pcs_rtl_0|auto_generated|altsyncram4|ram_block5a1\,
	datac => \i23|Mux0~0_combout\,
	datad => \i33|Y[15]~0_combout\,
	combout => \i32|Add0~8_combout\);

-- Location: LCCOMB_X49_Y17_N20
\i6|R1|F3|F1|B~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i6|R1|F3|F1|B~feeder_combout\ = \i6|R1|F3|F1|B~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \i6|R1|F3|F1|B~1_combout\,
	combout => \i6|R1|F3|F1|B~feeder_combout\);

-- Location: FF_X49_Y17_N21
\i6|R1|F3|F1|B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_Clk~inputclkctrl_outclk\,
	d => \i6|R1|F3|F1|B~feeder_combout\,
	asdata => \i7|D2_output_s\(2),
	sclr => \Reset~input_o\,
	sload => \i6|R1|F15|F1|B~1_combout\,
	ena => \i95|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \i6|R1|F3|F1|B~q\);

-- Location: LCCOMB_X52_Y17_N30
\i1|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|Mux0~0_combout\ = (!\i6|R1|F3|F1|B~q\ & (!\i6|R1|F1|F1|B~q\ & (!\i6|R1|F4|F1|B~q\ & !\i6|R1|F2|F1|B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i6|R1|F3|F1|B~q\,
	datab => \i6|R1|F1|F1|B~q\,
	datac => \i6|R1|F4|F1|B~q\,
	datad => \i6|R1|F2|F1|B~q\,
	combout => \i1|Mux0~0_combout\);

-- Location: LCCOMB_X52_Y17_N24
\i1|mem_out[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[0]~1_combout\ = (GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & (\i1|Mux0~0_combout\)) # (!GLOBAL(\i1|LessThan0~3clkctrl_outclk\) & ((\i1|mem_out[0]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|Mux0~0_combout\,
	datab => \i1|mem_out[0]~1_combout\,
	datad => \i1|LessThan0~3clkctrl_outclk\,
	combout => \i1|mem_out[0]~1_combout\);

-- Location: LCCOMB_X52_Y17_N4
\i1|mem_out[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \i1|mem_out[0]~2_combout\ = (\i1|LessThan0~3_combout\ & (\i1|Mux0~0_combout\)) # (!\i1|LessThan0~3_combout\ & ((\i1|mem_out[0]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \i1|Mux0~0_combout\,
	datab => \i1|LessThan0~3_combout\,
	datad => \i1|mem_out[0]~1_combout\,
	combout => \i1|mem_out[0]~2_combout\);

-- Location: UNVM_X0_Y22_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~QUARTUS_CREATED_GND~I_combout\,
	xe_ye => \~QUARTUS_CREATED_GND~I_combout\,
	se => \~QUARTUS_CREATED_GND~I_combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X25_Y34_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

-- Location: ADCBLOCK_X25_Y33_N0
\~QUARTUS_CREATED_ADC2~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 2,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC2~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC2~~eoc\);

ww_aluout(0) <= \aluout[0]~output_o\;

ww_aluout(1) <= \aluout[1]~output_o\;

ww_aluout(2) <= \aluout[2]~output_o\;

ww_aluout(3) <= \aluout[3]~output_o\;

ww_aluout(4) <= \aluout[4]~output_o\;

ww_aluout(5) <= \aluout[5]~output_o\;

ww_aluout(6) <= \aluout[6]~output_o\;

ww_aluout(7) <= \aluout[7]~output_o\;

ww_aluout(8) <= \aluout[8]~output_o\;

ww_aluout(9) <= \aluout[9]~output_o\;

ww_aluout(10) <= \aluout[10]~output_o\;

ww_aluout(11) <= \aluout[11]~output_o\;

ww_aluout(12) <= \aluout[12]~output_o\;

ww_aluout(13) <= \aluout[13]~output_o\;

ww_aluout(14) <= \aluout[14]~output_o\;

ww_aluout(15) <= \aluout[15]~output_o\;
END structure;


