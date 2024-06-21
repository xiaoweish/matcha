# I2S HWIP Technical Specification


## Overview

This document specifies I2S hardware IP functionality. This module
conforms to the
[Comportable guideline for peripheral functionality.](/doc/rm/comportability_specification)
See that document for integration overview within the broader
top level system.


### Features

- Concurrent RX & TX supported
- 16-bit per channel sample data
- 1 stop bit
- 32 x 32b RX buffer (left channel: 31:16 right channel 15:0)
- 32 x 32b TX buffer (left channel: 31:16 right channel 15:0)
- Programmable clock divider
- Interrupt for transmit empty, transmit watermark, receive overflow, recive
  watermark

### Description

The I2S module is an audio RX and TX module. It
supports simultaneous audio RX and TX at 16bits per L/R channel.
Clock divide for RX and TX can be independently set. RX has a fixed 16 clock
cycle oversampling and TX has no oversampling. Both I2S RX and I2S TX
operate in host mode only.

### Compatibility

I2S has been tested to work with the following peripherals.
- RX: SPH0645LM4H mic using adafruit breakout board
- TX: MAX98357A amplifier using adafruit breakout board

## Theory of Operation

### Block Diagram

![I2S Block Diagram](block_diagram.png)

### Design Details

#### Serial interface (both directions)

The TX/RX serial lines are low when idle. While enabled RX and/or TX will
operate at their respective frequencies regardless of data provided until they
are disabled. There is no error checking on the data received in hardware.

#### Transmission

A write to {{< regref "WDATA" >}} enqueues a data word into the 32 word deep write FIFO. The TX
module dequeues the word from the FIFO and shifts it bit by bit out to the I2S
TX pin on positive edges of the I2S clock.

If TX is not enabled, DATA written to the FIFO will be queued until TX is enabled.

When the FIFO is below watermark level, a TX FIFO water mark interrupt will be raised.
Watermark is interrupt is a level interrupt and will only be cleared once the condition is no longer met.

Raising of the separate TX FIFO empty interrupt while TX is enabled indicates
an empty FIFO at which point TX will output all zeros. This condition is likely
to create audible artifacts if copying data into the FIFO doesn't keep up with
the TX rate and while streaming audio.


#### Reception

When RX is enabled data is clocked in on falling edge of the I2S clock.
The data can be read out by reading {{< regref "RDATA" >}} register which returns the entire 32 bit sample
that includes left data (31:16) and right data (15:0) of the sample.

This IP is designed for a microphone that requires 64bit oversampling. That is a total of
64 clock cycles are required to receive one sample of audio data. For this I2S IP that is
32 bits including both left and right channel data.

#### Setting the I2S Frequency

The I2S clock divider is set via the {{< regref "CTRL.NCO_RX" >}} or {{< regref "CTRL.NCO_TX" >}}
register fields for RX and TX respectively. This should be
set using the equation below, where `f_clkin` is the input audio clock frequency, and `f_sclk` is the desired rx or tx clock rate. Note sclk and bclk are
typically used interchangeably in I2S device documentation.

For RX

$$ f\_{sclk} = {f\_{clkin} \over { 2 \times NCO\_{RX}}} $$

For TX

$$ f\_{sclk} = {f\_{clkin} \over { 2 \times NCO\_{TX}}} $$

#### Interrupts

I2S module has a few interrupts including general data flow interrupts
and unexpected event interrupts.

##### tx_watermark / rx_watermark
Note that the water mark interrupts remain asserted until the event is cleared by filling or emptying the FIFO beyond the interrupt level in the case of TX and RX watermarks respectively.

If the TX FIFO level becomes smaller than the TX water mark level (configurable via {{< regref "FIFO_CTRL.TXILVL" >}}), the `tx_watermark` interrupt is raised to inform SW.
If the RX FIFO level becomes greater than or equal to RX water mark level (configurable via {{< regref "FIFO_CTRL.RXILVL" >}}), the `rx_watermark` interrupt is raised to inform SW.

##### tx_empty
If TX FIFO becomes empty as part of transmit, the interrupt `tx_empty` is asserted.
The transmitted contents may be garbage at this point as old FIFO contents will likely be transmitted.

##### rx_overflow
If RX FIFO receives an additional write request when its FIFO is full,
the interrupt `rx_overflow` is asserted and the sample is dropped. In
most circumstances this condition is undesireable as it will distort the audio.

## Programmers Guide

### Initialization

The following code snippet demonstrates initializing the I2S to a programmable
frequency, clearing the RX and TX FIFO, setting up the FIFOs for interrupt
levels, and enabling some interrupts. The NCO_RX or NCO_TX register controls the
RX or TX frequencies respectively, and should be set using the equation below,
where `f_clkin` is the fixed audio clock frequency and `f_sclk` is the desired
RX or TX clock rate. The I2S uses the audio clock `clk_i` as a clock source.

