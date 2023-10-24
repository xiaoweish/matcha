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


// performance test with 0 delay to access fifo, less delay to access interrupts
class i2s_perf_vseq extends i2s_fifo_full_vseq;
  `uvm_object_utils(i2s_perf_vseq)

  `uvm_object_new

  constraint dly_to_access_fifo_c {
    dly_to_access_fifo == 0;
  }

  constraint dly_to_next_trans_c {
    dly_to_next_trans == 0;
  }

  constraint wait_for_idle_c {
    wait_for_idle == 0;
  }

  constraint dly_to_rx_read_c {
    dly_to_rx_read == 0;
  }

  constraint dly_to_access_intr_c {
    dly_to_access_intr dist {
      0                   :/ 5,
      [1      :100]       :/ 4,
      [101    :10_000]    :/ 1
    };
  }

endclass : i2s_perf_vseq
