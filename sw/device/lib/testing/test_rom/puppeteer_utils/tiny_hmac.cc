// Copyright 2023 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.


#include "sw/device/lib/testing/test_rom/puppeteer_utils/tiny_hmac.h"

#include "hmac_regs.h"  // NOLINT(build/include_subdir) Generated.
#include "hw/top_matcha/sw/autogen/top_matcha.h"  // Generated.

//------------------------------------------------------------------------------

TinyHMAC::TinyHMAC(TinyIO io) : io(io) {
  hmac = (volatile OpenTitanHMAC*)TOP_MATCHA_HMAC_BASE_ADDR;
  fifo = (volatile uint32_t*)(TOP_MATCHA_HMAC_BASE_ADDR +
                              HMAC_MSG_FIFO_REG_OFFSET);
}

//------------------------------------------------------------------------------

void TinyHMAC::init(uint32_t* key) {
  hmac->CFG = 0;
  hmac->INTR_ENABLE = 0;
  hmac->INTR_STATE = 0xFFFFFFFF;

  if (key) {
    hmac->KEY_0 = key[0];
    hmac->KEY_1 = key[1];
    hmac->KEY_2 = key[2];
    hmac->KEY_3 = key[3];
    hmac->KEY_4 = key[4];
    hmac->KEY_5 = key[5];
    hmac->KEY_6 = key[6];
    hmac->KEY_7 = key[7];
    hmac->CFG = (1 << HMAC_CFG_HMAC_EN_BIT) | (1 << HMAC_CFG_SHA_EN_BIT) |
                (1 << HMAC_CFG_ENDIAN_SWAP_BIT);
  } else {
    hmac->CFG = (1 << HMAC_CFG_SHA_EN_BIT) | (1 << HMAC_CFG_ENDIAN_SWAP_BIT);
  }

  hmac->CMD = (1 << HMAC_CMD_HASH_START_BIT);
}

//------------------------------------------------------------------------------

void TinyHMAC::hash(uint8_t* buffer, int size) {
  while (size >= 4) {
    while (hmac->STATUS & (1 << HMAC_STATUS_FIFO_FULL_BIT)) {
    }
    *fifo = *reinterpret_cast<uint32_t*>(buffer);
    buffer += 4;
    size -= 4;
  }

  while (size) {
    while (hmac->STATUS & (1 << HMAC_STATUS_FIFO_FULL_BIT)) {
    }
    *(volatile uint8_t*)fifo = *buffer;
    buffer += 1;
    size -= 1;
  }
}

//------------------------------------------------------------------------------

void TinyHMAC::finish(uint32_t* digest) {
  hmac->CMD = (1 << HMAC_CMD_HASH_PROCESS_BIT);
  while ((hmac->INTR_STATE & (1 << HMAC_INTR_STATE_HMAC_DONE_BIT)) == 0) {
  }
  if (digest) {
    digest[0] = hmac->DIGEST_0;
    digest[1] = hmac->DIGEST_1;
    digest[2] = hmac->DIGEST_2;
    digest[3] = hmac->DIGEST_3;
    digest[4] = hmac->DIGEST_4;
    digest[5] = hmac->DIGEST_5;
    digest[6] = hmac->DIGEST_6;
    digest[7] = hmac->DIGEST_7;
  }
}

//------------------------------------------------------------------------------

void TinyHMAC::wait_empty() {
  while ((hmac->STATUS & (1 << HMAC_STATUS_FIFO_EMPTY_BIT)) == 0) {
  }
}

//------------------------------------------------------------------------------