$$ f\_{sclk} = {f\_{clkin} \over { 2 \times NCO}}  $$

```cpp
void i2s_init(unsigned int clkin, unsigned int sclk_tx, unsigned int sclk_rx) {
  uint32_t i2s_ctrl_nco_tx = clkin / (2 * sclk_tx);
  uint32_t i2s_ctrl_nco_rx = clkin / (2 * sclk_rx);

  // Configure clock dividers.
  *I2S_CTRL_REG =
    (i2s_ctrl_nco_rx & I2S_CTRL_NCO_RX_MASK) << I2S_CTRL_NCO_RX_OFFSET |
    (i2s_ctrl_nco_tx & I2S_CTRL_NCO_TX_MASK) << I2S_CTRL_NCO_TX_OFFSET;

  // Configure the fifos with a watermark level of 4 entries, and reset them.
  *I2S_FIFO_CTRL_REG =
      (I2S_FIFO_CTRL_TXILVL_VALUE_TXLVL4 << I2S_FIFO_CTRL_TXILVL_MASK) << I2S_FIFO_CTRL_TXILVL_OFFSET |
      (I2S_FIFO_CTRL_RXILVL_VALUE_RXLVL4 << I2S_FIFO_CTRL_RXILVL_MASK) << I2S_FIFO_CTRL_RXILVL_OFFSET |
      (1 << I2S_FIFO_CTRL_TXRST_MASK) << I2S_FIFO_CTRL_TXRST_OFFSET |
      (1 << I2S_FIFO_CTRL_RXRST_MASK) << I2S_FIFO_CTRL_RXRST_OFFSET;

  // Enable TX and RX watermark interrupts.
  *I2S_INTR_ENABLE_REG =
      (1 << I2S_INTR_ENABLE_TX_WATERMARK_BIT) | (1 << I2S_INTR_ENABLE_RX_WATERMARK_BIT);
}
```

### Common Examples

The following code shows the steps to transmit an audio sample.

```cpp
int i2s_tx_rdy() {
  return ((*I2S_STATUS_REG & I2S_STATUS_TXFULL_BIT)) ? 0 : 1;
}

void i2s_send_sample(int16_t left, int16_t right) {
  int32_t val = ((left << 16) & 0xFFFF0000) | (right & 0xFFFF);
  while(!i2s_tx_rdy()) {}
  *I2S_WDATA_REG = val;
}
```

Do the following to receive a sample, with -1 returned if RX is empty.

```cpp
int i2s_rx_empty() {
  return ((*I2S_STATUS_REG & (1 << I2S_STATUS_RXEMPTY_BIT)) == ? 1 : 0;
}

int i2s_rcv_sample() {
  if(i2s_rx_empty())
    return -1;
  return *I2S_RDATA_REG;
}
```

### Interrupt Handling

The code below shows one example of how to handle all I2S interrupts
in one service routine.

```cpp
void i2s_interrupt_routine() {
  volatile uint32_t intr_state = *I2S_INTR_STATE_REG;
  uint32_t intr_state_mask = 0;
  uint32_t i2s_sample;
  uint32_t intr_enable_reg;

  // Turn off Interrupt Enable
  intr_enable_reg = *I2S_INTR_ENABLE_REG;
  *I2S_INTR_ENABLE_REG = intr_enable_reg & 0xFFFFFFF0; // Clr bits 3:0

  if (intr_state & (1 << I2S_INTR_STATE_TX_WATERMARK_BIT)) {
    // Do something ...

    // Store Int mask
    intr_state_mask |= (1 << I2S_INTR_STATE_TX_WATERMARK_BIT);
  }
  if (intr_state & (1 << I2S_INTR_STATE_TX_EMPTY_BIT)) {
    // Do something ...

    // Store Int mask
    intr_state_mask |= (1 << I2S_INTR_STATE_TX_EMPTY_BIT);
  }
  if (intr_state & (1 << I2S_INTR_STATE_RX_OVERFLOW_BIT)) {
    // Do something ...

    // Store Int mask
    intr_state_mask |= (1 << I2S_INTR_STATE_RX_OVERFLOW_BIT);
  }

  if (intr_state & (1 << I2S_INTR_STATE_RX_WATERMARK_MASK)) {
    while(1) {
      i2s_sample = i2s_rcv_sample();
      if (i2s_ch == 0xFFFFFFFF) break;
      i2s_buf.append(i2s_sample);
    }
    // Store Int mask
    intr_state_mask |= (1 << I2S_INTR_STATE_RX_WATERMARK_BIT);
  }

  // Clear Interrupt State
  *I2S_INTR_STATE_REG = intr_state_mask;

  // Restore Interrupt Enable
  *I2S_INTR_ENABLE_REG = intr_enable_reg;
}
```
