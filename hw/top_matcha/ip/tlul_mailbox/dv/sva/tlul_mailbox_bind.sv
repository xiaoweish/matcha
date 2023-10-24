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


module tlul_mailbox_bind;

  bind tlul_mailbox tlul_assert #(
    .EndpointType("Device")
  ) tlul_assert_device (
    .clk_i,
    .rst_ni,
    .h2d  (core0_tl_i),
    .d2h  (core0_tl_o)
  );

  bind tlul_mailbox tlul_mailbox_csr_assert_fpv tlul_mailbox_csr_assert (
    .clk_i,
    .rst_ni,
    .h2d    (core0_tl_i),
    .d2h    (core0_tl_o)
  );

endmodule
