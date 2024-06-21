// Copyright 2023 Google LLC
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

/* verilator lint_off DECLFILENAME */
/* verilator lint_off IMPORTSTAR */
import tl_package::*;
/* verilator lint_on IMPORTSTAR */

/**
 * Tile-Link Cached interface
 */
interface tlc_interface #(
    parameter TLAddressWidth = -1,
    parameter TLDataWidth    = -1,
    parameter TLIDWidth      = -1
);
  localparam MaskWidth = TLDataWidth / 8;

  // Bit-vector definitions
  typedef logic [TLIDWidth-1:0] id_t;
  typedef logic [TLAddressWidth-1:0] address_t;
  typedef logic [TLDataWidth-1:0] data_t;
  typedef logic [MaskWidth-1:0] mask_t;

  // Structure definitions
  typedef struct packed {
    a_opcode_e opcode;
    param_t    param;
    size_t     size;
    id_t       source;
    address_t  address;
  } a_control_t;

  typedef struct packed {
    mask_t mask;
    data_t data;
    logic  corrupt;
  } a_data_t;

  typedef struct packed {
    b_opcode_e opcode;
    param_t    param;
    size_t     size;
    id_t       source;
    address_t  address;
  } b_control_t;

  typedef struct packed {
    mask_t mask;
    data_t data;
    logic  corrupt;
  } b_data_t;

  typedef struct packed {
    c_opcode_e opcode;
    param_t    param;
    size_t     size;
    id_t       source;
    address_t  address;
  } c_control_t;

  typedef struct packed {
    data_t data;
    logic  corrupt;
  } c_data_t;

  typedef struct packed {
    d_opcode_e opcode;
    param_t    param;
    size_t     size;
    id_t       source;
    id_t       sink;
    logic      denied;
  } d_control_t;

  typedef struct packed {
    data_t data;
    logic  corrupt;
  } d_data_t;

  typedef struct packed {id_t sink;} e_control_t;

  // Channel definitions
  a_control_t ac;
  a_data_t ad;
  logic ar, av;

  b_control_t bc;
  b_data_t bd;
  logic br, bv;

  c_control_t cc;
  c_data_t cd;
  logic cr, cv;

  d_control_t dc;
  d_data_t dd;
  logic dr, dv;

  e_control_t ec;
  logic er, ev;

  // Port definitions
  modport initiator(
      output ac, ad, av,
      input ar,
      input bc, bd, bv,
      output br,
      output cc, cd, cv,
      input cr,
      input dc, dd, dv,
      output dr,
      output ec, er,
      input ev
  );

  modport target(
      input ac, ad, av,
      output ar,
      output bc, bd, bv,
      input br,
      input cc, cd, cv,
      output cr,
      output dc, dd, dv,
      input dr,
      input ec, er,
      output ev
  );

endinterface

/**
 * Tile-Link Uncached interface for both Heavyweight and Lightweight ports
 */
interface tlu_interface #(
    parameter TLAddressWidth = -1,
    parameter TLDataWidth = -1,
    parameter TLIDWidth = -1
);
  localparam MaskWidth = TLDataWidth / 8;

  // Bit-vector definitions
  typedef logic [TLIDWidth-1:0] id_t;
  typedef logic [TLAddressWidth-1:0] address_t;
  typedef logic [TLDataWidth-1:0] data_t;
  typedef logic [MaskWidth-1:0] mask_t;

  // Structure definitions
  typedef struct packed {
    a_opcode_e opcode;
    param_t    param;
    size_t     size;
    id_t       source;
    address_t  address;
  } a_control_t;

  typedef struct packed {
    mask_t mask;
    data_t data;
    logic  corrupt;
  } a_data_t;

  typedef struct packed {
    d_opcode_e opcode;
    /* param_t    param; */  // Unused in TL-UH
    size_t     size;
    id_t       source;
    /* id_t       sink; */  // Unused in TL-UH
    logic      denied;
  } d_control_t;

  typedef struct packed {
    data_t data;
    logic  corrupt;
  } d_data_t;

  // Channel definitions
  a_control_t ac;
  a_data_t ad;
  logic ar, av;
  parameter ac_size = $size(ac);
  parameter ad_size = $size(ad);

  d_control_t dc;
  d_data_t dd;
  logic dr, dv;
  parameter dc_size = $size(dc);
  parameter dd_size = $size(dd);

  // Port definitions
  modport initiator(output ac, ad, av, input ar, input dc, dd, dv, output dr);

  modport target(input ac, ad, av, output ar, output dc, dd, dv, input dr);

endinterface
