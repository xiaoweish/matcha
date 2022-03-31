#include <stdint.h>
#include <stdarg.h>

// Machine-mode uart putchar + trivial printf for debugging.
#define UART0_BASE_ADDR 0x40000000
#define MACHINE_UART_BAUD 7200
#define MACHINE_UART_CLK_HZ 125000

// Register definitions copied from opentitan/uart.h
#define UART_FIFO_CTRL(id) (UART##id##_BASE_ADDR + 0x20)
#define UART_FIFO_CTRL_RXRST 0
#define UART_FIFO_CTRL_TXRST 1

#define UART_CTRL(id) (UART##id##_BASE_ADDR + 0x10)
#define UART_CTRL_TX 0
#define UART_CTRL_RX 1
#define UART_CTRL_NCO_MASK 0xffff
#define UART_CTRL_NCO_OFFSET 16

#define UART_STATUS(id) (UART##id##_BASE_ADDR + 0x14)
#define UART_STATUS_TXFULL 0

#define UART_WDATA(id) (UART##id##_BASE_ADDR + 0x1c)
#define UART_WDATA_REG_OFFSET 0x18
#define UART_WDATA_WDATA_MASK 0xff
#define UART_WDATA_WDATA_OFFSET 0

// Accessor for 32-bit hardware registers
#define REG32(name) *((volatile uint32_t *)(name))

#define MASK_AND_OFFSET(value, regname) \
  ((value & UART_##regname##_MASK) << UART_##regname##_OFFSET)

void machine_init_uart(void) {
  uint64_t ctrl_nco = ((uint64_t)MACHINE_UART_BAUD << 20) / MACHINE_UART_CLK_HZ;

  // Enables TX and RX and sets baud.
  REG32(UART_CTRL(0)) = (1 << UART_CTRL_TX) | (1 << UART_CTRL_RX) |
                        MASK_AND_OFFSET(ctrl_nco, CTRL_NCO);

  // Resets TX and RX FIFOs.
  REG32(UART_FIFO_CTRL(0)) =
      (1 << UART_FIFO_CTRL_RXRST) | (1 << UART_FIFO_CTRL_TXRST);
}

void machine_putchar(char c) {
  if (c == '\n') machine_putchar('\r');
  while ((REG32(UART_STATUS(0)) & (1 << UART_STATUS_TXFULL)) != 0);
  REG32(UART_WDATA(0)) = MASK_AND_OFFSET(c, WDATA_WDATA);
}

void machine_putx(uint32_t n) {
  if (n < 16) {
    machine_putchar(n > 9 ? 'A' + n - 10 : '0' + n);
  } else {
    machine_putx(n/16);
    machine_putx(n%16);
  }
}

void machine_putd(int32_t n) {
  if (n < 0) {
    machine_putchar('-');
    machine_putd(-n);
  } else if (n < 10) {
    machine_putchar('0' + n);
  } else {
    machine_putd(n/10);
    machine_putd(n%10);
  }
}

// only prints 32-bit "%x" hex values and "%d" integer values
void machine_printf(const char *fmt, ...) {
  va_list args;
  va_start(args, fmt);
  for (; *fmt; fmt++) {
    if (*fmt == '%') {
      fmt++;
      switch (*fmt) {
        case 'd': machine_putd(va_arg(args, int32_t)); break;
        case 'x': machine_putx(va_arg(args, uint32_t)); break;
        default:  machine_printf("???");
      }
    } else {
      machine_putchar(*fmt);
    }
  }
  va_end(args);
}

#define BOOT_STATUS 0x30000000

typedef enum test_status {
  kTestStatusInBootRom = 0xb090,  // 'bogo', BOotrom GO
  kTestStatusInTest = 0x4354,  // 'test'
  kTestStatusInWfi = 0x1d1e,  // 'idle'
  kTestStatusPassed = 0x900d,  // 'good'
  kTestStatusFailed = 0xbaad  // 'baad'
} test_status_t;

int main(void) {
  machine_init_uart();
  machine_printf("Machine printf working?\n");
  machine_printf("Decimal  1234567890 =  %d\n", 1234567890);
  machine_printf("Decimal -1234567890 = %d\n", -1234567890);
  machine_printf("Hex      0x12345678 =  %x\n", 0x12345678);
  machine_printf("main() is at %x\n", main);

  machine_printf("Setting test_status to kTestStatusInBootRom\n");
  REG32(0x30000000) = kTestStatusInBootRom;

  machine_printf("Setting test_status to kTestStatusInTest\n");
  REG32(0x30000000) = kTestStatusInTest;

  // This terminates the simulation...
  //machine_printf("Setting test_status to kTestStatusPassed\n");
  //REG32(0x30000000) = kTestStatusPassed;

  // This terminates the simulation...
  //machine_printf("Setting test_status to kTestStatusFailed\n");
  //REG32(0x30000000) = kTestStatusFailed;

  machine_printf("Sleeping in wfi\n");
  asm("wfi");
}
