# 0 "lab2.c"
# 1 "/home/armaan/Fun-CS/Embedded/Lab2//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "lab2.c"
# 52 "lab2.c"
# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdarg.h" 1 3 4
# 40 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdarg.h" 3 4

# 40 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdarg.h" 3 4
typedef __builtin_va_list __gnuc_va_list;
# 103 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdarg.h" 3 4
typedef __gnuc_va_list va_list;
# 53 "lab2.c" 2
# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdbool.h" 1 3 4
# 54 "lab2.c" 2
# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h" 1 3 4
# 34 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h" 3 4
typedef signed char int8_t;


typedef short int int16_t;


typedef long int int32_t;


typedef long long int int64_t;


typedef unsigned char uint8_t;


typedef short unsigned int uint16_t;


typedef long unsigned int uint32_t;


typedef long long unsigned int uint64_t;




typedef signed char int_least8_t;
typedef short int int_least16_t;
typedef long int int_least32_t;
typedef long long int int_least64_t;
typedef unsigned char uint_least8_t;
typedef short unsigned int uint_least16_t;
typedef long unsigned int uint_least32_t;
typedef long long unsigned int uint_least64_t;



typedef int int_fast8_t;
typedef int int_fast16_t;
typedef int int_fast32_t;
typedef long long int int_fast64_t;
typedef unsigned int uint_fast8_t;
typedef unsigned int uint_fast16_t;
typedef unsigned int uint_fast32_t;
typedef long long unsigned int uint_fast64_t;




typedef int intptr_t;


typedef unsigned int uintptr_t;




typedef long long int intmax_t;
typedef long long unsigned int uintmax_t;
# 55 "lab2.c" 2

# 1 "/home/armaan/ti/tivaware/driverlib/gpio.h" 1
# 140 "/home/armaan/ti/tivaware/driverlib/gpio.h"

# 140 "/home/armaan/ti/tivaware/driverlib/gpio.h"
extern void GPIODirModeSet(uint32_t ui32Port, uint8_t ui8Pins,
                           uint32_t ui32PinIO);
extern uint32_t GPIODirModeGet(uint32_t ui32Port, uint8_t ui8Pin);
extern void GPIOIntTypeSet(uint32_t ui32Port, uint8_t ui8Pins,
                           uint32_t ui32IntType);
extern uint32_t GPIOIntTypeGet(uint32_t ui32Port, uint8_t ui8Pin);
extern void GPIOPadConfigSet(uint32_t ui32Port, uint8_t ui8Pins,
                             uint32_t ui32Strength, uint32_t ui32PadType);
extern void GPIOPadConfigGet(uint32_t ui32Port, uint8_t ui8Pin,
                             uint32_t *pui32Strength, uint32_t *pui32PadType);
extern void GPIOIntEnable(uint32_t ui32Port, uint32_t ui32IntFlags);
extern void GPIOIntDisable(uint32_t ui32Port, uint32_t ui32IntFlags);
extern uint32_t GPIOIntStatus(uint32_t ui32Port, 
# 152 "/home/armaan/ti/tivaware/driverlib/gpio.h" 3 4
                                                _Bool 
# 152 "/home/armaan/ti/tivaware/driverlib/gpio.h"
                                                     bMasked);
extern void GPIOIntClear(uint32_t ui32Port, uint32_t ui32IntFlags);
extern void GPIOIntRegister(uint32_t ui32Port, void (*pfnIntHandler)(void));
extern void GPIOIntUnregister(uint32_t ui32Port);
extern void GPIOIntRegisterPin(uint32_t ui32Port, uint32_t ui32Pin,
                               void (*pfnIntHandler)(void));
