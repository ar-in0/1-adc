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
	.file	"lab2.c"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "lab2.c"
	.align	1
	.global	adc0ss3_ISR
	.syntax unified
	.thumb
	.thumb_func
	.type	adc0ss3_ISR, %function
adc0ss3_ISR:
.LFB5:
	.loc 1 244 24 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 246 5 view .LVU1
	.loc 1 244 24 is_stmt 0 view .LVU2
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	.loc 1 246 5 view .LVU3
	ldr	r4, .L2
	movs	r1, #3
	mov	r0, r4
	bl	ADCIntClear
.LVL0:
	.loc 1 247 5 is_stmt 1 view .LVU4
	mov	r0, r4
	ldr	r2, .L2+4
	.loc 1 248 1 is_stmt 0 view .LVU5
	pop	{r4, lr}
	.cfi_restore 14
	.cfi_restore 4
	.cfi_def_cfa_offset 0
	.loc 1 247 5 view .LVU6
	movs	r1, #3
	b	ADCSequenceDataGet
.LVL1:
.L3:
	.align	2
.L2:
	.word	1073971200
	.word	.LANCHOR0
	.cfi_endproc
.LFE5:
	.size	adc0ss3_ISR, .-adc0ss3_ISR
	.align	1
	.global	ConfigureUART
	.syntax unified
	.thumb
	.thumb_func
	.type	ConfigureUART, %function
ConfigureUART:
.LFB0:
	.loc 1 70 26 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 74 5 view .LVU8
	.loc 1 70 26 is_stmt 0 view .LVU9
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 74 5 view .LVU10
	ldr	r0, .L5
	bl	SysCtlPeripheralEnable
.LVL2:
	.loc 1 79 5 is_stmt 1 view .LVU11
	ldr	r0, .L5+4
	bl	SysCtlPeripheralEnable
.LVL3:
	.loc 1 84 5 view .LVU12
	movs	r0, #1
	bl	GPIOPinConfigure
.LVL4:
	.loc 1 85 5 view .LVU13
	movw	r0, #1025
	bl	GPIOPinConfigure
.LVL5:
	.loc 1 86 5 view .LVU14
	movs	r1, #3
	mov	r0, #1073758208
	bl	GPIOPinTypeUART
.LVL6:
	.loc 1 91 5 view .LVU15
	ldr	r0, .L5+8
	movs	r1, #5
	bl	UARTClockSourceSet
.LVL7:
	.loc 1 96 5 view .LVU16
	.loc 1 97 1 is_stmt 0 view .LVU17
	pop	{r3, lr}
	.cfi_restore 14
	.cfi_restore 3
	.cfi_def_cfa_offset 0
	.loc 1 96 5 view .LVU18
	ldr	r2, .L5+12
	mov	r1, #115200
	movs	r0, #0
	b	UARTStdioConfig
.LVL8:
.L6:
	.align	2
.L5:
	.word	-268433408
	.word	-268429312
	.word	1073790976
	.word	16000000
	.cfi_endproc
.LFE0:
	.size	ConfigureUART, .-ConfigureUART
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"In adc0ss3\012\000"
.LC1:
	.ascii	"Clock config: %x\012\000"
	.text
	.align	1
	.global	initADC0SS3
	.syntax unified
	.thumb
	.thumb_func
	.type	initADC0SS3, %function
initADC0SS3:
.LFB1:
	.loc 1 102 20 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 103 5 view .LVU20
	.loc 1 102 20 is_stmt 0 view .LVU21
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	.loc 1 103 5 view .LVU22
	ldr	r0, .L11
	.loc 1 107 13 discriminator 1 view .LVU23
	ldr	r4, .L11+4
	.loc 1 103 5 view .LVU24
	bl	UARTprintf
.LVL9:
	.loc 1 106 5 is_stmt 1 view .LVU25
	ldr	r0, .L11+4
	bl	SysCtlPeripheralEnable
.LVL10:
	.loc 1 107 5 view .LVU26
.L8:
	.loc 1 108 5 view .LVU27
	.loc 1 107 12 discriminator 1 view .LVU28
	.loc 1 107 13 is_stmt 0 discriminator 1 view .LVU29
	mov	r0, r4
	bl	SysCtlPeripheralReady
