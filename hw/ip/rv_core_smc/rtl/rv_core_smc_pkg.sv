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

//
// rv_core_ibex package
//

package rv_core_smc_pkg;

  typedef struct packed {
    logic en;
    logic [31:0] matching_region;
    logic [31:0] remap_addr;
  } region_cfg_t;

  typedef struct packed {
    // previous valid is true only during double fault
    logic prev_valid;
    logic [31:0] prev_exception_pc;
    logic [31:0] prev_exception_addr;
    smc_pkg::crash_dump_t current;
  } cpu_crash_dump_t;

endpackage // rv_core_smc_pkg
