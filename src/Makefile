# -----------------------------------------------------------------------------
# 龙芯 2K0300 先锋派 MINI 裸机编译 Makefile
# -----------------------------------------------------------------------------

# 交叉编译链前缀
CROSS_COMPILE ?= loongarch64-linux-gnu-

# 编译器及工具定义
CC      := $(CROSS_COMPILE)gcc
LD      := $(CROSS_COMPILE)ld
OBJCOPY := $(CROSS_COMPILE)objcopy
OBJDUMP := $(CROSS_COMPILE)objdump

# 编译选项调整 (-nostdlib 规避标准库冲突，-fno-builtin 禁用内置替换)
CFLAGS  := -O2 -Wall -nostdlib -fno-builtin -mabi=lp64d
ASFLAGS := -mabi=lp64d

# 目标文件定义
TARGET  := bsp
LDSCRIPT:= linker.ld

# 搜集项目中的对象文件
OBJS    := start.o

.PHONY: all clean disassemble

# 默认构建目标
all: $(TARGET).bin

# 链接并生成最终的 bin 二进制镜像
$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary $< $@
	@truncate -s 2097152 $@
	@echo "===================================================="
	@echo "构建完成！目标镜像文件: $@"
	@size $<
	@echo "===================================================="

$(TARGET).elf: $(OBJS) $(LDSCRIPT)
	$(LD) -T $(LDSCRIPT) $(OBJS) -o $@

# 汇编源文件编译规则
%.o: %.S
	$(CC) $(ASFLAGS) -c $< -o $@

# C 语言源文件编译规则
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 反汇编查看生成的目标指令（常用于底层调试）
disassemble: $(TARGET).elf
	$(OBJDUMP) -D $< > $(TARGET).dis

# 清理工程
clean:
	rm -f $(OBJS) $(TARGET).elf $(TARGET).bin $(TARGET).dis
	@echo "工程清理完成。"

flash:
	flashrom -p ch341a_spi -w $(TARGET).bin