.LVL11:
	.loc 1 107 12 discriminator 1 view .LVU30
	cmp	r0, #0
	beq	.L8
	.loc 1 109 5 is_stmt 1 view .LVU31
	.loc 1 109 17 is_stmt 0 view .LVU32
	movs	r1, #0
	ldr	r0, .L11+8
	bl	ADCClockConfigGet
.LVL12:
	.loc 1 109 15 discriminator 1 view .LVU33
	ldr	r3, .L11+12
	str	r0, [r3, #4]
	.loc 1 118 5 is_stmt 1 view .LVU34
	ldr	r1, [r3, #4]
	ldr	r0, .L11+16
	bl	UARTprintf
.LVL13:
	.loc 1 120 5 view .LVU35
	ldr	r0, .L11+20
	bl	SysCtlPeripheralEnable
.LVL14:
	.loc 1 123 5 view .LVU36
	ldr	r0, .L11+24
	movs	r1, #8
	bl	GPIOPinTypeADC
.LVL15:
	.loc 1 129 5 view .LVU37
	ldr	r0, .L11+8
	movs	r3, #0
	movs	r2, #5
	movs	r1, #3
	bl	ADCSequenceConfigure
.LVL16:
	.loc 1 157 5 view .LVU38
	ldr	r0, .L11+8
	movs	r1, #3
	movs	r3, #96
	movs	r2, #0
	bl	ADCSequenceStepConfigure
.LVL17:
	.loc 1 161 5 view .LVU39
	.loc 1 162 1 is_stmt 0 view .LVU40
	pop	{r4, lr}
	.cfi_restore 14
	.cfi_restore 4
	.cfi_def_cfa_offset 0
	.loc 1 161 5 view .LVU41
	ldr	r0, .L11+8
	movs	r1, #3
	b	ADCSequenceEnable
.LVL18:
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	-268421120
	.word	1073971200
	.word	.LANCHOR0
	.word	.LC1
	.word	-268433404
	.word	1073889280
	.cfi_endproc
.LFE1:
	.size	initADC0SS3, .-initADC0SS3
	.section	.rodata.str1.1
.LC2:
	.ascii	"system clk rate: %d\012\000"
	.text
	.align	1
	.global	initT0A
	.syntax unified
	.thumb
	.thumb_func
	.type	initT0A, %function
initT0A:
.LFB3:
	.loc 1 184 16 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 185 5 view .LVU43
	.loc 1 184 16 is_stmt 0 view .LVU44
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	.loc 1 194 5 view .LVU45
	ldr	r4, .L14
	.loc 1 185 5 view .LVU46
	ldr	r0, .L14+4
	bl	SysCtlPeripheralEnable
.LVL19:
	.loc 1 194 5 is_stmt 1 view .LVU47
	movs	r1, #34
	mov	r0, r4
	bl	TimerConfigure
.LVL20:
	.loc 1 200 5 view .LVU48
	.loc 1 200 26 is_stmt 0 view .LVU49
	bl	SysCtlClockGet
.LVL21:
	mov	r1, r0
.LVL22:
	.loc 1 201 5 is_stmt 1 view .LVU50
	ldr	r0, .L14+8
.LVL23:
	.loc 1 201 5 is_stmt 0 view .LVU51
	bl	UARTprintf
.LVL24:
	.loc 1 215 5 is_stmt 1 view .LVU52
	.loc 1 215 43 is_stmt 0 view .LVU53
	bl	SysCtlClockGet
.LVL25:
	.loc 1 215 60 discriminator 1 view .LVU54
	mov	r3, #16000
	.loc 1 215 5 discriminator 1 view .LVU55
	movs	r1, #255
	.loc 1 215 60 discriminator 1 view .LVU56
	udiv	r2, r0, r3
	.loc 1 215 5 discriminator 1 view .LVU57
	mov	r0, r4
	subs	r2, r2, #1
	bl	TimerLoadSet
.LVL26:
	.loc 1 219 5 is_stmt 1 view .LVU58
	mov	r0, r4
	movs	r1, #255
	movs	r2, #1
	bl	TimerControlTrigger
.LVL27:
	.loc 1 223 5 view .LVU59
	mov	r0, r4
	movs	r1, #255
	.loc 1 224 1 is_stmt 0 view .LVU60
	pop	{r4, lr}
	.cfi_restore 14
	.cfi_restore 4
	.cfi_def_cfa_offset 0
	.loc 1 223 5 view .LVU61
	b	TimerEnable
.LVL28:
.L15:
	.align	2
.L14:
	.word	1073938432
	.word	-268434432
	.word	.LC2
	.cfi_endproc
.LFE3:
	.size	initT0A, .-initT0A
	.align	1
	.global	initInterrupts
	.syntax unified
	.thumb
	.thumb_func
	.type	initInterrupts, %function
initInterrupts:
.LFB4:
	.loc 1 230 23 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 232 5 view .LVU63
	.loc 1 230 23 is_stmt 0 view .LVU64
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	.loc 1 232 5 view .LVU65
	ldr	r4, .L17
	ldr	r2, .L17+4
	movs	r1, #3
	mov	r0, r4
	bl	ADCIntRegister
.LVL29:
	.loc 1 234 5 is_stmt 1 view .LVU66
	bl	IntMasterEnable
.LVL30:
	.loc 1 240 5 view .LVU67
	movs	r0, #33
	bl	IntEnable
.LVL31:
	.loc 1 241 5 view .LVU68
	mov	r0, r4
	movs	r1, #3
	.loc 1 242 1 is_stmt 0 view .LVU69
	pop	{r4, lr}
	.cfi_restore 14
	.cfi_restore 4
	.cfi_def_cfa_offset 0
	.loc 1 241 5 view .LVU70
	b	ADCIntEnable
.LVL32:
.L18:
	.align	2
.L17:
	.word	1073971200
	.word	adc0ss3_ISR
	.cfi_endproc
.LFE4:
	.size	initInterrupts, .-initInterrupts
	.align	1
	.global	initHardware
	.syntax unified
	.thumb
	.thumb_func
	.type	initHardware, %function
initHardware:
.LFB2:
	.loc 1 164 21 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 171 5 view .LVU72
	.loc 1 164 21 is_stmt 0 view .LVU73
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 171 5 view .LVU74
	ldr	r0, .L20
	bl	SysCtlClockSet
.LVL33:
	.loc 1 176 5 is_stmt 1 view .LVU75
	bl	initADC0SS3
.LVL34:
	.loc 1 177 5 view .LVU76
	bl	initT0A
.LVL35:
	.loc 1 178 5 view .LVU77
	.loc 1 179 1 is_stmt 0 view .LVU78
	pop	{r3, lr}
	.cfi_restore 14
	.cfi_restore 3
	.cfi_def_cfa_offset 0
	.loc 1 178 5 view .LVU79
	b	initInterrupts
.LVL36:
.L21:
	.align	2
.L20:
	.word	37750080
	.cfi_endproc
.LFE2:
	.size	initHardware, .-initHardware
	.section	.rodata.str1.1
.LC3:
	.ascii	"uartprintf testing\012\000"
.LC4:
	.ascii	"ADC: %d\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
.LFB6:
	.loc 1 250 12 is_stmt 1 view -0
	.cfi_startproc
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 251 5 view .LVU81
	.loc 1 250 12 is_stmt 0 view .LVU82
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 251 5 view .LVU83
	bl	ConfigureUART
.LVL37:
	.loc 1 254 5 is_stmt 1 view .LVU84
	ldr	r0, .L24
	.loc 1 260 9 is_stmt 0 view .LVU85
	ldr	r6, .L24+4
	ldr	r5, .L24+8
	.loc 1 254 5 view .LVU86
	bl	UARTprintf
.LVL38:
	.loc 1 256 5 is_stmt 1 view .LVU87
	bl	initHardware
.LVL39:
	.loc 1 261 9 is_stmt 0 discriminator 1 view .LVU88
	movs	r4, #3
.L23:
	.loc 1 258 5 is_stmt 1 view .LVU89
	.loc 1 260 9 view .LVU90
	ldr	r1, [r6]
	mov	r0, r5
	bl	UARTprintf
.LVL40:
	.loc 1 261 9 discriminator 1 view .LVU91
	.loc 1 261 21 is_stmt 0 discriminator 1 view .LVU92
	bl	SysCtlClockGet
.LVL41:
	.loc 1 261 9 discriminator 1 view .LVU93
	udiv	r0, r0, r4
	bl	SysCtlDelay
.LVL42:
	.loc 1 258 11 is_stmt 1 view .LVU94
	b	.L23
.L25:
	.align	2
.L24:
	.word	.LC3
	.word	.LANCHOR0
	.word	.LC4
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.global	ui32Value
	.global	clkConfig
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	ui32Value, %object
	.size	ui32Value, 4
ui32Value:
	.space	4
	.type	clkConfig, %object
	.size	clkConfig, 4
clkConfig:
	.space	4
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
	.file 4 "/home/armaan/ti/tivaware/driverlib/adc.h"
	.file 5 "/home/armaan/ti/tivaware/driverlib/interrupt.h"
	.file 6 "/home/armaan/ti/tivaware/driverlib/timer.h"
	.file 7 "/home/armaan/ti/tivaware/driverlib/gpio.h"
	.file 8 "/home/armaan/ti/tivaware/utils/uartstdio.h"
	.file 9 "/home/armaan/ti/tivaware/driverlib/uart.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x730
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0xe
	.4byte	.LASF49
	.byte	0xc
	.4byte	.LASF50
	.4byte	.LASF51
	.4byte	.LLRL1
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x5
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x5
	.byte	0x2
	.byte	0x5
	.4byte	.LASF1
	.uleb128 0xa
	.4byte	.LASF4
	.byte	0x28
	.byte	0x12
	.4byte	0x3f
	.uleb128 0x5
	.byte	0x4
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x5
	.byte	0x8
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0xa
	.4byte	.LASF5
	.byte	0x2e
	.byte	0x17
	.4byte	0x58
	.uleb128 0x5
	.byte	0x1
	.byte	0x8
	.4byte	.LASF6
	.uleb128 0x5
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0xa
	.4byte	.LASF8
	.byte	0x34
	.byte	0x1b
	.4byte	0x76
	.uleb128 0xf
	.4byte	0x66
	.uleb128 0x5
	.byte	0x4
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x5
	.byte	0x8
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0x10
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x5
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.uleb128 0xd
	.4byte	.LASF12
	.byte	0x65
	.4byte	0x71
	.uleb128 0x5
	.byte	0x3
	.4byte	clkConfig
	.uleb128 0xd
	.4byte	.LASF13
	.byte	0xb6
	.4byte	0x71
	.uleb128 0x5
	.byte	0x3
	.4byte	ui32Value
	.uleb128 0x7
	.4byte	.LASF14
	.byte	0x3
	.2byte	0x277
	.4byte	0xc4
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0xb
	.4byte	.LASF31
	.byte	0x4
	.2byte	0x10f
	.byte	0x10
	.4byte	0x34
	.4byte	0xe5
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0xe5
	.byte	0
	.uleb128 0xc
	.4byte	0x66
	.uleb128 0x4
	.4byte	.LASF15
	.byte	0x4
	.byte	0xff
	.4byte	0x100
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF16
	.byte	0x4
	.byte	0xfc
	.4byte	0x116
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF17
	.byte	0x5
	.byte	0x4c
	.4byte	0x127
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x11
	.4byte	.LASF23
	.byte	0x5
	.byte	0x43
	.byte	0xc
	.4byte	0x133
	.uleb128 0x5
	.byte	0x1
	.byte	0x2
	.4byte	.LASF18
	.uleb128 0x4
	.4byte	.LASF19
	.byte	0x4
	.byte	0xf8
	.4byte	0x155
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x155
	.byte	0
	.uleb128 0xc
	.4byte	0x15a
	.uleb128 0x12
	.uleb128 0x4
	.4byte	.LASF20
	.byte	0x6
	.byte	0xf5
	.4byte	0x171
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF21
	.byte	0x6
	.byte	0xfa
	.4byte	0x18c
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x133
	.byte	0
	.uleb128 0x7
	.4byte	.LASF22
	.byte	0x6
	.2byte	0x10a
	.4byte	0x1a8
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x13
	.4byte	.LASF24
	.byte	0x3
	.2byte	0x27b
	.byte	0x11
	.4byte	0x66
	.uleb128 0x4
	.4byte	.LASF25
	.byte	0x6
	.byte	0xf7
	.4byte	0x1cb
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x7
	.4byte	.LASF26
	.byte	0x3
	.2byte	0x27a
	.4byte	0x1dd
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x7
	.4byte	.LASF27
	.byte	0x4
	.2byte	0x100
	.4byte	0x1f4
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x7
	.4byte	.LASF28
	.byte	0x4
	.2byte	0x104
	.4byte	0x215
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x7
	.4byte	.LASF29
	.byte	0x4
	.2byte	0x102
	.4byte	0x236
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF30
	.byte	0x7
	.byte	0xa2
	.4byte	0x24c
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x4d
	.byte	0
	.uleb128 0xb
	.4byte	.LASF32
	.byte	0x4
	.2byte	0x121
	.byte	0x11
	.4byte	0x66
	.4byte	0x268
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0xe5
	.byte	0
	.uleb128 0xb
	.4byte	.LASF33
	.byte	0x3
	.2byte	0x259
	.byte	0xc
	.4byte	0x133
	.4byte	0x27f
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF34
	.byte	0x8
	.byte	0x41
	.4byte	0x291
	.uleb128 0x2
	.4byte	0x291
	.uleb128 0x14
	.byte	0
	.uleb128 0xc
	.4byte	0x29d
	.uleb128 0x5
	.byte	0x1
	.byte	0x8
	.4byte	.LASF35
	.uleb128 0x15
	.4byte	0x296
	.uleb128 0x4
	.4byte	.LASF36
	.byte	0x8
	.byte	0x3d
	.4byte	0x2bd
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF37
	.byte	0x9
	.byte	0xef
	.4byte	0x2d3
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF38
	.byte	0x7
	.byte	0xb7
	.4byte	0x2e9
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x4d
	.byte	0
	.uleb128 0x4
	.4byte	.LASF39
	.byte	0x7
	.byte	0xa1
	.4byte	0x2fa
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x7
	.4byte	.LASF40
	.byte	0x3
	.2byte	0x25d
	.4byte	0x30c
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x16
	.4byte	.LASF41
	.byte	0x1
	.byte	0xfa
	.byte	0x5
	.4byte	0x84
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x376
	.uleb128 0x6
	.4byte	.LVL37
	.4byte	0x670
	.uleb128 0x3
	.4byte	.LVL38
	.4byte	0x27f
	.4byte	0x346
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC3
	.byte	0
	.uleb128 0x6
	.4byte	.LVL39
	.4byte	0x509
	.uleb128 0x3
	.4byte	.LVL40
	.4byte	0x27f
	.4byte	0x363
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
	.uleb128 0x6
	.4byte	.LVL41
	.4byte	0x1a8
	.uleb128 0x6
	.4byte	.LVL42
	.4byte	0xb2
	.byte	0
	.uleb128 0x17
	.4byte	.LASF42
	.byte	0x1
	.byte	0xf4
	.byte	0x6
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3c7
	.uleb128 0x3
	.4byte	.LVL0
	.4byte	0xea
	.4byte	0x3a5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.byte	0
	.uleb128 0x8
	.4byte	.LVL1
	.4byte	0xc4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40038000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x5
	.byte	0x3
	.4byte	.LANCHOR0
	.byte	0
	.byte	0
	.uleb128 0x9
	.4byte	.LASF43
	.byte	0xe6
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x433
	.uleb128 0x3
	.4byte	.LVL29
	.4byte	0x13a
	.4byte	0x3fd
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x5
	.byte	0x3
	.4byte	adc0ss3_ISR
	.byte	0
	.uleb128 0x6
	.4byte	.LVL30
	.4byte	0x127
	.uleb128 0x3
	.4byte	.LVL31
	.4byte	0x116
	.4byte	0x41a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x8
	.byte	0x21
	.byte	0
	.uleb128 0x8
	.4byte	.LVL32
	.4byte	0x100
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40038000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.byte	0
	.byte	0
	.uleb128 0x9
	.4byte	.LASF44
	.byte	0xb8
	.4byte	.LFB3
	.4byte	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x509
	.uleb128 0x18
	.4byte	.LASF45
	.byte	0x1
	.byte	0xc8
	.byte	0xe
	.4byte	0x66
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0x3
	.4byte	.LVL19
	.4byte	0x2fa
	.4byte	0x473
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268434432
	.byte	0
	.uleb128 0x3
	.4byte	.LVL20
	.4byte	0x1b5
	.4byte	0x48d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x22
	.byte	0
	.uleb128 0x6
	.4byte	.LVL21
	.4byte	0x1a8
	.uleb128 0x3
	.4byte	.LVL24
	.4byte	0x27f
	.4byte	0x4ad
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.uleb128 0x6
	.4byte	.LVL25
	.4byte	0x1a8
	.uleb128 0x3
	.4byte	.LVL26
	.4byte	0x18c
	.4byte	0x4d0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0xff
	.byte	0
	.uleb128 0x3
	.4byte	.LVL27
	.4byte	0x171
	.4byte	0x4ef
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0xff
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x8
	.4byte	.LVL28
	.4byte	0x15b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40030000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0xff
	.byte	0
	.byte	0
	.uleb128 0x9
	.4byte	.LASF46
	.byte	0xa4
	.4byte	.LFB2
	.4byte	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x550
	.uleb128 0x3
	.4byte	.LVL33
	.4byte	0x1cb
	.4byte	0x534
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x2400540
	.byte	0
	.uleb128 0x6
	.4byte	.LVL34
	.4byte	0x550
	.uleb128 0x6
	.4byte	.LVL35
	.4byte	0x433
	.uleb128 0x19
	.4byte	.LVL36
	.4byte	0x3c7
	.byte	0
	.uleb128 0x9
	.4byte	.LASF47
	.byte	0x66
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x670
	.uleb128 0x3
	.4byte	.LVL9
	.4byte	0x27f
	.4byte	0x57b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.uleb128 0x3
	.4byte	.LVL10
	.4byte	0x2fa
	.4byte	0x58f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x3
	.4byte	.LVL11
	.4byte	0x268
	.4byte	0x5a3
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x3
	.4byte	.LVL12
	.4byte	0x24c
	.4byte	0x5bf
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40038000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x30
	.byte	0
	.uleb128 0x3
	.4byte	.LVL13
	.4byte	0x27f
	.4byte	0x5d6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC1
	.byte	0
	.uleb128 0x3
	.4byte	.LVL14
	.4byte	0x2fa
	.4byte	0x5ee
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268433404
	.byte	0
	.uleb128 0x3
	.4byte	.LVL15
	.4byte	0x236
	.4byte	0x60a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40024000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x38
	.byte	0
	.uleb128 0x3
	.4byte	.LVL16
	.4byte	0x215
	.4byte	0x630
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40038000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x35
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x53
	.uleb128 0x1
	.byte	0x30
	.byte	0
	.uleb128 0x3
	.4byte	.LVL17
	.4byte	0x1f4
	.4byte	0x657
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40038000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x53
	.uleb128 0x2
	.byte	0x8
	.byte	0x60
	.byte	0
	.uleb128 0x8
	.4byte	.LVL18
	.4byte	0x1dd
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40038000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x33
	.byte	0
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF48
	.byte	0x1
	.byte	0x46
	.byte	0x6
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x3
	.4byte	.LVL2
	.4byte	0x2fa
	.4byte	0x69a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268433408
	.byte	0
	.uleb128 0x3
	.4byte	.LVL3
	.4byte	0x2fa
	.4byte	0x6b2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268429312
	.byte	0
	.uleb128 0x3
	.4byte	.LVL4
	.4byte	0x2e9
	.4byte	0x6c5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x3
	.4byte	.LVL5
	.4byte	0x2e9
	.4byte	0x6da
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x3
	.byte	0xa
	.2byte	0x401
	.byte	0
	.uleb128 0x3
	.4byte	.LVL6
	.4byte	0x2d3
	.4byte	0x6f6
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
	.uleb128 0x3
	.4byte	.LVL7
	.4byte	0x2bd
	.4byte	0x712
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
	.uleb128 0x8
	.4byte	.LVL8
	.4byte	0x2a2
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
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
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
	.uleb128 0x4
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
	.uleb128 0x5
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
	.uleb128 0x6
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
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
	.uleb128 0x8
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
	.uleb128 0x9
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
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
	.uleb128 0xa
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
	.uleb128 0xb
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xe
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
	.uleb128 0xf
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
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
	.uleb128 0x11
	.uleb128 0x2e
	.byte	0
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x15
	.byte	0
	.uleb128 0x27
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x2e
	.byte	0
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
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
	.uleb128 0x17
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
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x34
	.byte	0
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
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x82
	.uleb128 0x19
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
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
	.byte	0
	.section	.debug_loclists,"",%progbits
	.4byte	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.Ldebug_loc0:
.LVUS0:
	.uleb128 .LVU50
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU52
.LLST0:
	.byte	0x6
	.4byte	.LVL22
	.byte	0x4
	.uleb128 .LVL22-.LVL22
	.uleb128 .LVL23-.LVL22
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL23-.LVL22
	.uleb128 .LVL24-1-.LVL22
	.uleb128 0x1
	.byte	0x51
	.byte	0
.Ldebug_loc3:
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
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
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
.LLRL1:
	.byte	0x7
	.4byte	.Ltext0
	.uleb128 .Letext0-.Ltext0
	.byte	0x7
	.4byte	.LFB6
	.uleb128 .LFE6-.LFB6
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF43:
	.ascii	"initInterrupts\000"
.LASF39:
	.ascii	"GPIOPinConfigure\000"
.LASF27:
	.ascii	"ADCSequenceEnable\000"
.LASF48:
	.ascii	"ConfigureUART\000"
.LASF51:
	.ascii	"/home/armaan/Fun-CS/Embedded/Lab2\000"
.LASF24:
	.ascii	"SysCtlClockGet\000"
.LASF50:
	.ascii	"lab2.c\000"
.LASF45:
	.ascii	"systemClk\000"
.LASF13:
	.ascii	"ui32Value\000"
.LASF26:
	.ascii	"SysCtlClockSet\000"
.LASF22:
	.ascii	"TimerLoadSet\000"
.LASF47:
	.ascii	"initADC0SS3\000"
.LASF40:
	.ascii	"SysCtlPeripheralEnable\000"
.LASF6:
	.ascii	"unsigned char\000"
.LASF49:
	.ascii	"GNU C99 13.2.1 20231009 -mcpu=cortex-m4 -mthumb -mf"
	.ascii	"pu=fpv4-sp-d16 -mfloat-abi=hard -march=armv7e-m+fp "
	.ascii	"-ggdb -Os -std=c99 -ffreestanding\000"
.LASF30:
	.ascii	"GPIOPinTypeADC\000"
.LASF9:
	.ascii	"long unsigned int\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF12:
	.ascii	"clkConfig\000"
.LASF46:
	.ascii	"initHardware\000"
.LASF28:
	.ascii	"ADCSequenceStepConfigure\000"
.LASF42:
	.ascii	"adc0ss3_ISR\000"
.LASF25:
	.ascii	"TimerConfigure\000"
.LASF34:
	.ascii	"UARTprintf\000"
.LASF17:
	.ascii	"IntEnable\000"
.LASF41:
	.ascii	"main\000"
.LASF16:
	.ascii	"ADCIntEnable\000"
.LASF44:
	.ascii	"initT0A\000"
.LASF11:
	.ascii	"unsigned int\000"
.LASF36:
	.ascii	"UARTStdioConfig\000"
.LASF10:
	.ascii	"long long unsigned int\000"
.LASF5:
	.ascii	"uint8_t\000"
.LASF23:
	.ascii	"IntMasterEnable\000"
.LASF32:
	.ascii	"ADCClockConfigGet\000"
.LASF15:
	.ascii	"ADCIntClear\000"
.LASF4:
	.ascii	"int32_t\000"
.LASF14:
	.ascii	"SysCtlDelay\000"
.LASF3:
	.ascii	"long long int\000"
.LASF37:
	.ascii	"UARTClockSourceSet\000"
.LASF35:
	.ascii	"char\000"
.LASF1:
	.ascii	"short int\000"
.LASF21:
	.ascii	"TimerControlTrigger\000"
.LASF33:
	.ascii	"SysCtlPeripheralReady\000"
.LASF8:
	.ascii	"uint32_t\000"
.LASF2:
	.ascii	"long int\000"
.LASF0:
	.ascii	"signed char\000"
.LASF38:
	.ascii	"GPIOPinTypeUART\000"
.LASF18:
	.ascii	"_Bool\000"
.LASF20:
	.ascii	"TimerEnable\000"
.LASF29:
	.ascii	"ADCSequenceConfigure\000"
.LASF19:
	.ascii	"ADCIntRegister\000"
.LASF31:
	.ascii	"ADCSequenceDataGet\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
