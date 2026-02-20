	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"main.c"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "main.c"
	.align	1
	.global	ConfigureUART
	.syntax unified
	.thumb
	.thumb_func
	.type	ConfigureUART, %function
ConfigureUART:
.LFB0:
	.loc 1 39 26 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 43 5 view .LVU1
	.loc 1 39 26 is_stmt 0 view .LVU2
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 43 5 view .LVU3
	ldr	r0, .L2
	bl	SysCtlPeripheralEnable
.LVL0:
	.loc 1 48 5 is_stmt 1 view .LVU4
	ldr	r0, .L2+4
	bl	SysCtlPeripheralEnable
.LVL1:
	.loc 1 53 5 view .LVU5
	movs	r0, #1
	bl	GPIOPinConfigure
.LVL2:
	.loc 1 54 5 view .LVU6
	movw	r0, #1025
	bl	GPIOPinConfigure
.LVL3:
	.loc 1 55 5 view .LVU7
	movs	r1, #3
	mov	r0, #1073758208
	bl	GPIOPinTypeUART
.LVL4:
	.loc 1 60 5 view .LVU8
	ldr	r0, .L2+8
	movs	r1, #5
	bl	UARTClockSourceSet
.LVL5:
	.loc 1 65 5 view .LVU9
	.loc 1 66 1 is_stmt 0 view .LVU10
	pop	{r3, lr}
	.cfi_restore 14
	.cfi_restore 3
	.cfi_def_cfa_offset 0
	.loc 1 65 5 view .LVU11
	ldr	r2, .L2+12
	mov	r1, #115200
	movs	r0, #0
	b	UARTStdioConfig
.LVL6:
.L3:
	.align	2
.L2:
	.word	-268433408
	.word	-268429312
	.word	1073790976
	.word	16000000
	.cfi_endproc
.LFE0:
	.size	ConfigureUART, .-ConfigureUART
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"uartprintf demo for ADC lab\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
.LFB1:
	.loc 1 68 12 is_stmt 1 view -0
	.cfi_startproc
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 69 5 view .LVU13
	.loc 1 68 12 is_stmt 0 view .LVU14
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 69 5 view .LVU15
	bl	ConfigureUART
.LVL7:
	.loc 1 71 5 is_stmt 1 view .LVU16
	ldr	r0, .L6
	bl	UARTprintf
.LVL8:
.L5:
	.loc 1 72 5 view .LVU17
	.loc 1 73 5 view .LVU18
	.loc 1 72 11 view .LVU19
	b	.L5
.L7:
	.align	2
