// Oversampling: To reduce noise effects from sampling of analog voltage.
// Multiple samples are recorded and the average of N samples is returned as
// the true sample value. This avergaging may be done either in HW or in SW.
// --
// Sequencer: "Sampling units" in the ADC. TIVA C has 4 sequencers that differ
// in the size of their FIFO.  TIVA C has size 0,2,4,8 sequencers.
// The behaviour of sequencers can be programmed. They output a series of
// samples for every conversion request (usually triggered by the CPU), and each
// sample is referred to as a "step" of the conversion request, and each step
// can be individually configured.
// ---
// "Trigger": Start signal for the sequencer to do a conversion. For a
// continuous signal over a long time, the sequencer does several conversions,
// (each step generates a sample of the sample sequence). Each conversion starts
// when it is "triggered" by something - this something can be an external
// timer, a GPIO (imagine tapping a button multiple times, each tap triggers an
// ADC conversion),
// --> software trigger works by writing to a register - ADCPSSI, which in turn
// asserts a specific line that runs the adc conversion on the next clock cycle.
// --> timers may also be connected internallly to this line, and so
// the line can be asserted at regular timer-specified intervals.
// ===
// Clock to the ADC: In general, the clock speed of a peripheral determines how
// fast its internal actions will occur, and must be configured seperately. To
// define sampling frequency we can configure a timer to send an interrupt to
// cpu every 1/fs seconds, and define an interrupt handler that calls
// adcTrigger() to perform 1 conversion from analog voltage to 12bit sample. The
// reason for seperate adc clock is: The adcTrigger() itself causes a
// sample-and-hold operation on the input signal, which takes some adc clock
// cycles to complete.
// ---> Therefore it is important for the sampling frequency i.e. 1/period to
// be less than the time it takes for an adcTrigger() operation. Therefore,
// sampling frequency must atleast be < adc clock frequency (adcTrigger will
// definitely) take more than 1 clock cycle
// --> For a more precise bound: 12bit samples are generated in one shot, in
// a single clock cycle. There is also
// overhead for sample-and-hold circuit, so we can say f_sample <
// f_adc_clock/12ish
// ---> The actual number comes from datasheet. TM4C123 ADC can do 1 Msps
// (million samples per second) max with a 16 MHz ADC clock -> best case,
// adc takes 16 cycles to generate 1 sample.
// ---
// ADC FIFO: To reduce #interrupts sent to the cpu. ADC sequencer will
// send interrupt after m <= N samples have been produced (aka steps have been
// completed).
// - Every ADC has 4 sequencers with a fixed FIFO depth.
// - We can configure the sequencer to sample m < N samples in
// one adcTrigger() via `ADCSequenceStepConfigure()`. This writes m samples to
// the FIFO. ADC_CLOCK_SRC_FULL will send an interrupt to cpu on every
// conversion. ADC_CLOCK_SRC_HALF will send the read interrupt every 2
// conversions
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>

#include "driverlib/gpio.h"
#include "driverlib/pin_map.h"
#include "driverlib/rom_map.h" // for the MAP_. optimization, allows some methods to run in ROM.
#include "driverlib/sysctl.h"
#include "driverlib/uart.h"
#include "inc/hw_memmap.h"
#include "utils/uartstdio.h"

#include "driverlib/adc.h"
#include "driverlib/interrupt.h" // int enable, disable etc.
#include "inc/hw_ints.h"

#include "driverlib/timer.h"

#define COLOUR_WHITE 0b00001110