extern void GPIOIntUnregisterPin(uint32_t ui32Port, uint32_t ui32Pin);
extern int32_t GPIOPinRead(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinWrite(uint32_t ui32Port, uint8_t ui8Pins, uint8_t ui8Val);
extern void GPIOPinConfigure(uint32_t ui32PinConfig);
extern void GPIOPinTypeADC(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeCAN(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeComparator(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeComparatorOutput(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeDIVSCLK(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeEPI(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeEthernetLED(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeEthernetMII(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeGPIOInput(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeGPIOOutput(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeGPIOOutputOD(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeHibernateRTCCLK(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeI2C(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeI2CSCL(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeLCD(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeOneWire(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypePWM(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeQEI(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeSSI(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeTimer(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeTrace(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeUART(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeUSBAnalog(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeUSBDigital(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeWakeHigh(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOPinTypeWakeLow(uint32_t ui32Port, uint8_t ui8Pins);
extern uint32_t GPIOPinWakeStatus(uint32_t ui32Port);
extern void GPIODMATriggerEnable(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIODMATriggerDisable(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOADCTriggerEnable(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOADCTriggerDisable(uint32_t ui32Port, uint8_t ui8Pins);
extern void GPIOUnlockPin(uint32_t ui32Port, uint8_t ui8Pins);
# 57 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/driverlib/pin_map.h" 1
# 58 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/driverlib/rom_map.h" 1
# 59 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 1
# 597 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
extern uint32_t SysCtlSRAMSizeGet(void);
extern uint32_t SysCtlFlashSizeGet(void);
extern uint32_t SysCtlFlashSectorSizeGet(void);
extern 
# 600 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
      _Bool 
# 600 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
           SysCtlPeripheralPresent(uint32_t ui32Peripheral);
extern 
# 601 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
      _Bool 
# 601 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
           SysCtlPeripheralReady(uint32_t ui32Peripheral);
extern void SysCtlPeripheralPowerOn(uint32_t ui32Peripheral);
extern void SysCtlPeripheralPowerOff(uint32_t ui32Peripheral);
extern void SysCtlPeripheralReset(uint32_t ui32Peripheral);
extern void SysCtlPeripheralEnable(uint32_t ui32Peripheral);
extern void SysCtlPeripheralDisable(uint32_t ui32Peripheral);
extern void SysCtlPeripheralSleepEnable(uint32_t ui32Peripheral);
extern void SysCtlPeripheralSleepDisable(uint32_t ui32Peripheral);
extern void SysCtlPeripheralDeepSleepEnable(uint32_t ui32Peripheral);
extern void SysCtlPeripheralDeepSleepDisable(uint32_t ui32Peripheral);
extern void SysCtlPeripheralClockGating(
# 611 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
                                       _Bool 
# 611 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
                                            bEnable);
extern void SysCtlIntRegister(void (*pfnHandler)(void));
extern void SysCtlIntUnregister(void);
extern void SysCtlIntEnable(uint32_t ui32Ints);
extern void SysCtlIntDisable(uint32_t ui32Ints);
extern void SysCtlIntClear(uint32_t ui32Ints);
extern uint32_t SysCtlIntStatus(
# 617 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
                               _Bool 
# 617 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
                                    bMasked);
extern void SysCtlLDOSleepSet(uint32_t ui32Voltage);
extern uint32_t SysCtlLDOSleepGet(void);
extern void SysCtlLDODeepSleepSet(uint32_t ui32Voltage);
extern uint32_t SysCtlLDODeepSleepGet(void);
extern void SysCtlSleepPowerSet(uint32_t ui32Config);
extern void SysCtlDeepSleepPowerSet(uint32_t ui32Config);
extern void SysCtlReset(void);
extern void SysCtlSleep(void);
extern void SysCtlDeepSleep(void);
extern uint32_t SysCtlResetCauseGet(void);
extern void SysCtlResetCauseClear(uint32_t ui32Causes);
extern void SysCtlBrownOutConfigSet(uint32_t ui32Config,
                                    uint32_t ui32Delay);
extern void SysCtlDelay(uint32_t ui32Count);
extern void SysCtlMOSCConfigSet(uint32_t ui32Config);
extern uint32_t SysCtlPIOSCCalibrate(uint32_t ui32Type);
extern void SysCtlClockSet(uint32_t ui32Config);
extern uint32_t SysCtlClockGet(void);
extern void SysCtlDeepSleepClockSet(uint32_t ui32Config);
extern void SysCtlDeepSleepClockConfigSet(uint32_t ui32Div,
                                          uint32_t ui32Config);
extern void SysCtlPWMClockSet(uint32_t ui32Config);
extern uint32_t SysCtlPWMClockGet(void);
extern void SysCtlIOSCVerificationSet(
# 641 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
                                     _Bool 
# 641 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
                                          bEnable);
extern void SysCtlMOSCVerificationSet(
# 642 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
                                     _Bool 
# 642 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
                                          bEnable);
extern void SysCtlPLLVerificationSet(
# 643 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
                                    _Bool 
# 643 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
                                         bEnable);
extern void SysCtlClkVerificationClear(void);
extern void SysCtlGPIOAHBEnable(uint32_t ui32GPIOPeripheral);
extern void SysCtlGPIOAHBDisable(uint32_t ui32GPIOPeripheral);
extern void SysCtlUSBPLLEnable(void);
extern void SysCtlUSBPLLDisable(void);
extern uint32_t SysCtlClockFreqSet(uint32_t ui32Config,
                                   uint32_t ui32SysClock);
extern void SysCtlResetBehaviorSet(uint32_t ui32Behavior);
extern uint32_t SysCtlResetBehaviorGet(void);
extern void SysCtlClockOutConfig(uint32_t ui32Config, uint32_t ui32Div);
extern void SysCtlAltClkConfig(uint32_t ui32Config);
extern uint32_t SysCtlNMIStatus(void);
extern void SysCtlNMIClear(uint32_t ui32Status);
extern void SysCtlVoltageEventConfig(uint32_t ui32Config);
extern uint32_t SysCtlVoltageEventStatus(void);
extern void SysCtlVoltageEventClear(uint32_t ui32Status);
extern 
# 660 "/home/armaan/ti/tivaware/driverlib/sysctl.h" 3 4
      _Bool 
# 660 "/home/armaan/ti/tivaware/driverlib/sysctl.h"
           SysCtlVCOGet(uint32_t ui32Crystal, uint32_t *pui32VCOFrequency);
# 60 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/driverlib/uart.h" 1
# 195 "/home/armaan/ti/tivaware/driverlib/uart.h"
extern void UARTParityModeSet(uint32_t ui32Base, uint32_t ui32Parity);
extern uint32_t UARTParityModeGet(uint32_t ui32Base);
extern void UARTFIFOLevelSet(uint32_t ui32Base, uint32_t ui32TxLevel,
                             uint32_t ui32RxLevel);
extern void UARTFIFOLevelGet(uint32_t ui32Base, uint32_t *pui32TxLevel,
                             uint32_t *pui32RxLevel);
extern void UARTConfigSetExpClk(uint32_t ui32Base, uint32_t ui32UARTClk,
                                uint32_t ui32Baud, uint32_t ui32Config);
extern void UARTConfigGetExpClk(uint32_t ui32Base, uint32_t ui32UARTClk,
                                uint32_t *pui32Baud, uint32_t *pui32Config);
extern void UARTEnable(uint32_t ui32Base);
extern void UARTDisable(uint32_t ui32Base);
extern void UARTFIFOEnable(uint32_t ui32Base);
extern void UARTFIFODisable(uint32_t ui32Base);
extern void UARTEnableSIR(uint32_t ui32Base, 
# 209 "/home/armaan/ti/tivaware/driverlib/uart.h" 3 4
                                            _Bool 
# 209 "/home/armaan/ti/tivaware/driverlib/uart.h"
                                                 bLowPower);
extern void UARTDisableSIR(uint32_t ui32Base);
extern 
# 211 "/home/armaan/ti/tivaware/driverlib/uart.h" 3 4
      _Bool 
# 211 "/home/armaan/ti/tivaware/driverlib/uart.h"
           UARTCharsAvail(uint32_t ui32Base);
extern 
# 212 "/home/armaan/ti/tivaware/driverlib/uart.h" 3 4
      _Bool 
# 212 "/home/armaan/ti/tivaware/driverlib/uart.h"
           UARTSpaceAvail(uint32_t ui32Base);
extern int32_t UARTCharGetNonBlocking(uint32_t ui32Base);
extern int32_t UARTCharGet(uint32_t ui32Base);
extern 
# 215 "/home/armaan/ti/tivaware/driverlib/uart.h" 3 4
      _Bool 
# 215 "/home/armaan/ti/tivaware/driverlib/uart.h"
           UARTCharPutNonBlocking(uint32_t ui32Base, unsigned char ucData);
extern void UARTCharPut(uint32_t ui32Base, unsigned char ucData);
extern void UARTBreakCtl(uint32_t ui32Base, 
# 217 "/home/armaan/ti/tivaware/driverlib/uart.h" 3 4
                                           _Bool 
# 217 "/home/armaan/ti/tivaware/driverlib/uart.h"
                                                bBreakState);
extern 
# 218 "/home/armaan/ti/tivaware/driverlib/uart.h" 3 4
      _Bool 
# 218 "/home/armaan/ti/tivaware/driverlib/uart.h"
           UARTBusy(uint32_t ui32Base);
extern void UARTIntRegister(uint32_t ui32Base, void (*pfnHandler)(void));
extern void UARTIntUnregister(uint32_t ui32Base);
extern void UARTIntEnable(uint32_t ui32Base, uint32_t ui32IntFlags);
extern void UARTIntDisable(uint32_t ui32Base, uint32_t ui32IntFlags);
extern uint32_t UARTIntStatus(uint32_t ui32Base, 
# 223 "/home/armaan/ti/tivaware/driverlib/uart.h" 3 4
                                                _Bool 
# 223 "/home/armaan/ti/tivaware/driverlib/uart.h"
                                                     bMasked);
extern void UARTIntClear(uint32_t ui32Base, uint32_t ui32IntFlags);
extern void UARTDMAEnable(uint32_t ui32Base, uint32_t ui32DMAFlags);
extern void UARTDMADisable(uint32_t ui32Base, uint32_t ui32DMAFlags);
extern uint32_t UARTRxErrorGet(uint32_t ui32Base);
extern void UARTRxErrorClear(uint32_t ui32Base);
extern void UARTSmartCardEnable(uint32_t ui32Base);
extern void UARTSmartCardDisable(uint32_t ui32Base);
extern void UARTModemControlSet(uint32_t ui32Base, uint32_t ui32Control);
extern void UARTModemControlClear(uint32_t ui32Base, uint32_t ui32Control);
extern uint32_t UARTModemControlGet(uint32_t ui32Base);
extern uint32_t UARTModemStatusGet(uint32_t ui32Base);
extern void UARTFlowControlSet(uint32_t ui32Base, uint32_t ui32Mode);
extern uint32_t UARTFlowControlGet(uint32_t ui32Base);
extern void UARTTxIntModeSet(uint32_t ui32Base, uint32_t ui32Mode);
extern uint32_t UARTTxIntModeGet(uint32_t ui32Base);
extern void UARTClockSourceSet(uint32_t ui32Base, uint32_t ui32Source);
extern uint32_t UARTClockSourceGet(uint32_t ui32Base);
extern void UART9BitEnable(uint32_t ui32Base);
extern void UART9BitDisable(uint32_t ui32Base);
extern void UART9BitAddrSet(uint32_t ui32Base, uint8_t ui8Addr,
                            uint8_t ui8Mask);
extern void UART9BitAddrSend(uint32_t ui32Base, uint8_t ui8Addr);
extern void UARTLoopbackEnable(uint32_t ui32Base);
# 61 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/inc/hw_memmap.h" 1
# 62 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/utils/uartstdio.h" 1
# 61 "/home/armaan/ti/tivaware/utils/uartstdio.h"
extern void UARTStdioConfig(uint32_t ui32Port, uint32_t ui32Baud,
                            uint32_t ui32SrcClock);
extern int UARTgets(char *pcBuf, uint32_t ui32Len);
extern unsigned char UARTgetc(void);
extern void UARTprintf(const char *pcString, ...);
extern void UARTvprintf(const char *pcString, va_list vaArgP);
extern int UARTwrite(const char *pcBuf, uint32_t ui32Len);
# 63 "lab2.c" 2

# 1 "/home/armaan/ti/tivaware/driverlib/adc.h" 1
# 248 "/home/armaan/ti/tivaware/driverlib/adc.h"
extern void ADCIntRegister(uint32_t ui32Base, uint32_t ui32SequenceNum,
                           void (*pfnHandler)(void));
extern void ADCIntUnregister(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern void ADCIntDisable(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern void ADCIntEnable(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern uint32_t ADCIntStatus(uint32_t ui32Base, uint32_t ui32SequenceNum,
                             
# 254 "/home/armaan/ti/tivaware/driverlib/adc.h" 3 4
                            _Bool 
# 254 "/home/armaan/ti/tivaware/driverlib/adc.h"
                                 bMasked);
extern void ADCIntClear(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern void ADCSequenceEnable(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern void ADCSequenceDisable(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern void ADCSequenceConfigure(uint32_t ui32Base, uint32_t ui32SequenceNum,
                                 uint32_t ui32Trigger, uint32_t ui32Priority);
extern void ADCSequenceStepConfigure(uint32_t ui32Base,
                                     uint32_t ui32SequenceNum,
                                     uint32_t ui32Step, uint32_t ui32Config);
extern int32_t ADCSequenceOverflow(uint32_t ui32Base,
                                   uint32_t ui32SequenceNum);
extern void ADCSequenceOverflowClear(uint32_t ui32Base,
                                     uint32_t ui32SequenceNum);
extern int32_t ADCSequenceUnderflow(uint32_t ui32Base,
                                    uint32_t ui32SequenceNum);
extern void ADCSequenceUnderflowClear(uint32_t ui32Base,
                                      uint32_t ui32SequenceNum);
extern int32_t ADCSequenceDataGet(uint32_t ui32Base, uint32_t ui32SequenceNum,
                                  uint32_t *pui32Buffer);
extern void ADCProcessorTrigger(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern void ADCSoftwareOversampleConfigure(uint32_t ui32Base,
                                           uint32_t ui32SequenceNum,
                                           uint32_t ui32Factor);
extern void ADCSoftwareOversampleStepConfigure(uint32_t ui32Base,
                                               uint32_t ui32SequenceNum,
                                               uint32_t ui32Step,
                                               uint32_t ui32Config);
extern void ADCSoftwareOversampleDataGet(uint32_t ui32Base,
                                         uint32_t ui32SequenceNum,
                                         uint32_t *pui32Buffer,
                                         uint32_t ui32Count);
extern void ADCHardwareOversampleConfigure(uint32_t ui32Base,
                                           uint32_t ui32Factor);
extern void ADCClockConfigSet(uint32_t ui32Base, uint32_t ui32Config,
                              uint32_t ui32ClockDiv);
extern uint32_t ADCClockConfigGet(uint32_t ui32Base, uint32_t *pui32ClockDiv);

extern void ADCComparatorConfigure(uint32_t ui32Base, uint32_t ui32Comp,
                                   uint32_t ui32Config);
extern void ADCComparatorRegionSet(uint32_t ui32Base, uint32_t ui32Comp,
                                   uint32_t ui32LowRef, uint32_t ui32HighRef);
extern void ADCComparatorReset(uint32_t ui32Base, uint32_t ui32Comp,
                               
# 296 "/home/armaan/ti/tivaware/driverlib/adc.h" 3 4
                              _Bool 
# 296 "/home/armaan/ti/tivaware/driverlib/adc.h"
                                   bTrigger, 
# 296 "/home/armaan/ti/tivaware/driverlib/adc.h" 3 4
                                             _Bool 
# 296 "/home/armaan/ti/tivaware/driverlib/adc.h"
                                                  bInterrupt);
extern void ADCComparatorIntDisable(uint32_t ui32Base,
                                    uint32_t ui32SequenceNum);
extern void ADCComparatorIntEnable(uint32_t ui32Base,
                                   uint32_t ui32SequenceNum);
extern uint32_t ADCComparatorIntStatus(uint32_t ui32Base);
extern void ADCComparatorIntClear(uint32_t ui32Base, uint32_t ui32Status);
extern void ADCIntDisableEx(uint32_t ui32Base, uint32_t ui32IntFlags);
extern void ADCIntEnableEx(uint32_t ui32Base, uint32_t ui32IntFlags);
extern uint32_t ADCIntStatusEx(uint32_t ui32Base, 
# 305 "/home/armaan/ti/tivaware/driverlib/adc.h" 3 4
                                                 _Bool 
# 305 "/home/armaan/ti/tivaware/driverlib/adc.h"
                                                      bMasked);
extern void ADCIntClearEx(uint32_t ui32Base, uint32_t ui32IntFlags);
extern void ADCSequenceDMAEnable(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern void ADCSequenceDMADisable(uint32_t ui32Base, uint32_t ui32SequenceNum);
extern 
# 309 "/home/armaan/ti/tivaware/driverlib/adc.h" 3 4
      _Bool 
# 309 "/home/armaan/ti/tivaware/driverlib/adc.h"
           ADCBusy(uint32_t ui32Base);
extern void ADCReferenceSet(uint32_t ui32Base, uint32_t ui32Ref);
extern uint32_t ADCReferenceGet(uint32_t ui32Base);
extern void ADCPhaseDelaySet(uint32_t ui32Base, uint32_t ui32Phase);
extern uint32_t ADCPhaseDelayGet(uint32_t ui32Base);
extern void ADCSampleRateSet(uint32_t ui32Base, uint32_t ui32ADCClock,
                             uint32_t ui32Rate);
extern uint32_t ADCSampleRateGet(uint32_t ui32Base);
# 65 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/driverlib/interrupt.h" 1
# 67 "/home/armaan/ti/tivaware/driverlib/interrupt.h"
extern 
# 67 "/home/armaan/ti/tivaware/driverlib/interrupt.h" 3 4
      _Bool 
# 67 "/home/armaan/ti/tivaware/driverlib/interrupt.h"
           IntMasterEnable(void);
extern 
# 68 "/home/armaan/ti/tivaware/driverlib/interrupt.h" 3 4
      _Bool 
# 68 "/home/armaan/ti/tivaware/driverlib/interrupt.h"
           IntMasterDisable(void);
extern void IntRegister(uint32_t ui32Interrupt, void (*pfnHandler)(void));
extern void IntUnregister(uint32_t ui32Interrupt);
extern void IntPriorityGroupingSet(uint32_t ui32Bits);
extern uint32_t IntPriorityGroupingGet(void);
extern void IntPrioritySet(uint32_t ui32Interrupt,
                           uint8_t ui8Priority);
extern int32_t IntPriorityGet(uint32_t ui32Interrupt);
extern void IntEnable(uint32_t ui32Interrupt);
extern void IntDisable(uint32_t ui32Interrupt);
extern uint32_t IntIsEnabled(uint32_t ui32Interrupt);
extern void IntPendSet(uint32_t ui32Interrupt);
extern void IntPendClear(uint32_t ui32Interrupt);
extern void IntPriorityMaskSet(uint32_t ui32PriorityMask);
extern uint32_t IntPriorityMaskGet(void);
extern void IntTrigger(uint32_t ui32Interrupt);
# 66 "lab2.c" 2
# 1 "/home/armaan/ti/tivaware/inc/hw_ints.h" 1
# 67 "lab2.c" 2

# 1 "/home/armaan/ti/tivaware/driverlib/timer.h" 1
# 245 "/home/armaan/ti/tivaware/driverlib/timer.h"
extern void TimerEnable(uint32_t ui32Base, uint32_t ui32Timer);
extern void TimerDisable(uint32_t ui32Base, uint32_t ui32Timer);
extern void TimerConfigure(uint32_t ui32Base, uint32_t ui32Config);
extern void TimerControlLevel(uint32_t ui32Base, uint32_t ui32Timer,
                              
# 249 "/home/armaan/ti/tivaware/driverlib/timer.h" 3 4
                             _Bool 
# 249 "/home/armaan/ti/tivaware/driverlib/timer.h"
                                  bInvert);
extern void TimerControlTrigger(uint32_t ui32Base, uint32_t ui32Timer,
                                
# 251 "/home/armaan/ti/tivaware/driverlib/timer.h" 3 4
                               _Bool 
# 251 "/home/armaan/ti/tivaware/driverlib/timer.h"
                                    bEnable);
extern void TimerControlEvent(uint32_t ui32Base, uint32_t ui32Timer,
                              uint32_t ui32Event);
extern void TimerControlStall(uint32_t ui32Base, uint32_t ui32Timer,
                              
# 255 "/home/armaan/ti/tivaware/driverlib/timer.h" 3 4
                             _Bool 
# 255 "/home/armaan/ti/tivaware/driverlib/timer.h"
                                  bStall);
extern void TimerControlWaitOnTrigger(uint32_t ui32Base, uint32_t ui32Timer,
                                      
# 257 "/home/armaan/ti/tivaware/driverlib/timer.h" 3 4
                                     _Bool 
# 257 "/home/armaan/ti/tivaware/driverlib/timer.h"
                                          bWait);
extern void TimerRTCEnable(uint32_t ui32Base);
extern void TimerRTCDisable(uint32_t ui32Base);
extern void TimerPrescaleSet(uint32_t ui32Base, uint32_t ui32Timer,
                             uint32_t ui32Value);
extern uint32_t TimerPrescaleGet(uint32_t ui32Base, uint32_t ui32Timer);
extern void TimerPrescaleMatchSet(uint32_t ui32Base, uint32_t ui32Timer,
                                  uint32_t ui32Value);
extern uint32_t TimerPrescaleMatchGet(uint32_t ui32Base, uint32_t ui32Timer);
extern void TimerLoadSet(uint32_t ui32Base, uint32_t ui32Timer,
                         uint32_t ui32Value);
extern uint32_t TimerLoadGet(uint32_t ui32Base, uint32_t ui32Timer);
extern void TimerLoadSet64(uint32_t ui32Base, uint64_t ui64Value);
extern uint64_t TimerLoadGet64(uint32_t ui32Base);
extern uint32_t TimerValueGet(uint32_t ui32Base, uint32_t ui32Timer);
extern uint64_t TimerValueGet64(uint32_t ui32Base);
extern void TimerMatchSet(uint32_t ui32Base, uint32_t ui32Timer,
                          uint32_t ui32Value);
extern uint32_t TimerMatchGet(uint32_t ui32Base, uint32_t ui32Timer);
extern void TimerMatchSet64(uint32_t ui32Base, uint64_t ui64Value);
extern uint64_t TimerMatchGet64(uint32_t ui32Base);
extern void TimerIntRegister(uint32_t ui32Base, uint32_t ui32Timer,
                             void (*pfnHandler)(void));
extern void TimerIntUnregister(uint32_t ui32Base, uint32_t ui32Timer);
extern void TimerIntEnable(uint32_t ui32Base, uint32_t ui32IntFlags);
extern void TimerIntDisable(uint32_t ui32Base, uint32_t ui32IntFlags);
extern uint32_t TimerIntStatus(uint32_t ui32Base, 
# 283 "/home/armaan/ti/tivaware/driverlib/timer.h" 3 4
                                                 _Bool 
# 283 "/home/armaan/ti/tivaware/driverlib/timer.h"
                                                      bMasked);
extern void TimerIntClear(uint32_t ui32Base, uint32_t ui32IntFlags);
extern void TimerSynchronize(uint32_t ui32Base, uint32_t ui32Timers);
extern uint32_t TimerClockSourceGet(uint32_t ui32Base);
extern void TimerClockSourceSet(uint32_t ui32Base, uint32_t ui32Source);
extern uint32_t TimerADCEventGet(uint32_t ui32Base);
extern void TimerADCEventSet(uint32_t ui32Base, uint32_t ui32ADCEvent);
extern uint32_t TimerDMAEventGet(uint32_t ui32Base);
extern void TimerDMAEventSet(uint32_t ui32Base, uint32_t ui32DMAEvent);
extern void TimerUpdateMode(uint32_t ui32Base, uint32_t ui32Timer,
                            uint32_t ui32Config);
# 69 "lab2.c" 2



void ConfigureUART(void) {



    SysCtlPeripheralEnable(0xf0000800);




    SysCtlPeripheralEnable(0xf0001800);




    GPIOPinConfigure(0x00000001);
    GPIOPinConfigure(0x00000401);
    GPIOPinTypeUART(0x40004000, 0x00000001 | 0x00000002);




    UARTClockSourceSet(0x4000C000, 0x00000005);




    UARTStdioConfig(0, 115200, 16000000);
}

# 1 "lab2.h" 1





void initHardware();
void initT0A();
void initADC0SS3();



void initInterrupts();
# 22 "lab2.h"
void adc0ss3_ISR();
# 102 "lab2.c" 2

volatile uint32_t clkConfig = 0;
void initADC0SS3() {
    UARTprintf("In adc0ss3\n");


    SysCtlPeripheralEnable(0xf0003800);
    while (!SysCtlPeripheralReady(0xf0003800)) {
    }
    clkConfig = ADCClockConfigGet(0x40038000, 0);
# 120 "lab2.c"
    UARTprintf("Clock config: %x\n", clkConfig);

    SysCtlPeripheralEnable(0xf0000804);


    GPIOPinTypeADC(0x40024000, 0x00000008);





    ADCSequenceConfigure(0x40038000, 3, 0x00000005, 0);
# 159 "lab2.c"
    ADCSequenceStepConfigure(0x40038000, 3, 0,
                             0x00000020 | 0x00000040 | 0x00000080);


    ADCSequenceEnable(0x40038000, 3);
}

void initHardware() {






    SysCtlClockSet(0x02400000 | 0x00000000 | 0x00000000 |
                   0x00000540);




    SysCtlPeripheralEnable(0xf0000805);

    GPIOPinTypeGPIOOutput(0x40025000,
                          0x00000002 | 0x00000004 | 0x00000008);

    initADC0SS3();
    initT0A();
    initInterrupts();
}


volatile uint32_t ui32Value = 0;

void initT0A() {
    SysCtlPeripheralEnable(0xf0000400);
# 202 "lab2.c"
    TimerConfigure(0x40030000, 0x00000022);





    uint32_t systemClk = SysCtlClockGet();
    UARTprintf("system clk rate: %d\n", systemClk);
# 223 "lab2.c"
    TimerLoadSet(0x40030000, 0x000000ff, (SysCtlClockGet() / 160000) - 1);



    TimerControlTrigger(0x40030000, 0x000000ff, 
# 227 "lab2.c" 3 4
                                             1
# 227 "lab2.c"
                                                 );



    TimerEnable(0x40030000, 0x000000ff);
}





void initInterrupts() {

    ADCIntRegister(0x40038000, 3, &adc0ss3_ISR);

    IntMasterEnable();






    IntEnable(33);
    ADCIntEnable(0x40038000, 3);
}

void adc0ss3_ISR(void) {


    
# 256 "lab2.c" 3 4
   _Bool 
# 256 "lab2.c"
        uf = ADCSequenceUnderflow(0x40038000, 3);
    if (uf) {

        GPIOPinWrite(0x40025000, 0x00000002 | 0x00000004 | 0x00000008,
                     0b00001110);
        ADCSequenceUnderflowClear(0x40038000, 3);
    }
    ADCIntClear(0x40038000, 3);
    ADCSequenceDataGet(0x40038000, 3, &ui32Value);
}

uint32_t ui32TempValueC = 0;
int main() {
    ConfigureUART();


    UARTprintf("uartprintf testing\n");

    initHardware();

    while (1) {

        UARTprintf("ADC: %d\n", ui32Value);
        ui32TempValueC = (1475 - ((2475 * ui32Value)) / 4096) / 10;
        UARTprintf("Temp: %d\n", ui32TempValueC);
        SysCtlDelay(SysCtlClockGet() / 3);
    }
}
