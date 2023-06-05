#ifndef SW_DEVICE_EXAMPLES_I2S_RECORD_PLAYBACK_I2S_RECORD_PLAYBACK_H_
#define SW_DEVICE_EXAMPLES_I2S_RECORD_PLAYBACK_I2S_RECORD_PLAYBACK_H_

#include <stdint.h>

const uint32_t kMessageGpioPressed = 0xdeadbeef;
const uint32_t kMessageGpioReleased = 0x21524110;
const uint32_t kMessageEnableLed = 0xcafeb0ba;
const uint32_t kMessageDisableLed = 0x35014f45;

#endif  // SW_DEVICE_EXAMPLES_I2S_RECORD_PLAYBACK_I2S_RECORD_PLAYBACK_H_
