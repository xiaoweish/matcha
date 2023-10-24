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
// SV Package file for the ML Top level design

package ml_pkg;

  parameter int KB = 1024;
  parameter int MB = KB * KB;

  // VC Core related parameters
  parameter int VcDw = 256;     // number of bits

  parameter int VcDb = VcDw / 8; // number of bytes

  //------------------------------------------------------------------------
  // D-Mem related parameters
  parameter int DMemSize = 4 * MB;

  parameter int DMemAw = $clog2(DMemSize);  // Width of address bus

  // Physical Macro related parameters
  // TO-DO (pbf): DMemMacroDepth to be decided.
  parameter int DMemMacroDepth = 8 * KB;

  parameter int DMemMacroWidth = 32;

  parameter int DMemMacroBytes = DMemMacroWidth / 8;

  parameter int DMemRows = (DMemSize * 8) / (VcDw * DMemMacroDepth);

  parameter int DMemCols = VcDw / DMemMacroWidth;

  parameter int DMemMacroAw = $clog2(DMemMacroDepth);
  //------------------------------------------------------------------------


endpackage : ml_pkg

