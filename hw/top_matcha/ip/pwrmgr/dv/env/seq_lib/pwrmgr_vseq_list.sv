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


`include "pwrmgr_base_vseq.sv"
`include "pwrmgr_aborted_low_power_vseq.sv"
`include "pwrmgr_lowpower_wakeup_race_vseq.sv"
`include "pwrmgr_reset_vseq.sv"
`include "pwrmgr_smoke_vseq.sv"
`include "pwrmgr_stress_all_vseq.sv"
`include "pwrmgr_wakeup_reset_vseq.sv"
`include "pwrmgr_wakeup_vseq.sv"
`include "pwrmgr_common_vseq.sv"
`include "pwrmgr_repeat_wakeup_reset_vseq.sv"
`include "pwrmgr_sw_reset_vseq.sv"
`include "pwrmgr_esc_clk_rst_malfunc_vseq.sv"
`include "pwrmgr_sec_cm_ctrl_config_regwen_vseq.sv"
`include "pwrmgr_global_esc_vseq.sv"
`include "pwrmgr_glitch_vseq.sv"
`include "pwrmgr_disable_rom_integrity_check_vseq.sv"
`include "pwrmgr_reset_invalid_vseq.sv"
`include "pwrmgr_lowpower_invalid_vseq.sv"
