// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

`include "i2s_base_vseq.sv"
`include "i2s_tx_rx_vseq.sv"
`include "i2s_smoke_vseq.sv"
`include "i2s_common_vseq.sv"
`include "i2s_fifo_full_vseq.sv"
`include "i2s_fifo_overflow_vseq.sv"
`include "i2s_fifo_reset_vseq.sv"
`include "i2s_rx_oversample_vseq.sv"
`include "i2s_intr_vseq.sv"
`include "i2s_noise_filter_vseq.sv"
`include "i2s_tx_ovrd_vseq.sv"
`include "i2s_rx_start_bit_filter_vseq.sv"
`include "i2s_rx_parity_err_vseq.sv"
`include "i2s_loopback_vseq.sv"
`include "i2s_perf_vseq.sv"
`include "i2s_long_xfer_wo_dly_vseq.sv"
`include "i2s_stress_all_vseq.sv"