.L6:
	.word	.LC0
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "/home/armaan/ti/tivaware/utils/uartstdio.h"
	.file 4 "/home/armaan/ti/tivaware/driverlib/uart.h"
	.file 5 "/home/armaan/ti/tivaware/driverlib/gpio.h"
	.file 6 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x208
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x7
	.4byte	.LASF18
	.byte	0xc
	.4byte	.LASF19
	.4byte	.LASF20
	.4byte	.LLRL0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x2
	.byte	0x2
	.byte	0x5
	.4byte	.LASF1
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x2
	.byte	0x8
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x6
	.4byte	.LASF6
	.byte	0x2e
	.byte	0x17
	.4byte	0x4d
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x6
	.4byte	.LASF7
	.byte	0x34
	.byte	0x1b
	.4byte	0x66
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x8
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0x5
	.4byte	.LASF12
	.byte	0x3
	.byte	0x41
	.4byte	0x94
	.uleb128 0x3
	.4byte	0x94
	.uleb128 0x9
	.byte	0
	.uleb128 0xa
	.byte	0x4
	.4byte	0xa1
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF11
	.uleb128 0xb
	.4byte	0x9a
	.uleb128 0x5
	.4byte	.LASF13
	.byte	0x3
	.byte	0x3d
	.4byte	0xc1
	.uleb128 0x3
	.4byte	0x5b
	.uleb128 0x3
	.4byte	0x5b
	.uleb128 0x3
	.4byte	0x5b
	.byte	0
	.uleb128 0x5
	.4byte	.LASF14
	.byte	0x4
	.byte	0xee
	.4byte	0xd7
	.uleb128 0x3
	.4byte	0x5b
	.uleb128 0x3
	.4byte	0x5b
	.byte	0
	.uleb128 0x5
	.4byte	.LASF15
	.byte	0x5
	.byte	0xb7
	.4byte	0xed
	.uleb128 0x3
	.4byte	0x5b
	.uleb128 0x3
	.4byte	0x42
	.byte	0
	.uleb128 0x5
	.4byte	.LASF16
	.byte	0x5
	.byte	0xa1
	.4byte	0xfe
	.uleb128 0x3
	.4byte	0x5b
	.byte	0
	.uleb128 0xc
	.4byte	.LASF17
	.byte	0x6
	.2byte	0x25d
	.byte	0xd
	.4byte	0x111
	.uleb128 0x3
	.4byte	0x5b
	.byte	0
	.uleb128 0xd
	.4byte	.LASF21
	.byte	0x1
	.byte	0x44
	.byte	0x5
	.4byte	0x74
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x148
	.uleb128 0xe
	.4byte	.LVL7
	.4byte	0x148
	.uleb128 0xf
	.4byte	.LVL8
	.4byte	0x82
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.byte	0
	.uleb128 0x10
	.4byte	.LASF22
	.byte	0x1
	.byte	0x27
	.byte	0x6
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x4
	.4byte	.LVL0
	.4byte	0xfe
	.4byte	0x172
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268433408
	.byte	0
	.uleb128 0x4
	.4byte	.LVL1
	.4byte	0xfe
	.4byte	0x18a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268429312
	.byte	0
	.uleb128 0x4
	.4byte	.LVL2
	.4byte	0xed
	.4byte	0x19d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x4
	.4byte	.LVL3
	.4byte	0xed
	.4byte	0x1b2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x3
	.byte	0xa
	.2byte	0x401
	.byte	0
	.uleb128 0x4
	.4byte	.LVL4
	.4byte	0xd7
	.4byte	0x1ce
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40004000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.byte	0
	.uleb128 0x4
	.4byte	.LVL5
	.4byte	0xc1
	.4byte	0x1ea
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x4000c000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x35
	.byte	0
	.uleb128 0x11
	.4byte	.LVL6
	.4byte	0xa6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x4
	.byte	0x8
	.byte	0xe1
	.byte	0x39
	.byte	0x24
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x5
	.byte	0xc
	.4byte	0xf42400
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x82
	.uleb128 0x19
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x24
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.Ltext0
	.4byte	.Letext0-.Ltext0
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.4byte	0
	.4byte	0
	.section	.debug_rnglists,"",%progbits
.Ldebug_ranges0:
	.4byte	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.LLRL0:
	.byte	0x7
	.4byte	.Ltext0
	.uleb128 .Letext0-.Ltext0
	.byte	0x7
	.4byte	.LFB1
	.uleb128 .LFE1-.LFB1
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF22:
	.ascii	"ConfigureUART\000"
.LASF20:
	.ascii	"/home/armaan/Fun-CS/Embedded/Lab2\000"
.LASF17:
	.ascii	"SysCtlPeripheralEnable\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF18:
	.ascii	"GNU C99 13.2.1 20231009 -mcpu=cortex-m4 -mthumb -mf"
	.ascii	"pu=fpv4-sp-d16 -mfloat-abi=hard -march=armv7e-m+fp "
	.ascii	"-ggdb -Os -std=c99 -ffreestanding\000"
.LASF8:
	.ascii	"long unsigned int\000"
.LASF5:
	.ascii	"short unsigned int\000"
.LASF12:
	.ascii	"UARTprintf\000"
.LASF16:
	.ascii	"GPIOPinConfigure\000"
.LASF21:
	.ascii	"main\000"
.LASF10:
	.ascii	"unsigned int\000"
.LASF13:
	.ascii	"UARTStdioConfig\000"
.LASF9:
	.ascii	"long long unsigned int\000"
.LASF6:
	.ascii	"uint8_t\000"
.LASF3:
	.ascii	"long long int\000"
.LASF19:
	.ascii	"main.c\000"
.LASF11:
	.ascii	"char\000"
.LASF1:
	.ascii	"short int\000"
.LASF7:
	.ascii	"uint32_t\000"
.LASF2:
	.ascii	"long int\000"
.LASF0:
	.ascii	"signed char\000"
.LASF15:
	.ascii	"GPIOPinTypeUART\000"
.LASF14:
	.ascii	"UARTClockSourceSet\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
