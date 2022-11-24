// Copyright 2022 Google LLC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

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