void ConfigureUART(void) {
    //
    // Enable the GPIO Peripheral used by the UART.
    //
    MAP_SysCtlPeripheralEnable(SYSCTL_PERIPH_GPIOA);

    //
    // Enable UART0
    //
    MAP_SysCtlPeripheralEnable(SYSCTL_PERIPH_UART0);

    //
    // Configure GPIO Pins for UART mode.
    //
    MAP_GPIOPinConfigure(GPIO_PA0_U0RX);
    MAP_GPIOPinConfigure(GPIO_PA1_U0TX);
    MAP_GPIOPinTypeUART(GPIO_PORTA_BASE, GPIO_PIN_0 | GPIO_PIN_1);

    //
    // Use the internal 16MHz oscillator as the UART clock source.
    //
    MAP_UARTClockSourceSet(UART0_BASE, UART_CLOCK_PIOSC);

    //
    // Initialize the UART for console I/O.
    //
    UARTStdioConfig(0, 115200, 16000000);
}

#include "lab2.h"

volatile uint32_t clkConfig = 0;
void initADC0SS3() {
    UARTprintf("In adc0ss3\n");
    // peripherals must be enabled before we can read
    // or write any of its registers
    SysCtlPeripheralEnable(SYSCTL_PERIPH_ADC0); // ENABLE ADC0 MODULE
    while (!SysCtlPeripheralReady(SYSCTL_PERIPH_ADC0)) {
    } // peripherals have enable latency of a few clks. dont read before ready
    clkConfig = ADCClockConfigGet(ADC0_BASE, 0);

    // default 0x70 i.e. ADC_CLOCK_RATE_FULL i.e.
    // ADC_CLOCK_SRC_PLL | CLOCK_RATE_FULL is the default config
    // --
    // This trakcs, datasheet says tm4c123 needs 16mhz adc clock
    // and if PLL is being used, it will be divided to reach 16.
    // If no PLL in system clock, (i.e. oscillator used directly,)
    // its still 0x70
    UARTprintf("Clock config: %x\n", clkConfig);

    SysCtlPeripheralEnable(SYSCTL_PERIPH_GPIOE); // ENABLE GPIO for ADC0 MODULE

    // ENABLE AN0 OF ADC0 MODULE, i.e pe3
    GPIOPinTypeADC(GPIO_PORTE_BASE, GPIO_PIN_3);

    // use sample sequencer 3 i.e. ss3, FIFO can hold 1 sample only.
    // Request a conversion from the cpu, via ADCTrigger()
    // Assign highest priority (0)
    // Later: See ADC_TRIGGER_TIMER
    ADCSequenceConfigure(ADC0_BASE, 3, ADC_TRIGGER_TIMER, 0);

    // for ss3, only 1 sample can be in the buffer. ADC_CTL_END is redundant if
    // we havev CTL_IE.
    // But for multi sample fifo, we can define number of steps as 0-N-1,
    // indicating "how many samples in a single conversion".
    // - a single step corresponds to a single sample being created.
    // - a conversion can be configured to have several steps
    // - ADC_CTL_IE directs the adc to send an interrupt when a step end.
    // - ADC_CTL_END marks a step as the end step of a conversion.
    // --!!
    // ADCSequenceStepConfigure tell the sequencer what to do with each saample
    // as a "step configuration". For a sequencer with a fifo depth 1, there is
    // only one step, so it must be the end ADC_CTL_END. "This step is the end
    // of the sequence". ADC_CTL_IE: "Send an interrupt once this step is done".
    // --!!
    // For a larger fifo depth, we do a series of stepconfigure with varying
    // ui32step parameter indicating what to do with the ui32step'th sample in
    // the buffer.
    // =====
    // Q. Is larger FIFO always best?
    // A. No, I think it depends on the nature of input signal and the
    // requirements of the application. Consider a task where (somehow), you
    // need the latest sample asap, (precision not greatly important). Let n be
    // #clock cycles per adc conversion step. Reading the latest sample every n
    // clocks may be better than reading latest (say 8) samples every 8n clocks
    // (delay).Then again, potential gains from precision of sample due software
    // averaging from larger fifo may be more important for the app.
    ADCSequenceStepConfigure(ADC0_BASE, 3, 0,
                             ADC_CTL_END | ADC_CTL_IE | ADC_CTL_TS);

    // enable sequencer ss3 i.e  fifo depth 1
    ADCSequenceEnable(ADC0_BASE, 3);
}

