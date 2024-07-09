// Copyright 2024 Google LLC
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

//############################################################################
// *Name: ast_bhv_pkg
// *Module Description: AST Behavioral Package
//############################################################################
`ifdef __AST_BHV_PKG_SV
`else
`define __AST_BHV_PKG_SV

package ast_bhv_pkg;

  /////////////////////////////////
  // Delay Parameters from Spec
  /////////////////////////////////
`ifndef SYNTHESIS
  // POKs
  parameter time VCC_POK_RDLY    = 3us;
  parameter time VCC_POK_FDLY    = 500ns;
  parameter time VCAON_POK_RDLY  = 3us;
  parameter time VCAON_POK_FDLY  = 500ns;
  parameter time VCMAIN_POK_RDLY = 3us;
  parameter time VCMAIN_POK_FDLY = 500ns;
  parameter time VIO_POK_RDLY    = 3us;
  parameter time VIO_POK_FDLY    = 500ns;
  // Main Regulator
  parameter time MPVCC_RDLY      = 5us;
  parameter time MPVCC_FDLY      = 100ns;
  parameter time MPPD_RDLY       = 50us;
  parameter time MPPD_FDLY       = 1us;
  // Clocks
  parameter time SYS_EN_RDLY     = 5us;
  parameter time USB_EN_RDLY     = 5us;
  // Reduced for simulation from 50ms
  parameter time USB_VAL_RDLY    = 80ns;  // 50ms
  parameter time USB_VAL_FDLY    = 80ns;
  parameter time IO_EN_RDLY      = 5us;
  parameter time AON_EN_RDLY     = 5us;
  parameter time RNG_EN_RDLY     = 5us;
`endif  // of SYNTHESIS
  // ADC
  parameter int unsigned AdcCnvtClks = 22;

endpackage  // of ast_bhv_pkg
`endif // of __AST_BHV_PKG_SV
