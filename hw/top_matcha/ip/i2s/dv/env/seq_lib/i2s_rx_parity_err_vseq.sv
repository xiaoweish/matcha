// Copyright 2023 Google LLC
// Copyright lowRISC contributors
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


// test rx parity error
// cross rx/tx watermark/overflow with parity error in this seq
class i2s_rx_parity_err_vseq extends i2s_fifo_overflow_vseq;
  `uvm_object_utils(i2s_rx_parity_err_vseq)

  `uvm_object_new

  virtual task send_rx_byte(byte data);
    cfg.m_i2s_agent_cfg.en_rx_checks = 0; // disable rx checks in monitor
    drive_rx_error_byte(.parity_err($urandom_range(0, 9) == 0), // 10%
                        .frame_err (0),
                        .data      (data));
    cfg.m_i2s_agent_cfg.en_rx_checks = 1;
  endtask

endclass : i2s_rx_parity_err_vseq
