.section .text
.global _start

_start:
    # 1. 开启直接映射窗口 0 (CSR_DMW0, 寄存器地址 0x180)
    li.d    $t0, 0x9000000000000011
    csrwr   $t0, 0x180      # 写入 CSR_DMW0

    # 2. 关闭全局中断 (清除 CSR.CRMD 寄存器 0x0 的第 2 位 IE)
    li.w    $t0, 0x0
    li.w    $t1, 0x4
    csrxchg $t0, $t1, 0x0

    # 3. 时钟配置
    # 时钟初始化，选择 clk_sel 通过软件配置(0b10)
    li.d    $t0, 0x9000000016000140
    li.w    $t1, 4
    st.w    $t1, $t0, 0

    # 将 DDR PLL 的PD 信号设置为 1, 关电
    li.d    $t0, 0x9000000016000408
    li.w    $t1, 0x1<<5
    st.w    $t1, $t0, 0

    # 设置PLL分频系数odiv_ddr=2, PLL倍频系数div_loopc=40, PLL分频系数div_refc=3
    li.w    $t4, (2 << 24) | (40 << 15) | (3 << 8)
    st.w    $t4, $t0, 0

    # 设置DEVs(包括UART)分频系数odiv_dev=16, NETWORK分频系数odiv_network=8
    li.d    $s1, 0x900000001600040c
    ld.w    $t1, $s1, 0
    li.w    $t2, ~((0x7f << 8) | 0x7f)
    and     $t1, $t1, $t2
    li.w    $t2, ((16 << 8) | 8)
    or      $t2, $t2, $t1
    st.w    $t2, $s1, 0

    # 将 DDR PLL 的PD 信号设置为 0, 开电
    ld.w    $t1, $t0, 0
    li.w    $t2, 0xFFFFFFEF
    and     $t1, $t1, $t2
    st.w    $t1, $t0, 0

    # 将 soft_set_pll 设置为 1；
    ori     $t4, $t4, 0x8
    st.w    $t4, $t0, 0

    # 等待寄存器中的锁定信号 pll_locked为1
21:
    ld.w    $a0, $t0, 0
    li.w    $a1, (0x1 << 7)
    and     $a0, $a0, $a1
    beqz    $a0, 21b

    # 置 sel_pll_dev/network/ddr为 1，正式切换到 100MHz 外设总线时钟
    ld.w    $a0, $t0, 0
    ori     $a0, $a0, 0x7
    st.w    $a0, $t0, 0

    # 4. 2K0300 引脚复用配置 (GPIO40/uart0_rx与 GPIO41/uart0_tx)
    li.d    $s2, 0x9000000016000498
    ld.w    $t0, $s2, 0
    li.w    $t1, 0xFFF0FFFF  # 擦除 19:16 位
    and     $t0, $t0, $t1
    li.w    $t1, 0x000F0000  # 将 19:16 全部写为 1
    or      $t0, $t0, $t1
    st.w    $t0, $s2, 0

    # 5. UART0 初始化（基于 100MHz 锁定的 0x36 分频值）
    li.d    $s0, 0x9000000016100000

    # 复位并清空硬件 FIFO
    li.w    $t0, 0x07
    st.b    $t0, $s0, 0x2

    # A. 写 LCR (偏移 0x3) = 0x83 (使能 DLAB，解锁分频器)
    li.w    $t0, 0x83
    st.b    $t0, $s0, 0x3

    # B. 115200 波特率分频数 54 (0x36)
    li.w    $t0, 0x36
    st.b    $t0, $s0, 0x0    # DLL = 0x36
    li.w    $t0, 0x00
    st.b    $t0, $s0, 0x1    # DLM = 0x00

    # C. 恢复 LCR = 0x03 (DLAB=0，锁定波特率，配置为 8-N-1 格式)
    li.w    $t0, 0x03
    st.b    $t0, $s0, 0x3

    # 6. 标准 LSR 硬件流同步输出主循环
_print_loop:
    la.local $s1, _hello_str

_next_char:
    ld.b    $t1, $s1, 0
    beqz    $t1, _done

_wait_uart:
    # 读 LSR 状态寄存器 (偏移 0x5)
    ld.bu   $t2, $s0, 0x5
    andi    $t2, $t2, 0x20   # 检查 THRE (第 5 位发送保持寄存器空状态)
    beqz    $t2, _wait_uart  # 如果硬件忙，继续等待状态就绪

    # 向数据寄存器写入字符，115200 稳健发送
    st.b    $t1, $s0, 0x0

    addi.d  $s1, $s1, 1
    b       _next_char

_done:
    # 软件长延迟后重复打印
    li.w    $t0, 0x5000000
_delay:
    addi.w  $t0, $t0, -1
    bnez    $t0, _delay
    b       _print_loop

.section .rodata
_hello_str:
    .string "\r\nHello, World. LS2K0300 MINI Boot OK!\r\n"