void initHardware() {
    // tried some expts, the default clcok config for adc uses
    // 16mhz pll regardless of whether pll is used in the system
    // clock or not. This goes contrary to the docs say (PIOSC is used if
    // internal osc set for tm4c123. Move on.)
    // --
    // Takeaway: TM4c123 adc has ONE supported clock frequency - 16mhz.
    SysCtlClockSet(SYSCTL_SYSDIV_5 | SYSCTL_USE_PLL | SYSCTL_OSC_MAIN |
                   SYSCTL_XTAL_16MHZ); // SYSTEM CLOCK AT 40MHZ

    /* SysCtlClockSet(SYSCTL_SYSDIV_1 | SYSCTL_USE_OSC | SYSCTL_OSC_INT | */
    /*                SYSCTL_XTAL_16MHZ); */

    SysCtlPeripheralEnable(SYSCTL_PERIPH_GPIOF);

    GPIOPinTypeGPIOOutput(GPIO_PORTF_BASE,
                          GPIO_PIN_1 | GPIO_PIN_2 | GPIO_PIN_3);

    initADC0SS3();
    initT0A(); // timer init
    initInterrupts();
}

// 32 bit value read by adcget, first 12 bits are the sample value
volatile uint32_t ui32Value = 0;

void initT0A() {
    MAP_SysCtlPeripheralEnable(SYSCTL_PERIPH_TIMER0);

    // what are half-width and full-width timers?
    // - width = 32 (half) or 64 (full). Limits the size
    // of the counter value. Counter value is decremented
    // every clk and triggers interrupt on zero, so
    // higher width means longer time can be tracked
    //
    // CFG_PERIODIC: periodic timer that counts down
    TimerConfigure(TIMER0_BASE, TIMER_CFG_PERIODIC);

    // this sets the timer countdown period.
    //
    // Set ADC sampling frequency to be 16KHz i.e. every 62.5uS.
    //
    uint32_t systemClk = SysCtlClockGet();
    UARTprintf("system clk rate: %d\n", systemClk); // 40mhz with PLL

    // ADC clock frequency will be 16mhz always for tm4c123.
    // we set timer time = 1/f_sample_desired
    // --
    // f_sample must be < f_adc, i.e f_sample < 16mhz
    // load value must be #clocks cycles that will count
    // the sample period.
    // let f_sample = 16khz 16000.
    // we have n/f_system = 1/f_sample, i.e n = f_system/f_sample
    // ---
    // There is potentially off-by-one-clk cycle error if we're not
    // careful. Is interrupt fired at the clock cycle falling eddge
    // when counter is zero?
    /* TimerLoadSet(TIMER0_BASE, TIMER_A, (SysCtlClockGet() / 160000) - 1); */
    // --
    // TOO FAST samplerate:
    // 1. timer sends iterrupt to adc, triggers a conversion
    // 2. timer sends more interrups to adc that are ignored while conversion is
    // happening
    // 3. when conversion is done, adc sends adc0ss3 interrupt to enter ISR
    // 4. Before the dataget() i.e. read from adc fifo happens, another
    // conversion is triggered, and the adc0s3 interrupt from that conversion
    // fires before the previous dataget() has completed. (does arm have nested
    // interrupts)
    // --> So the IP effectively remains in the top section of the adc0ss3 ISR.
    // --> From empirical testing, we see that 90cycles is the limiting time.
    // <90 cycle delay between triggers will lead to interrupt locking.
    // SOLUTION: Should be to disable interrupts as soon as we enter the
    // adcget() context.
    // --
    // ABOVE IS SLIGHTLY WRONG
    // Interrupt pre-emption only happens when priorities are different
    // the same interrupt cannot preempt itself, rather the pending bit is set
    // and immediately after previous ISR exits, the new one is delivered
    // adcget() is touched, but the main loop isnt being entered.
    // with t_trigger > 90 system clock cycles, there is suffiecent gap between
    // end of prev adc0ss3 interrupt and arrival of new one, and main()
    // runs in that gap.
    // ---> This is bad design btw. We CANNOT have firmware in interrupt context
    // the entire time.
    // ---> system clock is 40Mhz, so 1 cycle = 1/40M seconds. 80 cycles ->
    // sample period is 80/40M, and max sample frequency in this design is
    // 40M/80 = 500K samples/sec
    // datasheet says max is 1Mhz, so to get to that level we probably
    // need better design - use fifo for less interrupts, etc.
    // --> THIS IS THE TRUE REASON FOR DMA. WE WANT TO SUPPORT FASTER
    // SAMPLING FREQUENCIES WHILE ENSURING THE CPU IS NOT STUCK IN
    // INTERRUPT CONTEXT DUE TO PENDING INTERRUPTS.
    TimerLoadSet(TIMER0_BASE, TIMER_A, 80);
    // enable timer->ADC trigger without CPU,
    // interrupt handler not needed
    TimerControlTrigger(TIMER0_BASE, TIMER_A, true);

    // enable timer. Note that timer interrupts arent yet
    //
    // setup
    TimerEnable(TIMER0_BASE, TIMER_A);
}

