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
	.loc 1 255 24 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 258 4 view .LVU1
	.loc 1 255 24 is_stmt 0 view .LVU2
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 258 14 view .LVU3
	ldr	r0, .L6
	movs	r1, #3
	bl	ADCSequenceUnderflow
.LVL0:
	.loc 1 259 5 is_stmt 1 view .LVU4
	.loc 1 259 8 is_stmt 0 view .LVU5
	cbz	r0, .L2
	.loc 1 261 9 is_stmt 1 view .LVU6
	movs	r2, #14
	ldr	r0, .L6+4
.LVL1:
	.loc 1 261 9 is_stmt 0 view .LVU7
	mov	r1, r2
	bl	GPIOPinWrite
.LVL2:
	.loc 1 263 9 is_stmt 1 view .LVU8
	ldr	r0, .L6
	movs	r1, #3
	bl	ADCSequenceUnderflowClear
.LVL3:
.L2:
	.loc 1 265 5 view .LVU9
	ldr	r0, .L6
	movs	r1, #3
	bl	ADCIntClear
.LVL4:
	.loc 1 266 5 view .LVU10
	.loc 1 267 1 is_stmt 0 view .LVU11
	pop	{r3, lr}
	.cfi_restore 14
	.cfi_restore 3
	.cfi_def_cfa_offset 0
	.loc 1 266 5 view .LVU12
	ldr	r2, .L6+8
	ldr	r0, .L6
	movs	r1, #3
	b	ADCSequenceDataGet
.LVL5:
.L7:
	.align	2
.L6:
	.word	1073971200
	.word	1073893376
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
	.loc 1 72 26 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 76 5 view .LVU14
	.loc 1 72 26 is_stmt 0 view .LVU15
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 76 5 view .LVU16
	ldr	r0, .L9
	bl	SysCtlPeripheralEnable
.LVL6:
	.loc 1 81 5 is_stmt 1 view .LVU17
	ldr	r0, .L9+4
	bl	SysCtlPeripheralEnable
.LVL7:
	.loc 1 86 5 view .LVU18
	movs	r0, #1
	bl	GPIOPinConfigure
.LVL8:
	.loc 1 87 5 view .LVU19
	movw	r0, #1025
	bl	GPIOPinConfigure
.LVL9:
	.loc 1 88 5 view .LVU20
	movs	r1, #3
	mov	r0, #1073758208
	bl	GPIOPinTypeUART
.LVL10:
	.loc 1 93 5 view .LVU21
	ldr	r0, .L9+8
	movs	r1, #5
	bl	UARTClockSourceSet
.LVL11:
	.loc 1 98 5 view .LVU22
	.loc 1 99 1 is_stmt 0 view .LVU23
	pop	{r3, lr}
	.cfi_restore 14
	.cfi_restore 3
	.cfi_def_cfa_offset 0
	.loc 1 98 5 view .LVU24
	ldr	r2, .L9+12
	mov	r1, #115200
	movs	r0, #0
	b	UARTStdioConfig
.LVL12:
.L10:
	.align	2
.L9:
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
	.loc 1 104 20 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 105 5 view .LVU26
	.loc 1 104 20 is_stmt 0 view .LVU27
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	.loc 1 105 5 view .LVU28
	ldr	r0, .L15
	.loc 1 109 13 discriminator 1 view .LVU29
	ldr	r4, .L15+4
	.loc 1 105 5 view .LVU30
	bl	UARTprintf
.LVL13:
	.loc 1 108 5 is_stmt 1 view .LVU31
	ldr	r0, .L15+4
	bl	SysCtlPeripheralEnable
.LVL14:
	.loc 1 109 5 view .LVU32
.L12:
	.loc 1 110 5 view .LVU33
	.loc 1 109 12 discriminator 1 view .LVU34
	.loc 1 109 13 is_stmt 0 discriminator 1 view .LVU35
	mov	r0, r4
	bl	SysCtlPeripheralReady
.LVL15:
	.loc 1 109 12 discriminator 1 view .LVU36
	cmp	r0, #0
	beq	.L12
	.loc 1 111 5 is_stmt 1 view .LVU37
	.loc 1 111 17 is_stmt 0 view .LVU38
	movs	r1, #0
	ldr	r0, .L15+8
	bl	ADCClockConfigGet
