//------------------------------------------------
// Open source headers should come here
//------------------------------------------------
//
// SV Package file for the VC Top level design

package vc_pkg;

  parameter int KB = 1024;
  parameter int MB = KB * KB;

  // VC Core related parameters
  parameter int VcDw = 512;     // number of bits

  parameter int VcDb = VcDw / 8; // number of bytes

  //------------------------------------------------------------------------
  // D-Mem related parameters
  parameter int DMemSize = 4 * MB;

  parameter int DMemAw = $clog2(DMemSize);  // Width of address bus

  // Physical Macro related parameters
  parameter int DMemMacroDepth = 8 * KB;

  parameter int DMemMacroWidth = 32;

  parameter int DMemMacroBytes = DMemMacroWidth / 8;

  parameter int DMemRows = (DMemSize * 8) / (VcDw * DMemMacroDepth);

  parameter int DMemCols = VcDw / DMemMacroWidth;

  parameter int DMemMacroAw = $clog2(DMemMacroDepth);
  //------------------------------------------------------------------------

  //------------------------------------------------------------------------
  // I-Mem related parameters
  parameter int IMemSize = 128 * KB;

  parameter int IMemAw = $clog2(IMemSize);  // Width of address bus

  // Physical Macro related parameters
  parameter int IMemMacroDepth = 8 * KB;

  parameter int IMemMacroWidth = 32;

  parameter int IMemRows = (IMemSize * 8) / (IMemMacroWidth * IMemMacroDepth);

  parameter int IMemCols = 1;

  parameter int IMemMacroAw = $clog2(IMemMacroDepth);
  //------------------------------------------------------------------------



  // TLUL related parameters
  parameter TlDw = 32;

  parameter TlMaskWd = TlDw / 8;

  parameter TlSizeWd = $clog2(TlMaskWd);

  typedef enum logic [2:0] {
    Get            = 3'h4,
    PutFullData    = 3'h0,
    PutPartialData = 3'h1
  } a_opcode_t;

  typedef enum logic [2:0] {
    AccessAckData = 3'h1,
    AccessAck     = 3'h0
  } d_opcode_t;

endpackage : vc_pkg

