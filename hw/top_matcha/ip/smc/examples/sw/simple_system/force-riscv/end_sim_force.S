LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
LUI x30, 0
#JALR x0, x30, 0
#JAL x0, 188
#SRLI x4, x23, 0x16
#ANDI x4, x4, 1023
#SLLI x4, x4, 0x2
#ADD x4, x24, x4
#ADD x7, x4, x0
#LW x14, x4, 0
#ADD x19, x14, x0
#ADDI x9, x0, 1
#ANDI x14, x14, 15
#BEQ x14, x9, 4
#JALR x0, x1, 0
#BNE x28, x0, 4
#JALR x0, x1, 0
#ADDI x28, x28, -1
#ADD x9, x19, x0
#SRLI x9, x9, 0xa
#SLLI x24, x9, 0xc
#SRLI x4, x23, 0xc
#ANDI x4, x4, 1023
#SLLI x4, x4, 0x2
#ADD x4, x24, x4
#ADD x7, x4, x0
#LW x14, x4, 0
#ADD x19, x14, x0
#ADDI x9, x0, 1
#ANDI x14, x14, 15
#BEQ x14, x9, 4
#JALR x0, x1, 0
#BNE x28, x0, 4
#JALR x0, x1, 0
#ADDI x28, x28, -1
#ADD x9, x19, x0
#SRLI x9, x9, 0xa
#SLLI x24, x9, 0xc
#ADDI x10, x10, -4
#SW x28, x10, 0
#ADDI x10, x10, -4
#SW x24, x10, 0
#ADDI x10, x10, -4
#SW x23, x10, 0
#CSRRS satp, x0, x24
#ADDI x9, x0, 3
#BNE x9, x22, 6
#CSRRS mtval, x0, x23
#JAL x0, 4
#CSRRS stval, x0, x23
#SLLI x24, x24, 0xc
#ADDI x28, x0, 1
#ADDI x10, x10, -4
#SW x1, x10, 0
#JAL x1, -100
#LW x1, x10, 0
#ADDI x10, x10, 4
#ADD x9, x28, x0
#LW x23, x10, 0
#ADDI x10, x10, 4
#LW x24, x10, 0
#ADDI x10, x10, 4
#LW x28, x10, 0
#ADDI x10, x10, 4
#ADD x21, x9, x0
#JALR x0, x1, 0
#ADDI x10, x10, -4
#SW x1, x10, 0
#ADDI x10, x10, -4
#SW x4, x10, 0
#ADDI x10, x10, -4
#SW x14, x10, 0
#ADDI x10, x10, -4
#SW x9, x10, 0
#ADDI x10, x10, -4
#SW x19, x10, 0
#ADDI x10, x10, -4
#SW x7, x10, 0
#ADDI x10, x10, -4
#SW x21, x10, 0
#ADDI x10, x10, -4
#SW x20, x10, 0
#ADDI x10, x10, -4
#SW x22, x10, 0
#ADDI x22, x0, 3
#CSRRS mcause, x0, x20
#SLLI x21, x20, 0x1
#SRLI x21, x21, 0x1
#JAL x1, 40
#LW x22, x10, 0
#ADDI x10, x10, 4
#LW x20, x10, 0
#ADDI x10, x10, 4
#LW x21, x10, 0
#ADDI x10, x10, 4
#LW x7, x10, 0
#ADDI x10, x10, 4
#LW x19, x10, 0
#ADDI x10, x10, 4
#LW x9, x10, 0
#ADDI x10, x10, 4
#LW x14, x10, 0
#ADDI x10, x10, 4
#LW x4, x10, 0
#ADDI x10, x10, 4
#LW x1, x10, 0
#ADDI x10, x10, 4
#MRET
#AUIPC x9, 0
#ADDI x9, x9, 20
#SLLI x14, x21, 0x2
#ADD x9, x14, x9
#JALR x0, x9, 0
#JAL x0, 32
#JAL x0, 40
#JAL x0, 38
#JAL x0, 36
#JAL x0, 34
#JAL x0, 32
#JAL x0, 30
#JAL x0, 28
#JAL x0, 46
#JAL x0, 44
#JAL x0, 22
#JAL x0, 40
#JAL x0, 446
#JAL x0, 444
#JAL x0, 14
#JAL x0, 440
#CSRRS mtval, x0, x9
#ORI x9, x9, 3
#XORI x9, x9, 3
#CSRRW mepc, x9, x0
#JALR x0, x1, 0
#ADDI x9, x0, 1
#BNE x22, x9, 10
#CSRRS sepc, x0, x9
#ADDI x9, x9, 4
#CSRRW sepc, x9, x0
#JAL x0, 8
#CSRRS mepc, x0, x9
#ADDI x9, x9, 4
#CSRRW mepc, x9, x0
#JALR x0, x1, 0
#ADDI x9, x0, 1
#BEQ x19, x9, 8
#ADDI x9, x0, 2
#BEQ x19, x9, 48
#JAL x0, 78
#ADDI x9, x0, 1
#BNE x22, x9, 22
#CSRRS sstatus, x0, x14
#ADDI x9, x0, 1
#SLLI x9, x9, 0x8
#XORI x4, x9, -1
#AND x14, x4, x14
#OR x14, x9, x14
#CSRRW sstatus, x14, x0
#LW x9, x7, 0
#CSRRW sepc, x9, x0
#JAL x0, 20
#CSRRS mstatus, x0, x14
#ADDI x9, x0, 1
#SLLI x9, x9, 0xb
#XORI x4, x9, -1
#AND x14, x4, x14
#OR x14, x9, x14
#CSRRW mstatus, x14, x0
#LW x9, x7, 0
#CSRRW mepc, x9, x0
#JAL x0, 52
#ADDI x9, x0, 1
#BNE x22, x9, 12
#LW x9, x7, 0
#CSRRW sstatus, x9, x0
#LW x9, x7, 4
#CSRRW sepc, x9, x0
#JAL x0, 10
#LW x9, x7, 0
#CSRRW mstatus, x9, x0
#LW x9, x7, 4
#CSRRW mepc, x9, x0
#LW x9, x7, 8
#CSRRW satp, x9, x0
#LW x19, x7, 12
#LW x7, x7, 16
#JAL x0, 20
#ADDI x9, x0, 1
#BNE x22, x9, 10
#CSRRS sepc, x0, x9
#ADDI x9, x9, 4
#CSRRW sepc, x9, x0
#JAL x0, 8
#CSRRS mepc, x0, x9
#ADDI x9, x9, 4
#CSRRW mepc, x9, x0
#JALR x0, x1, 0
#CSRRS mtval, x0, x9
#CSRRS mstatus, x0, x28
#SRLI x28, x28, 0xb
#ANDI x28, x28, 3
#ORI x14, x19, 1
#BEQ x19, x14, 6
#SW x14, x7, 0
#JALR x0, x1, 0
#ADDI x14, x0, 0
#BEQ x24, x14, 10
#ANDI x14, x19, 14
#ADDI x4, x0, 0
#BNE x14, x4, 4
#JALR x0, x1, 0
#ORI x14, x19, 2
#BEQ x19, x14, 24
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ADDI x14, x0, 15
#BNE x21, x14, 28
#ORI x14, x19, 4
#BEQ x19, x14, 24
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ADDI x14, x0, 12
#BNE x21, x14, 28
#ORI x14, x19, 8
#BEQ x19, x14, 24
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ADDI x14, x0, 0
#BNE x28, x14, 28
#ORI x14, x19, 16
#BEQ x19, x14, 24
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ORI x14, x19, 64
#BEQ x19, x14, 24
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ADDI x14, x0, 15
#BNE x21, x14, 28
#ORI x14, x19, 128
#BEQ x19, x14, 24
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ADDI x14, x0, 1
#BNE x28, x14, 62
#ADDI x14, x0, 12
#BNE x21, x14, 30
#ORI x14, x19, 16
#BNE x19, x14, 54
#XORI x14, x19, 16
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ORI x14, x19, 16
#BNE x19, x14, 26
#XORI x14, x19, 16
#SW x14, x7, 0
#ANDI x14, x24, 32
#ADDI x4, x0, 32
#BNE x14, x4, 6
#SFENCE.VMA x0, x9
#JAL x0, 10
#CSRRS satp, x0, x14
#SLLI x14, x14, 0x1
#SRLI x14, x14, 0x17
#SFENCE.VMA x14, x9
#JALR x0, x1, 0
#ADDI x14, x0, 0
#BEQ x24, x14, 34
#ADDI x4, x0, 1023
#SLLI x4, x4, 0xa
#ADD x14, x4, x0
#ADDI x23, x0, 1
#BEQ x24, x23, 14
#SLLI x4, x4, 0x9
#OR x14, x14, x4
#ADDI x23, x0, 2
#BEQ x24, x23, 6
#SLLI x4, x4, 0x9
#OR x14, x14, x4
#XORI x14, x14, -1
#AND x14, x19, x14
#BEQ x19, x14, 6
#SW x14, x7, 0
#JALR x0, x1, 0
#JALR x0, x1, 0
#ADDI x10, x10, -4
#SW x1, x10, 0
#ADDI x10, x10, -4
#SW x23, x10, 0
#ADDI x10, x10, -4
#SW x24, x10, 0
#ADDI x10, x10, -4
#SW x28, x10, 0
#ADDI x10, x10, -4
#SW x1, x10, 0
#JAL x1, -640
#LW x1, x10, 0
#ADDI x10, x10, 4
#ADD x24, x21, x0
#ADD x21, x20, x0
#ADDI x10, x10, -4
#SW x1, x10, 0
#JAL x1, -336
#LW x1, x10, 0
#ADDI x10, x10, 4
#LW x28, x10, 0
#ADDI x10, x10, 4
#LW x24, x10, 0
#ADDI x10, x10, 4
#LW x23, x10, 0
#ADDI x10, x10, 4
#LW x1, x10, 0
#ADDI x10, x10, 4
#JALR x0, x1, 0
#JAL x0, -51526
#JAL x0, 64
#ADDI x10, x10, -4
#SW x1, x10, 0
#ADDI x10, x10, -4
#SW x4, x10, 0
#ADDI x10, x10, -4
#SW x14, x10, 0
#ADDI x10, x10, -4
#SW x9, x10, 0
#ADDI x10, x10, -4
#SW x19, x10, 0
#ADDI x10, x10, -4
#SW x7, x10, 0
#ADDI x10, x10, -4
#SW x21, x10, 0
#ADDI x10, x10, -4
#SW x20, x10, 0
#ADDI x10, x10, -4
#SW x22, x10, 0
#ADDI x22, x0, 1
#CSRRS scause, x0, x20
#SLLI x21, x20, 0x1
#SRLI x21, x21, 0x1
#JAL x1, 40
#LW x22, x10, 0
#ADDI x10, x10, 4
#LW x20, x10, 0
#ADDI x10, x10, 4
#LW x21, x10, 0
#ADDI x10, x10, 4
#LW x7, x10, 0
#ADDI x10, x10, 4
#LW x19, x10, 0
#ADDI x10, x10, 4
#LW x9, x10, 0
#ADDI x10, x10, 4
#LW x14, x10, 0
#ADDI x10, x10, 4
#LW x4, x10, 0
#ADDI x10, x10, 4
#LW x1, x10, 0
#ADDI x10, x10, 4
#SRET
#AUIPC x9, 0
#ADDI x9, x9, 20
#SLLI x14, x21, 0x2
#ADD x9, x14, x9
#JALR x0, x9, 0
#JAL x0, -1892
#JAL x0, -1884
#JAL x0, -1886
#JAL x0, -1888
#JAL x0, -1890
#JAL x0, -1892
#JAL x0, -1894
#JAL x0, -1896
#JAL x0, -1878
#JAL x0, -1880
#JAL x0, -1902
#JAL x0, -1884
#JAL x0, -1478
#JAL x0, -1480
#JAL x0, -1910
#JAL x0, -1484
#CSRRS mhartid, x0, x13
#LUI x27, 256
#MUL x27, x13, x27
#LUI x8, -524288
#ADD x8, x27, x8
#JALR x0, x8, 0
#LUI x8, 262977
#ADDI x8, x8, 301
#CSRRW misa, x8, x0
#LUI x6, 49158
#ADDI x6, x6, 905
#CSRRW mstatus, x6, x0
#LUI x17, -357144
#ADDI x17, x17, 703
#CSRRW satp, x17, x0
#LUI x14, 56193
#CSRRW stvec, x14, x0
#LUI x3, 0
#ADDI x3, x3, 24
#CSRRW scause, x3, x0
#LUI x18, 56192
#CSRRW mtvec, x18, x0
#LUI x4, 49158
#ADDI x4, x4, 905
#CSRRW mstatus, x4, x0
#LUI x26, 350320
#CSRRW medeleg, x26, x0
#LUI x28, 0
#ADDI x28, x28, 24
#CSRRW mcause, x28, x0
#LUI x10, -390798
#ADDI x10, x10, -104
#LUI x9, -312915
#ADDI x9, x9, 373
#LUI x7, 403160
#ADDI x7, x7, 631
#LUI x5, 324553
#ADDI x5, x5, 1490
#LUI x30, 280414
#ADDI x30, x30, 1222
#LUI x16, -241007
#ADDI x16, x16, -1356
#LUI x15, -45186
#ADDI x15, x15, -1064
#LUI x3, -524271
#CSRRW mepc, x3, x0
#LUI x3, 49160
#ADDI x3, x3, -1143
#CSRRW mstatus, x3, x0
#LUI x3, 514046
#ADDI x3, x3, -1343
#MRET
#LUI x16, 32
#ADDI x16, x16, 347
#SW x16, x16, -339
#JAL x0, 0
#ADD x7, x9, x5