.LVL16:
	.loc 1 111 15 discriminator 1 view .LVU39
	ldr	r3, .L15+12
	str	r0, [r3, #4]
	.loc 1 120 5 is_stmt 1 view .LVU40
	ldr	r1, [r3, #4]
	ldr	r0, .L15+16
	bl	UARTprintf
.LVL17:
	.loc 1 122 5 view .LVU41
	ldr	r0, .L15+20
	bl	SysCtlPeripheralEnable
.LVL18:
	.loc 1 125 5 view .LVU42
	ldr	r0, .L15+24
	movs	r1, #8
	bl	GPIOPinTypeADC
.LVL19:
	.loc 1 131 5 view .LVU43
	ldr	r0, .L15+8
	movs	r3, #0
	movs	r2, #5
	movs	r1, #3
	bl	ADCSequenceConfigure
.LVL20:
	.loc 1 159 5 view .LVU44
	ldr	r0, .L15+8
	movs	r1, #3
	movs	r3, #224
	movs	r2, #0
	bl	ADCSequenceStepConfigure
.LVL21:
	.loc 1 163 5 view .LVU45
	.loc 1 164 1 is_stmt 0 view .LVU46
	pop	{r4, lr}
	.cfi_restore 14
	.cfi_restore 4
	.cfi_def_cfa_offset 0
	.loc 1 163 5 view .LVU47
	ldr	r0, .L15+8
	movs	r1, #3
	b	ADCSequenceEnable
.LVL22:
.L16:
	.align	2
.L15:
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
	.loc 1 192 16 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 193 5 view .LVU49
	.loc 1 192 16 is_stmt 0 view .LVU50
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	.loc 1 202 5 view .LVU51
	ldr	r4, .L18
	.loc 1 193 5 view .LVU52
	ldr	r0, .L18+4
	bl	SysCtlPeripheralEnable
.LVL23:
	.loc 1 202 5 is_stmt 1 view .LVU53
	movs	r1, #34
	mov	r0, r4
	bl	TimerConfigure
.LVL24:
	.loc 1 208 5 view .LVU54
	.loc 1 208 26 is_stmt 0 view .LVU55
	bl	SysCtlClockGet
.LVL25:
	mov	r1, r0
.LVL26:
	.loc 1 209 5 is_stmt 1 view .LVU56
	ldr	r0, .L18+8
.LVL27:
	.loc 1 209 5 is_stmt 0 view .LVU57
	bl	UARTprintf
.LVL28:
	.loc 1 225 5 is_stmt 1 view .LVU58
	mov	r0, r4
	movs	r2, #80
	movs	r1, #255
	bl	TimerLoadSet
.LVL29:
	.loc 1 228 5 view .LVU59
	mov	r0, r4
	movs	r1, #255
	movs	r2, #1
	bl	TimerControlTrigger
.LVL30:
	.loc 1 233 5 view .LVU60
	mov	r0, r4
	movs	r1, #255
	.loc 1 234 1 is_stmt 0 view .LVU61
	pop	{r4, lr}
	.cfi_restore 14
	.cfi_restore 4
	.cfi_def_cfa_offset 0
	.loc 1 233 5 view .LVU62
	b	TimerEnable
.LVL31:
.L19:
	.align	2
.L18:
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
	.loc 1 240 23 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 242 5 view .LVU64
	.loc 1 240 23 is_stmt 0 view .LVU65
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 4, -8
	.cfi_offset 14, -4
	.loc 1 242 5 view .LVU66
	ldr	r4, .L21
	ldr	r2, .L21+4
	movs	r1, #3
	mov	r0, r4
	bl	ADCIntRegister
.LVL32:
	.loc 1 244 5 is_stmt 1 view .LVU67
	bl	IntMasterEnable
.LVL33:
	.loc 1 251 5 view .LVU68
	movs	r0, #33
	bl	IntEnable
.LVL34:
	.loc 1 252 5 view .LVU69
	mov	r0, r4
	movs	r1, #3
	.loc 1 253 1 is_stmt 0 view .LVU70
	pop	{r4, lr}
	.cfi_restore 14
	.cfi_restore 4
	.cfi_def_cfa_offset 0
	.loc 1 252 5 view .LVU71
	b	ADCIntEnable
.LVL35:
.L22:
	.align	2
.L21:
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
	.loc 1 166 21 is_stmt 1 view -0
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 173 5 view .LVU73
	.loc 1 166 21 is_stmt 0 view .LVU74
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 173 5 view .LVU75
	ldr	r0, .L24
	bl	SysCtlClockSet
.LVL36:
	.loc 1 179 5 is_stmt 1 view .LVU76
	ldr	r0, .L24+4
	bl	SysCtlPeripheralEnable
.LVL37:
	.loc 1 181 5 view .LVU77
	ldr	r0, .L24+8
	movs	r1, #14
	bl	GPIOPinTypeGPIOOutput
.LVL38:
	.loc 1 184 5 view .LVU78
	bl	initADC0SS3
.LVL39:
	.loc 1 185 5 view .LVU79
	bl	initT0A
.LVL40:
	.loc 1 186 5 view .LVU80
	.loc 1 187 1 is_stmt 0 view .LVU81
	pop	{r3, lr}
	.cfi_restore 14
	.cfi_restore 3
	.cfi_def_cfa_offset 0
	.loc 1 186 5 view .LVU82
	b	initInterrupts
.LVL41:
.L25:
	.align	2
.L24:
	.word	37750080
	.word	-268433403
	.word	1073893376
	.cfi_endproc
.LFE2:
	.size	initHardware, .-initHardware
	.section	.rodata.str1.1
.LC3:
	.ascii	"uartprintf testing\012\000"
.LC4:
	.ascii	"ADC: %d\012\000"
.LC5:
	.ascii	"Temp: %d\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
.LFB6:
	.loc 1 270 12 is_stmt 1 view -0
	.cfi_startproc
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.loc 1 271 5 view .LVU84
	.loc 1 270 12 is_stmt 0 view .LVU85
	push	{r3, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset 3, -8
	.cfi_offset 14, -4
	.loc 1 271 5 view .LVU86
	bl	ConfigureUART
.LVL42:
	.loc 1 274 5 is_stmt 1 view .LVU87
	ldr	r0, .L28
	.loc 1 280 9 is_stmt 0 view .LVU88
	ldr	r4, .L28+4
	ldr	r6, .L28+8
	.loc 1 282 9 discriminator 1 view .LVU89
	ldr	r5, .L28+12
	.loc 1 274 5 view .LVU90
	bl	UARTprintf
.LVL43:
	.loc 1 276 5 is_stmt 1 view .LVU91
	bl	initHardware
.LVL44:
.L27:
	.loc 1 278 5 view .LVU92
	.loc 1 280 9 view .LVU93
	ldr	r1, [r4]
	mov	r0, r6
	bl	UARTprintf
.LVL45:
	.loc 1 281 9 view .LVU94
	.loc 1 281 41 is_stmt 0 view .LVU95
	ldr	r3, [r4]
	movw	r2, #2475
	muls	r3, r2, r3
	.loc 1 281 32 view .LVU96
	movw	r1, #1475
	sub	r1, r1, r3, lsr #12
	.loc 1 282 9 discriminator 1 view .LVU97
	mov	r0, r5
	.loc 1 281 63 view .LVU98
	movs	r3, #10
	udiv	r1, r1, r3
	.loc 1 281 24 view .LVU99
	str	r1, [r4, #8]
	.loc 1 282 9 is_stmt 1 discriminator 1 view .LVU100
	bl	UARTprintf
.LVL46:
	.loc 1 278 11 view .LVU101
	b	.L27
.L29:
	.align	2
.L28:
	.word	.LC3
	.word	.LANCHOR0
	.word	.LC4
	.word	.LC5
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.global	ui32TempValueC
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
	.type	ui32TempValueC, %object
	.size	ui32TempValueC, 4
ui32TempValueC:
	.space	4
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "/home/armaan/ti/tivaware/driverlib/adc.h"
	.file 4 "/home/armaan/ti/tivaware/driverlib/gpio.h"
	.file 5 "/home/armaan/ti/tivaware/driverlib/interrupt.h"
	.file 6 "/home/armaan/ti/tivaware/driverlib/timer.h"
	.file 7 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
	.file 8 "/home/armaan/ti/tivaware/utils/uartstdio.h"
	.file 9 "/home/armaan/ti/tivaware/driverlib/uart.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x835
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0xe
	.4byte	.LASF53
	.byte	0xc
	.4byte	.LASF54
	.4byte	.LASF55
	.4byte	.LLRL2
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
	.uleb128 0xb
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
	.uleb128 0xb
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
	.uleb128 0xb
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
	.byte	0x67
	.4byte	0x71
	.uleb128 0x5
	.byte	0x3
	.4byte	clkConfig
	.uleb128 0xd
	.4byte	.LASF13
	.byte	0xbe
	.4byte	0x71
	.uleb128 0x5
	.byte	0x3
	.4byte	ui32Value
	.uleb128 0x11
	.4byte	.LASF14
	.byte	0x1
	.2byte	0x10d
	.byte	0xa
	.4byte	0x66
	.uleb128 0x5
	.byte	0x3
	.4byte	ui32TempValueC
	.uleb128 0x9
	.4byte	.LASF18
	.byte	0x3
	.2byte	0x10f
	.byte	0x10
	.4byte	0x34
	.4byte	0xe6
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0xe6
	.byte	0
	.uleb128 0xc
	.4byte	0x66
	.uleb128 0x4
	.4byte	.LASF15
	.byte	0x3
	.byte	0xff
	.4byte	0x101
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x6
	.4byte	.LASF16
	.byte	0x3
	.2byte	0x10d
	.4byte	0x118
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF17
	.byte	0x4
	.byte	0xa0
	.4byte	0x133
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x4d
	.uleb128 0x2
	.4byte	0x4d
	.byte	0
	.uleb128 0x9
	.4byte	.LASF19
	.byte	0x3
	.2byte	0x10b
	.byte	0x10
	.4byte	0x34
	.4byte	0x14f
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF20
	.byte	0x3
	.byte	0xfc
	.4byte	0x165
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF21
	.byte	0x5
	.byte	0x4c
	.4byte	0x176
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x12
	.4byte	.LASF27
	.byte	0x5
	.byte	0x43
	.byte	0xc
	.4byte	0x182
	.uleb128 0x5
	.byte	0x1
	.byte	0x2
	.4byte	.LASF22
	.uleb128 0x4
	.4byte	.LASF23
	.byte	0x3
	.byte	0xf8
	.4byte	0x1a4
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x1a4
	.byte	0
	.uleb128 0xc
	.4byte	0x1a9
	.uleb128 0x13
	.uleb128 0x4
	.4byte	.LASF24
	.byte	0x6
	.byte	0xf5
	.4byte	0x1c0
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF25
	.byte	0x6
	.byte	0xfa
	.4byte	0x1db
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x182
	.byte	0
	.uleb128 0x6
	.4byte	.LASF26
	.byte	0x6
	.2byte	0x10a
	.4byte	0x1f7
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x14
	.4byte	.LASF28
	.byte	0x7
	.2byte	0x27b
	.byte	0x11
	.4byte	0x66
	.uleb128 0x4
	.4byte	.LASF29
	.byte	0x6
	.byte	0xf7
	.4byte	0x21a
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF30
	.byte	0x4
	.byte	0xab
	.4byte	0x230
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x4d
	.byte	0
	.uleb128 0x6
	.4byte	.LASF31
	.byte	0x7
	.2byte	0x27a
	.4byte	0x242
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x6
	.4byte	.LASF32
	.byte	0x3
	.2byte	0x100
	.4byte	0x259
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x6
	.4byte	.LASF33
	.byte	0x3
	.2byte	0x104
	.4byte	0x27a
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x6
	.4byte	.LASF34
	.byte	0x3
	.2byte	0x102
	.4byte	0x29b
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
	.4byte	.LASF35
	.byte	0x4
	.byte	0xa2
	.4byte	0x2b1
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x4d
	.byte	0
	.uleb128 0x9
	.4byte	.LASF36
	.byte	0x3
	.2byte	0x121
	.byte	0x11
	.4byte	0x66
	.4byte	0x2cd
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0xe6
	.byte	0
	.uleb128 0x9
	.4byte	.LASF37
	.byte	0x7
	.2byte	0x259
	.byte	0xc
	.4byte	0x182
	.4byte	0x2e4
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF38
	.byte	0x8
	.byte	0x41
	.4byte	0x2f6
	.uleb128 0x2
	.4byte	0x2f6
	.uleb128 0x15
	.byte	0
	.uleb128 0xc
	.4byte	0x302
	.uleb128 0x5
	.byte	0x1
	.byte	0x8
	.4byte	.LASF39
	.uleb128 0x16
	.4byte	0x2fb
	.uleb128 0x4
	.4byte	.LASF40
	.byte	0x8
	.byte	0x3d
	.4byte	0x322
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF41
	.byte	0x9
	.byte	0xef
	.4byte	0x338
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x4
	.4byte	.LASF42
	.byte	0x4
	.byte	0xb7
	.4byte	0x34e
	.uleb128 0x2
	.4byte	0x66
	.uleb128 0x2
	.4byte	0x4d
	.byte	0
	.uleb128 0x4
	.4byte	.LASF43
	.byte	0x4
	.byte	0xa1
	.4byte	0x35f
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x6
	.4byte	.LASF44
	.byte	0x7
	.2byte	0x25d
	.4byte	0x371
	.uleb128 0x2
	.4byte	0x66
	.byte	0
	.uleb128 0x17
	.4byte	.LASF45
	.byte	0x1
	.2byte	0x10e
	.byte	0x5
	.4byte	0x84
	.4byte	.LFB6
	.4byte	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3da
	.uleb128 0x7
	.4byte	.LVL42
	.4byte	0x775
	.uleb128 0x3
	.4byte	.LVL43
	.4byte	0x2e4
	.4byte	0x3ac
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC3
	.byte	0
	.uleb128 0x7
	.4byte	.LVL44
	.4byte	0x5da
	.uleb128 0x3
	.4byte	.LVL45
	.4byte	0x2e4
	.4byte	0x3c9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x18
	.4byte	.LVL46
	.4byte	0x2e4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x19
	.4byte	.LASF46
	.byte	0x1
	.byte	0xff
	.byte	0x6
	.4byte	.LFB5
	.4byte	.LFE5-.LFB5
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x49b
	.uleb128 0x1a
	.ascii	"uf\000"
	.byte	0x1
	.2byte	0x102
	.byte	0x9
	.4byte	0x182
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0x3
	.4byte	.LVL0
	.4byte	0x133
	.4byte	0x420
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
	.uleb128 0x3
	.4byte	.LVL2
	.4byte	0x118
	.4byte	0x441
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40025000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x3e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x3e
	.byte	0
	.uleb128 0x3
	.4byte	.LVL3
	.4byte	0x101
	.4byte	0x45d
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
	.uleb128 0x3
	.4byte	.LVL4
	.4byte	0xeb
	.4byte	0x479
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
	.uleb128 0x8
	.4byte	.LVL5
	.4byte	0xc5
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
	.uleb128 0xa
	.4byte	.LASF47
	.byte	0xf0
	.4byte	.LFB4
	.4byte	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x507
	.uleb128 0x3
	.4byte	.LVL32
	.4byte	0x189
	.4byte	0x4d1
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
	.uleb128 0x7
	.4byte	.LVL33
	.4byte	0x176
	.uleb128 0x3
	.4byte	.LVL34
	.4byte	0x165
	.4byte	0x4ee
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x8
	.byte	0x21
	.byte	0
	.uleb128 0x8
	.4byte	.LVL35
	.4byte	0x14f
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
	.uleb128 0xa
	.4byte	.LASF48
	.byte	0xc0
	.4byte	.LFB3
	.4byte	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5da
	.uleb128 0x1b
	.4byte	.LASF49
	.byte	0x1
	.byte	0xd0
	.byte	0xe
	.4byte	0x66
	.4byte	.LLST1
	.4byte	.LVUS1
	.uleb128 0x3
	.4byte	.LVL23
	.4byte	0x35f
	.4byte	0x547
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268434432
	.byte	0
	.uleb128 0x3
	.4byte	.LVL24
	.4byte	0x204
	.4byte	0x561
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
	.uleb128 0x7
	.4byte	.LVL25
	.4byte	0x1f7
	.uleb128 0x3
	.4byte	.LVL28
	.4byte	0x2e4
	.4byte	0x581
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.uleb128 0x3
	.4byte	.LVL29
	.4byte	0x1db
	.4byte	0x5a1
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
	.uleb128 0x2
	.byte	0x8
	.byte	0x50
	.byte	0
	.uleb128 0x3
	.4byte	.LVL30
	.4byte	0x1c0
	.4byte	0x5c0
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
	.4byte	.LVL31
	.4byte	0x1aa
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
	.uleb128 0xa
	.4byte	.LASF50
	.byte	0xa6
	.4byte	.LFB2
	.4byte	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x655
	.uleb128 0x3
	.4byte	.LVL36
	.4byte	0x230
	.4byte	0x605
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x2400540
	.byte	0
	.uleb128 0x3
	.4byte	.LVL37
	.4byte	0x35f
	.4byte	0x61d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268433403
	.byte	0
	.uleb128 0x3
	.4byte	.LVL38
	.4byte	0x21a
	.4byte	0x639
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0xc
	.4byte	0x40025000
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x3e
	.byte	0
	.uleb128 0x7
	.4byte	.LVL39
	.4byte	0x655
	.uleb128 0x7
	.4byte	.LVL40
	.4byte	0x507
	.uleb128 0x1c
	.4byte	.LVL41
	.4byte	0x49b
	.byte	0
	.uleb128 0xa
	.4byte	.LASF51
	.byte	0x68
	.4byte	.LFB1
	.4byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x775
	.uleb128 0x3
	.4byte	.LVL13
	.4byte	0x2e4
	.4byte	0x680
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.uleb128 0x3
	.4byte	.LVL14
	.4byte	0x35f
	.4byte	0x694
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x3
	.4byte	.LVL15
	.4byte	0x2cd
	.4byte	0x6a8
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x3
	.4byte	.LVL16
	.4byte	0x2b1
	.4byte	0x6c4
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
	.4byte	.LVL17
	.4byte	0x2e4
	.4byte	0x6db
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC1
	.byte	0
	.uleb128 0x3
	.4byte	.LVL18
	.4byte	0x35f
	.4byte	0x6f3
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268433404
	.byte	0
	.uleb128 0x3
	.4byte	.LVL19
	.4byte	0x29b
	.4byte	0x70f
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
	.4byte	.LVL20
	.4byte	0x27a
	.4byte	0x735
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
	.4byte	.LVL21
	.4byte	0x259
	.4byte	0x75c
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
	.byte	0xe0
	.byte	0
	.uleb128 0x8
	.4byte	.LVL22
	.4byte	0x242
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
	.uleb128 0x1d
	.4byte	.LASF52
	.byte	0x1
	.byte	0x48
	.byte	0x6
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x3
	.4byte	.LVL6
	.4byte	0x35f
	.4byte	0x79f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268433408
	.byte	0
	.uleb128 0x3
	.4byte	.LVL7
	.4byte	0x35f
	.4byte	0x7b7
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x6
	.byte	0x11
	.sleb128 -268429312
	.byte	0
	.uleb128 0x3
	.4byte	.LVL8
	.4byte	0x34e
	.4byte	0x7ca
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x3
	.4byte	.LVL9
	.4byte	0x34e
	.4byte	0x7df
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x50
	.uleb128 0x3
	.byte	0xa
	.2byte	0x401
	.byte	0
	.uleb128 0x3
	.4byte	.LVL10
	.4byte	0x338
	.4byte	0x7fb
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
	.4byte	.LVL11
	.4byte	0x322
	.4byte	0x817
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
	.4byte	.LVL12
	.4byte	0x307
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
	.uleb128 0x7
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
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
	.uleb128 0xa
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
	.uleb128 0xb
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.uleb128 0x13
	.uleb128 0x15
	.byte	0
	.uleb128 0x27
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x14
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
	.uleb128 0x15
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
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
	.uleb128 0x5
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
	.uleb128 0x18
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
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
	.uleb128 0x1a
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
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
	.uleb128 0x1b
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
	.uleb128 0x1c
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
	.uleb128 0x1d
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
	.uleb128 .LVU4
	.uleb128 .LVU7
.LLST0:
	.byte	0x8
	.4byte	.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x5
	.byte	0x70
	.sleb128 0
	.byte	0x30
	.byte	0x2e
	.byte	0x9f
	.byte	0
.LVUS1:
	.uleb128 .LVU56
	.uleb128 .LVU57
	.uleb128 .LVU57
	.uleb128 .LVU58
.LLST1:
	.byte	0x6
	.4byte	.LVL26
	.byte	0x4
	.uleb128 .LVL26-.LVL26
	.uleb128 .LVL27-.LVL26
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL27-.LVL26
	.uleb128 .LVL28-1-.LVL26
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
.LLRL2:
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
.LASF19:
	.ascii	"ADCSequenceUnderflow\000"
.LASF32:
	.ascii	"ADCSequenceEnable\000"
.LASF52:
	.ascii	"ConfigureUART\000"
.LASF55:
	.ascii	"/home/armaan/Fun-CS/Embedded/Lab2\000"
.LASF28:
	.ascii	"SysCtlClockGet\000"
.LASF54:
	.ascii	"lab2.c\000"
.LASF49:
	.ascii	"systemClk\000"
.LASF17:
	.ascii	"GPIOPinWrite\000"
.LASF13:
	.ascii	"ui32Value\000"
.LASF31:
	.ascii	"SysCtlClockSet\000"
.LASF26:
	.ascii	"TimerLoadSet\000"
.LASF51:
	.ascii	"initADC0SS3\000"
.LASF44:
	.ascii	"SysCtlPeripheralEnable\000"
.LASF6:
	.ascii	"unsigned char\000"
.LASF53:
	.ascii	"GNU C99 13.2.1 20231009 -mcpu=cortex-m4 -mthumb -mf"
	.ascii	"pu=fpv4-sp-d16 -mfloat-abi=hard -march=armv7e-m+fp "
	.ascii	"-ggdb -Os -std=c99 -ffreestanding\000"
.LASF35:
	.ascii	"GPIOPinTypeADC\000"
.LASF16:
	.ascii	"ADCSequenceUnderflowClear\000"
.LASF9:
	.ascii	"long unsigned int\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF12:
	.ascii	"clkConfig\000"
.LASF50:
	.ascii	"initHardware\000"
.LASF30:
	.ascii	"GPIOPinTypeGPIOOutput\000"
.LASF46:
	.ascii	"adc0ss3_ISR\000"
.LASF23:
	.ascii	"ADCIntRegister\000"
.LASF29:
	.ascii	"TimerConfigure\000"
.LASF38:
	.ascii	"UARTprintf\000"
.LASF21:
	.ascii	"IntEnable\000"
.LASF45:
	.ascii	"main\000"
.LASF20:
	.ascii	"ADCIntEnable\000"
.LASF43:
	.ascii	"GPIOPinConfigure\000"
.LASF48:
	.ascii	"initT0A\000"
.LASF11:
	.ascii	"unsigned int\000"
.LASF40:
	.ascii	"UARTStdioConfig\000"
.LASF10:
	.ascii	"long long unsigned int\000"
.LASF5:
	.ascii	"uint8_t\000"
.LASF27:
	.ascii	"IntMasterEnable\000"
.LASF36:
	.ascii	"ADCClockConfigGet\000"
.LASF15:
	.ascii	"ADCIntClear\000"
.LASF4:
	.ascii	"int32_t\000"
.LASF47:
	.ascii	"initInterrupts\000"
.LASF3:
	.ascii	"long long int\000"
.LASF41:
	.ascii	"UARTClockSourceSet\000"
.LASF39:
	.ascii	"char\000"
.LASF1:
	.ascii	"short int\000"
.LASF25:
	.ascii	"TimerControlTrigger\000"
.LASF37:
	.ascii	"SysCtlPeripheralReady\000"
.LASF8:
	.ascii	"uint32_t\000"
.LASF2:
	.ascii	"long int\000"
.LASF33:
	.ascii	"ADCSequenceStepConfigure\000"
.LASF0:
	.ascii	"signed char\000"
.LASF42:
	.ascii	"GPIOPinTypeUART\000"
.LASF22:
	.ascii	"_Bool\000"
.LASF24:
	.ascii	"TimerEnable\000"
.LASF34:
	.ascii	"ADCSequenceConfigure\000"
.LASF14:
	.ascii	"ui32TempValueC\000"
.LASF18:
	.ascii	"ADCSequenceDataGet\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
