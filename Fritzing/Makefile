######################################################################
# @author      : Xiaotian Wu (yetist@gmail.com)
# @file        : Makefile
# @created     : 星期四 7月 02, 2026 11:12:16 CST
######################################################################

main:
	@cp ./parts/contrib/loongson_2k0300_mini_1.fzp bins/part.loongson_2k0300_mini_1.fzp
	@cp ./parts/svg/contrib/breadboard/loongson_2k0300_mini_1_breadboard.svg bins/svg.breadboard.loongson_2k0300_mini_1_breadboard.svg
	@cp ./parts/svg/contrib/pcb/loongson_2k0300_mini_1_pcb.svg bins/svg.pcb.loongson_2k0300_mini_1_pcb.svg
	@cp ./parts/svg/contrib/schematic/loongson_2k0300_mini_1_schematic.svg bins/svg.schematic.loongson_2k0300_mini_1_schematic.svg
	@cd bins && zip loongson_2k0300_mini_1.fzpz part.loongson_2k0300_mini_1.fzp svg.breadboard.loongson_2k0300_mini_1_breadboard.svg svg.pcb.loongson_2k0300_mini_1_pcb.svg svg.schematic.loongson_2k0300_mini_1_schematic.svg && rm -f *.fzp *.svg

check:
	python /usr/share/fritzing/fritzing-parts/fzp_checker.py parts/contrib/loongson_2k0300_mini_1.fzp

.PHONY: clean check

clean:
	rm -f bins/loongson_2k0300_mini_1.fzpz

