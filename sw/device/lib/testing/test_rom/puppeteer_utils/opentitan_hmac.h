/*
 * Copyright 2023 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */


#ifndef SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_OPENTITAN_HMAC_H_
#define SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_OPENTITAN_HMAC_H_
#include <stdint.h>

//------------------------------------------------------------------------------
// Register map for OpenTitan's HMAC peripheral, from
// https://docs.opentitan.org/hw/ip/hmac/doc/

struct OpenTitanHMAC {
  uint32_t INTR_STATE;   // Interrupt State Register
  uint32_t INTR_ENABLE;  // Interrupt Enable Register
  uint32_t INTR_TEST;    // Interrupt Test Register
  uint32_t ALERT_TEST;   // Alert Test Register
  uint32_t CFG;          // HMAC Configuration register.
  uint32_t CMD;          // HMAC command register
  uint32_t STATUS;       // HMAC Status register
  uint32_t ERR_CODE;     // HMAC Error Code
  uint32_t WIPE_SECRET;  // Randomize internal secret registers.
  uint32_t KEY_0;        // HMAC Secret Key
  uint32_t KEY_1;        // HMAC Secret Key
  uint32_t KEY_2;        // HMAC Secret Key
  uint32_t KEY_3;        // HMAC Secret Key
  uint32_t KEY_4;        // HMAC Secret Key
  uint32_t KEY_5;        // HMAC Secret Key
  uint32_t KEY_6;        // HMAC Secret Key
  uint32_t KEY_7;        // HMAC Secret Key
  uint32_t DIGEST_0;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t DIGEST_1;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t DIGEST_2;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t DIGEST_3;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t DIGEST_4;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t DIGEST_5;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t DIGEST_6;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t DIGEST_7;  // Digest output. If HMAC is disabled, the register shows
                      // result of SHA256
  uint32_t MSG_LENGTH_LOWER;  // Received Message Length calculated by the HMAC
                              // in bits [31:0]
  uint32_t MSG_LENGTH_UPPER;  // Received Message Length calculated by the HMAC
                              // in bits [63:32]
};

//------------------------------------------------------------------------------

#endif  // SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_OPENTITAN_HMAC_H_
