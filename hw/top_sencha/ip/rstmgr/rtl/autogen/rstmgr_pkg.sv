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
//

package rstmgr_pkg;

  // Power domain parameters
  parameter int PowerDomains = 2;
  parameter int DomainAonSel = 0;
  parameter int Domain0Sel = 1;

  // Number of non-always-on domains
  parameter int OffDomains = PowerDomains-1;

  // positions of software controllable reset bits
  parameter int SPI_DEVICE = 0;
  parameter int SPI_HOST0 = 1;
  parameter int SPI_HOST1 = 2;
  parameter int SPI_HOST2 = 3;
  parameter int USB = 4;
  parameter int USB_AON = 5;
  parameter int I2C0 = 6;
  parameter int I2C1 = 7;
  parameter int I2C2 = 8;
  parameter int SMC = 9;
  parameter int ML = 10;
  parameter int CAM_I2C = 11;
  parameter int VIDEO = 12;
  parameter int AUDIO = 13;

  // resets generated and broadcast
  // SEC_CM: LEAF.RST.SHADOW
  typedef struct packed {
    logic [PowerDomains-1:0] rst_por_aon_n;
    logic [PowerDomains-1:0] rst_por_n;
    logic [PowerDomains-1:0] rst_por_io_n;
    logic [PowerDomains-1:0] rst_por_io_div2_n;
    logic [PowerDomains-1:0] rst_por_io_div4_n;
    logic [PowerDomains-1:0] rst_por_usb_n;
    logic [PowerDomains-1:0] rst_por_smc_n;
    logic [PowerDomains-1:0] rst_por_ml_n;
    logic [PowerDomains-1:0] rst_por_video_n;
    logic [PowerDomains-1:0] rst_por_audio_n;
    logic [PowerDomains-1:0] rst_lc_shadowed_n;
    logic [PowerDomains-1:0] rst_lc_n;
    logic [PowerDomains-1:0] rst_lc_aon_n;
    logic [PowerDomains-1:0] rst_lc_io_n;
    logic [PowerDomains-1:0] rst_lc_io_div2_n;
    logic [PowerDomains-1:0] rst_lc_io_div4_shadowed_n;
    logic [PowerDomains-1:0] rst_lc_io_div4_n;
    logic [PowerDomains-1:0] rst_lc_usb_n;
    logic [PowerDomains-1:0] rst_lc_smc_n;
    logic [PowerDomains-1:0] rst_lc_ml_n;
    logic [PowerDomains-1:0] rst_lc_video_n;
    logic [PowerDomains-1:0] rst_lc_audio_n;
    logic [PowerDomains-1:0] rst_sys_n;
    logic [PowerDomains-1:0] rst_sys_io_div4_n;
    logic [PowerDomains-1:0] rst_spi_device_n;
    logic [PowerDomains-1:0] rst_spi_host0_n;
    logic [PowerDomains-1:0] rst_spi_host1_n;
    logic [PowerDomains-1:0] rst_spi_host2_n;
    logic [PowerDomains-1:0] rst_usb_n;
    logic [PowerDomains-1:0] rst_usb_aon_n;
    logic [PowerDomains-1:0] rst_i2c0_n;
    logic [PowerDomains-1:0] rst_i2c1_n;
    logic [PowerDomains-1:0] rst_i2c2_n;
    logic [PowerDomains-1:0] rst_smc_n;
    logic [PowerDomains-1:0] rst_ml_n;
    logic [PowerDomains-1:0] rst_cam_i2c_n;
    logic [PowerDomains-1:0] rst_video_n;
    logic [PowerDomains-1:0] rst_audio_n;
  } rstmgr_out_t;

  // reset indication for alert handler
  typedef struct packed {
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_aon;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_io;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_io_div2;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_io_div4;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_usb;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_smc;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_ml;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_video;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] por_audio;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_shadowed;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_aon;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_io;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_io_div2;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_io_div4_shadowed;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_io_div4;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_usb;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_smc;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_ml;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_video;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] lc_audio;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] sys;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] sys_io_div4;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] spi_device;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] spi_host0;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] spi_host1;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] spi_host2;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] usb;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] usb_aon;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] i2c0;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] i2c1;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] i2c2;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] smc;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] ml;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] cam_i2c;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] video;
    prim_mubi_pkg::mubi4_t [PowerDomains-1:0] audio;
  } rstmgr_rst_en_t;

  parameter int NumOutputRst = 38 * PowerDomains;

  // cpu reset requests and status
  typedef struct packed {
    logic ndmreset_req;
  } rstmgr_cpu_t;

  // exported resets

  // default value for rstmgr_ast_rsp_t (for dangling ports)
  parameter rstmgr_cpu_t RSTMGR_CPU_DEFAULT = '{
    ndmreset_req: '0
  };

  // Enumeration for pwrmgr hw reset inputs
  localparam int ResetWidths = $clog2(rstmgr_reg_pkg::NumTotalResets);
  typedef enum logic [ResetWidths-1:0] {
    ReqPeriResetIdx[0:1],
    ReqMainPwrResetIdx,
    ReqEscResetIdx,
    ReqNdmResetIdx
  } reset_req_idx_e;

  // Enumeration for reset info bit idx
  typedef enum logic [ResetWidths-1:0] {
    InfoPorIdx,
    InfoLowPowerExitIdx,
    InfoSwResetIdx,
    InfoPeriResetIdx[0:1],
    InfoMainPwrResetIdx,
    InfoEscResetIdx,
    InfoNdmResetIdx
  } reset_info_idx_e;


endpackage // rstmgr_pkg
