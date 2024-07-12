// Copyright 2024 Google LLC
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
//
// ------------------- W A R N I N G: A U T O - G E N E R A T E D   C O D E !! -------------------//
// PLEASE DO NOT HAND-EDIT THIS FILE. IT HAS BEEN AUTO-GENERATED WITH THE FOLLOWING COMMAND:
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0



package clkmgr_pkg;

  typedef enum int {
    HintMainAes = 0,
    HintMainHmac = 1,
    HintMainKmac = 2,
    HintMainOtbn = 3
  } hint_names_e;

  // clocks generated and broadcast
  typedef struct packed {
    logic clk_io_div4_powerup;
    logic clk_aon_powerup;
    logic clk_main_powerup;
    logic clk_io_powerup;
    logic clk_usb_powerup;
    logic clk_io_div2_powerup;
    logic clk_smc_powerup;
    logic clk_ml_powerup;
    logic clk_video_powerup;
    logic clk_audio_powerup;
    logic clk_aon_secure;
    logic clk_aon_peri;
    logic clk_aon_timers;
    logic clk_main_aes;
    logic clk_main_hmac;
    logic clk_main_kmac;
    logic clk_main_otbn;
    logic clk_io_div4_infra;
    logic clk_main_infra;
    logic clk_smc_infra;
    logic clk_usb_infra;
    logic clk_io_infra;
    logic clk_ml_infra;
    logic clk_video_infra;
    logic clk_audio_infra;
    logic clk_io_div4_secure;
    logic clk_main_secure;
    logic clk_smc_secure;
    logic clk_io_div4_timers;
    logic clk_io_div4_peri;
    logic clk_io_div2_peri;
    logic clk_io_peri;
    logic clk_usb_peri;
    logic clk_video_peri;
    logic clk_ml_peri;
    logic clk_audio_peri;
    logic clk_smc_peri;
  } clkmgr_out_t;

  // clock gating indication for alert handler
  typedef struct packed {
    prim_mubi_pkg::mubi4_t io_div4_powerup;
    prim_mubi_pkg::mubi4_t aon_powerup;
    prim_mubi_pkg::mubi4_t main_powerup;
    prim_mubi_pkg::mubi4_t io_powerup;
    prim_mubi_pkg::mubi4_t usb_powerup;
    prim_mubi_pkg::mubi4_t io_div2_powerup;
    prim_mubi_pkg::mubi4_t smc_powerup;
    prim_mubi_pkg::mubi4_t ml_powerup;
    prim_mubi_pkg::mubi4_t video_powerup;
    prim_mubi_pkg::mubi4_t audio_powerup;
    prim_mubi_pkg::mubi4_t aon_secure;
    prim_mubi_pkg::mubi4_t aon_peri;
    prim_mubi_pkg::mubi4_t aon_timers;
    prim_mubi_pkg::mubi4_t main_aes;
    prim_mubi_pkg::mubi4_t main_hmac;
    prim_mubi_pkg::mubi4_t main_kmac;
    prim_mubi_pkg::mubi4_t main_otbn;
    prim_mubi_pkg::mubi4_t io_div4_infra;
    prim_mubi_pkg::mubi4_t main_infra;
    prim_mubi_pkg::mubi4_t smc_infra;
    prim_mubi_pkg::mubi4_t usb_infra;
    prim_mubi_pkg::mubi4_t io_infra;
    prim_mubi_pkg::mubi4_t ml_infra;
    prim_mubi_pkg::mubi4_t video_infra;
    prim_mubi_pkg::mubi4_t audio_infra;
    prim_mubi_pkg::mubi4_t io_div4_secure;
    prim_mubi_pkg::mubi4_t main_secure;
    prim_mubi_pkg::mubi4_t smc_secure;
    prim_mubi_pkg::mubi4_t io_div4_timers;
    prim_mubi_pkg::mubi4_t io_div4_peri;
    prim_mubi_pkg::mubi4_t io_div2_peri;
    prim_mubi_pkg::mubi4_t io_peri;
    prim_mubi_pkg::mubi4_t usb_peri;
    prim_mubi_pkg::mubi4_t video_peri;
    prim_mubi_pkg::mubi4_t ml_peri;
    prim_mubi_pkg::mubi4_t audio_peri;
    prim_mubi_pkg::mubi4_t smc_peri;
  } clkmgr_cg_en_t;

  parameter int NumOutputClk = 37;


  typedef struct packed {
    logic [4-1:0] idle;
  } clk_hint_status_t;

  parameter clk_hint_status_t CLK_HINT_STATUS_DEFAULT = '{
    idle: {4{1'b1}}
  };

endpackage // clkmgr_pkg
