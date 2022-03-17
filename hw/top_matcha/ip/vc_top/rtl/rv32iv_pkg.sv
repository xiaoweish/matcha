// package for rv32iv core

package rv32iv;  // ri lint_check_waive MOD_OVERWRITE

parameter int XLEN = 32;
parameter int VLEN = 512;
parameter int VLMAX = 8 * VLEN / 8;  // LMUL*VLEN/SEW Section 3.3.2

parameter int VL_WD = $clog2(VLMAX+1);

// shorthands for signed and unsigned words
typedef logic signed [XLEN-1:0] s_word_t;  // signed word
typedef logic        [XLEN-1:0] u_word_t;  // unsigned word

// shorthand for 8-bit wide lanes of vector ALU
`define LANE 8*i +: 8


// Create a union of different SEW combinations
typedef union packed {
  logic [(VLEN/32)-1:0][31:0]  data_32b;
  logic [(VLEN/16)-1:0][15:0]  data_16b;
  logic [(VLEN/8) -1:0][7:0]   data_8b;
} vlen_t;

// below enum lists are copied from Table 24.2 of standard
// "Volume I: RISC-V Unprivileged ISA V20191214-draft"

// instruction types for RV32I
// R: register-register operations
// I: short-immediates and loads
// S: Stores
// B: Conditional branching
// U: long immediates
// J: unconditional jumps
typedef enum logic [2:0] {R, I, S, B, U, J} itype_t;

// all instructions of RV32I and some of RVV
// note that AND, OR, and XOR are reserved words in Verilog, so we use
// AND_, OR_, XOR_ instead
typedef enum logic [6:0] {
  LUI,
  AUIPC,
  JAL,
  JALR,
  BEQ,
  BNE,
  BLT,
  BGE,
  BLTU,
  BGEU,
  LB,
  LH,
  LW,
  LBU,
  LHU,
  SB,
  SH,
  SW,
  ADDI,
  SLTI,
  SLTIU,
  XORI,
  ORI,
  ANDI,
  SLLI,
  SRLI,
  SRAI,
  ADD,
  SUB,
  SLL,
  SLT,
  SLTU,
  XOR_,
  SRL,
  SRA,
  OR_,
  AND_,
  FENCE,
  ECALL,
  EBREAK,
  ILLEGAL,
  VADD_VV,
  VADD_VX,
  VADD_VI,
  VWADDU_VV,
  VWADD_VV,
  VWADDU_WV,
  VWADD_WV,
  VWMUL_VV,
  VWMULU_VV,
  VWMULU_VX,
  VWMUL_VX,
  VLBU_V,
  VMACC_VV,
  VSB_V,
  VMV_V_V,
  VMAX_VV,
  VMAX_VX,
  VWREDSUM_VS,
  VRGATHER_VV,
  VRGATHER_VX,
  VRGATHER_VI,
  VSLIDE1UP_VX,
  VSLIDE1DOWN_VX,
  // Vector Conguration Instructions
  VSETVLI,
  VSETIVLI,
  VSETVL
} instr_t;

// instruction class: scalar, vector-arith, vector-permute, vector-memory,
// vector-csr
typedef enum logic [2:0] {
  SC,
  VA,
  VP,
  VM,
  VC
} iclass_t;

// instruction struct including operands
typedef struct packed {
  logic       vm;   // vector mask
  instr_t     instr;
  iclass_t    iclass;
  logic [XLEN-1:0] imm;  // immediate value
  logic [4:0] src1; // source 1: rs1 or vs1
  logic [4:0] src2; // source 2: rs2 or vs2
  logic [4:0] dest; // destination: rd or vd
  logic       d_en; // destination enable
} op_t;

// VSEW encoding
// Refer Section 3.3.1 of Vector Extensions 1.0-draft-20210129
typedef enum logic [2:0] {
  e8    = 3'b000,
  e16   = 3'b001,
  e32   = 3'b010,
  e64   = 3'b011,  // Not supported. For base extension max SEW = max(XLEN)
  e128  = 3'b100,  // Reserved
  e256  = 3'b101,  // Reserved
  e512  = 3'b110,  // Reserved
  e1024 = 3'b111   // Reserved
} sew_t;

// Value for SEW is (8 << sew_t)
parameter int SEW[7:0] = '{1024, 512, 256, 128,
                            64,  32,  16,   8};

// LMUL encoding
// Refer Section 3.3.2 of Vector Extensions 1.0-draft-20210129
typedef enum logic [2:0] {
  m1   = 3'b000,
  m2   = 3'b001,
  m4   = 3'b010,
  m8   = 3'b011,

  mf2  = 3'b111,
  mf4  = 3'b110,
  mf8  = 3'b101   // Not supported
} lmul_t;

// VTYPE CSR Definition
// Reference Section 3.3 of Vector Extensions 1.0-draft-20210129
typedef struct packed {
  logic          vill;  // 31   Illegal value if set
  logic [30:8]   rsrvd; // 30:8 Reserved (write 0)
  logic          vma;   // 7    Vector mask agnostic
  logic          vta;   // 6    Vector tail agnostic
  sew_t          vsew;  // 5:3  Selected element width (SEW) setting
  lmul_t         vlmul; // 2:0  Vector register group multiplier (LMUL) setting
} vtype_t;

endpackage
