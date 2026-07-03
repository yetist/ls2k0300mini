# LS2K0300 先锋派 MINI

![LS2K0300](./docs/2k0300_mini.png)

LS2K0300 先锋派 MINI 是基于 L2K0300 芯片的单板单芯片方案, 运行主频1000MHz，
片内集成 512KB 大容量 Cache,板载大容量 Flash(默认 2MB)。支持邮票孔与插针两种形态。

- 主控芯片: 采用 L2K0300 芯片。
- 主频: 1000MHz，高性能。
- 内存与存储：
    - 片内 RAM：448KB，满足轻量级 RTOS（如 RT-Thread，LiteOS-M,OpenVela）或裸机程序运行需求。
    - 板载 Flash：默认 2MB（支持扩展），用于存储系统镜像、用户程序及数据。
- 供电与接口：
    - 供电：通过 MicroUSB 接口供电（5V 输入），简化电源设计。
    - 接口兼容性：板卡尺寸及接口定义兼容树莓派 PCIO 2 标准，可复用树莓派生态的外设（如 GPIO 扩展板、传感器模块）。
- 引脚功能：提供丰富的 GPIO、UART、SPI、I2C、PWM、ADC 等接口，支持外设扩展。
- 调试接口：支持串口和 JTAG 调试口。

## Fritzing 元件导入

![Fritzing Screenshot with ls2k0300 mini](./docs/fritzing.png)

1. 请下载文件 [Fritzing/bins/loongson_2k0300_mini_1.fzpz](https://github.com/yetist/ls2k0300mini/blob/main/Fritzing/bins/loongson_2k0300_mini_1.fzpz) 到本地。

2. 打开 `Fritzing` 软件，在右侧的`元件`窗口，选择合适的标签页（如MINE)，并在右侧空白处右键单击，并在弹出菜单中选择 `导入...`, 在文件选择对话框中选中刚下载的 `loongson_2k0300_mini_1.fzpz` 文件即可导入。

导入 2K0300 Mini 元件之后，就可以在 Fritzing 软件中正常使用了。
