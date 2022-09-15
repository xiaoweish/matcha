// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
package ahb_pkg;

  typedef struct packed {
      logic   [top_pkg::TL_AW-1:0]  haddr;
      logic  [top_pkg::TL_SZW-1:0]  hsize;
      logic                  [1:0]  hburst;
      logic   [top_pkg::TL_DW-1:0]  hwdata;
      logic                  [1:0]  htrans;
      logic                         hwrite;
      logic                         hsel;
      logic                         hready;//as hready_in for ahb slave
    } ahb_h2d_t;

  typedef struct packed {
      logic   [top_pkg::TL_DW-1:0]  hrdata;
      logic                         hready;
      logic                         hresp;
    } ahb_d2h_t;

endpackage