// observe: register interrupts before enabling
// interrupts
// also: enable interrutps globally before
// enabling peripheral interrupts
void initInterrupts() {
    // adc0, ss 3
    // write the address of adc0ss3_ISR function into the vector table
    // entry for that interrupt, at runtime.
    // --
    // To register intrrupts at link-time, define the
    // method named ADC0Sequence3_ISR() - compiletime link to the symbol
    // in the startup.c
    // --
    // Vector Table: Array of function pointers containing
    // addresses of default ISRs. Declared (and defaults defined) in startup
    // script, and usually marked as a section and placed in memory at a region
    // specified by the linker script.
    // - The vector table is modifiable at runtime by the various
    // xxIntRegister() functions.
    ADCIntRegister(ADC0_BASE, 3, &adc0ss3_ISR);
    MAP_IntMasterEnable();

    // these are maing init hardware fail for some reason.
    // Need to setsequence() with correct trigger.
    /* MAP_IntEnable(INT_TIMER0A); */
    /* MAP_TimerIntEnable(TIMER0_BASE, TIMER_TIMA_TIMEOUT); */

    MAP_IntEnable(INT_ADC0SS3);
    MAP_ADCIntEnable(ADC0_BASE, 3);
}

void adc0ss3_ISR(void) {
    /* UARTprintf("In adc0ss3_ISR\n"); */
    // check for underflow 3 = sequenceNUm= index of sequencer
    bool uf = ADCSequenceUnderflow(ADC0_BASE, 3);
    if (uf) {
        // light led
        GPIOPinWrite(GPIO_PORTF_BASE, GPIO_PIN_1 | GPIO_PIN_2 | GPIO_PIN_3,
                     COLOUR_WHITE);
        ADCSequenceUnderflowClear(ADC0_BASE, 3);
    }
    ADCIntClear(ADC0_BASE, 3);
    ADCSequenceDataGet(ADC0_BASE, 3, &ui32Value);
}

uint32_t ui32TempValueC = 0;
int main() {
    ConfigureUART();

    // UARTprintf("\rT1: %c  T2: %c", cOne, cTwo);
    UARTprintf("uartprintf testing\n");

    initHardware();

    while (1) {
        // 0-3.3v mapped linear to 0 - 2^12-1 ie 4095
        UARTprintf("ADC: %d\n", ui32Value);
        ui32TempValueC = (1475 - ((2475 * ui32Value)) / 4096) / 10;
        UARTprintf("Temp: %d\n", ui32TempValueC);
        /* SysCtlDelay(SysCtlClockGet() / 3); // ~1 second delay */
    }
}

// ADC_TRIGGER_TIMER: adc triggered by a timer directly.
// ADC_TRIGGER_PROCESSOR: adc triggered by iterrupt handler adctrigger() cpu
