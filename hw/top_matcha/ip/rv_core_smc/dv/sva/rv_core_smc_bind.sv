// Copyright lowRISC contributors.
// Copyright 2023 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

module rv_core_smc_bind;

  bind rv_core_smc tlul_assert #(
    .EndpointType("Host")
  ) tlul_assert_host_instr (
    .clk_i,
    .rst_ni,
    .h2d  (tl_i_o),
    .d2h  (tl_i_i)
  );

  // Note: This is actually a TLUH bus.
  bind rv_core_smc tlul_assert #(
    .EndpointType("Host")
  ) tlul_assert_host_data (
    .clk_i,
    .rst_ni,
    .h2d  (tl_d_o),
    .d2h  (tl_d_i)
  );

endmodule
