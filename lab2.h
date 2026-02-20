

// 0. Set system clock, enable PE3 peripheral (ADC input source), set ADC clock,
// configure ADC sequencing.
// initInterrupts()
void initHardware();
void initT0A();
void initADC0SS3();

// 1. Configure and register the periodic timer interrupt
// 2. Configure and register the ADC FIFO ready interrupt
void initInterrupts();

// rate of trigger
#define SAMPLING_FREQUENCY 44100.0

// responds to timer interrupt set to
// desired sample period
/* void t0A_ISR(); */

// responds to the 'conversion done' interrupt
void adc0ss3_ISR();
