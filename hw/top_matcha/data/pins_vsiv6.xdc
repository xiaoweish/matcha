## Copyright lowRISC contributors.
## Licensed under the Apache License, Version 2.0, see LICENSE for details.
## SPDX-License-Identifier: Apache-2.0

## VSI V6 FPGA Board.
## TO-DO (Stefan): need change all of the package pin for the FPGA in VSI V6 board.

## Clock Signal: 50Mhz REFCLK (Pin AR48 at Bank 42) global clock
set_property -dict { PACKAGE_PIN AR48 IOSTANDARD LVCMOS18 } [get_ports { IO_CLK }]; # FPGA_A_OSCCLKIN1

## Clock constraints
## set via clocks.xdc

## Preserve prim_prince modules and setup multi-cycle paths
## These are no longer required, but kept here as a reference
## set_property KEEP_HIERARCHY TRUE [get_cells top_matcha/u_flash_eflash/gen_flash_banks[*].i_core/u_scramble/u_cipher]
## set_multicycle_path -setup 2 -through [get_pins -of_objects [get_cells top_matcha/u_flash_eflash/gen_flash_banks[*].i_core/u_scramble/u_cipher]]
## set_multicycle_path -hold 1  -through [get_pins -of_objects [get_cells top_matcha/u_flash_eflash/gen_flash_banks[*].i_core/u_scramble/u_cipher]]

#set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets IO_SDCK_IBUF]; # SDCK clock to be ignored

## FORMAT - constraint definition #NEXUS_NET #V6_NET (#NEXUS_NET to be deleted after xdc complete)

## LEDs 0,1,2,3,5 in Bank 68 :: LED 4 in Bank 70 LVCMOS12
set_property -dict { PACKAGE_PIN F25  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOA8 }]; #LED_B_0      #FPGA_A_LED0
set_property -dict { PACKAGE_PIN R22  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOB0 }]; #LED_B_1      #FPGA_A_LED1
set_property -dict { PACKAGE_PIN L24  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOB1 }]; #LED_B_2      #FPGA_A_LED2
set_property -dict { PACKAGE_PIN K23  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOB2 }]; #LED_B_3      #FPGA_A_LED3
set_property -dict { PACKAGE_PIN R12  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOB3 }]; #LED_B_4      #FPGA_A_LED4
set_property -dict { PACKAGE_PIN G26  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOB4 }]; #LED_B_5      #FPGA_A_LED5
set_property -dict { PACKAGE_PIN T25  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOB5 }]; #LED_B_6      #FPGA_A_LED6
set_property -dict { PACKAGE_PIN P50  DRIVE 8 IOSTANDARD LVCMOS18 } [get_ports { IOB6 }]; #LED_B_7      #FPGA_A_EXTB_LA06_P (SMC J15)
#modified top_matcha.hjson in an attempt to delete IOs that don't really fit on the V6 yet.

## Buttons in Bank 70 LVCMOS12
set_property -dict { PACKAGE_PIN N16 IOSTANDARD LVCMOS12 } [get_ports { POR_N }];   #pushbutton PBA1   #FPGA_A_PB0

## Switches (4 in Bank70 for V6: FPGA_A_SW[0-3] LVCMOS12, to DIP Switch SW3)
set_property -dict { PACKAGE_PIN G16 DRIVE 2 IOSTANDARD LVCMOS12 }  [get_ports { IOA0 }];   #FPGA_SW0          #FPGA_A_SW0
set_property -dict { PACKAGE_PIN H13 DRIVE 2 IOSTANDARD LVCMOS12 }  [get_ports { IOA1 }];   #FPGA_SW1          #FPGA_A_SW1
set_property -dict { PACKAGE_PIN H16 DRIVE 2 IOSTANDARD LVCMOS12 }  [get_ports { IOA2 }];   #FPGA_SW2          #FPGA_A_SW2
set_property -dict { PACKAGE_PIN L14 DRIVE 2 IOSTANDARD LVCMOS12 }  [get_ports { IOA3 }];   #FPGA_SW3          #FPGA_A_SW3

##Unavailable on V6 (only 4 DIP switches on FPGA_A or FPGA_B)## > sending to SMC connector to complete mapping
## Switches 4,5,6,7 can be added externally if necessary. Routed directly to J28 headers.
set_property -dict { PACKAGE_PIN J48 IOSTANDARD LVCMOS18 }  [get_ports { IOA4 }];  #FPGA_SW4          #FPGA_A_EXTB_LA10_P (SMC J15)
set_property -dict { PACKAGE_PIN J49 IOSTANDARD LVCMOS18 }  [get_ports { IOA5 }];  #FPGA_SW5          #FPGA_A_EXTB_LA10_N (SMC J15)
set_property -dict { PACKAGE_PIN M40 IOSTANDARD LVCMOS18 }  [get_ports { IOA6 }];  #FPGA_SW6          #FPGA_A_EXTB_LA14_P (SMC J15)
set_property -dict { PACKAGE_PIN L40 IOSTANDARD LVCMOS18 }  [get_ports { IOA7 }];  #FPGA_SW7          #FPGA_A_EXTB_LA14_N (SMC J15)

##Unavailable on V6 (No onboard MCU) - Option 2: Routing directly to GPIO is the only option.
## SPI_Device  Option 1: (SPI Device connect to SPI1 to MCU through 1v8<->3V3 level shifter, Bank60 LVCMOS18)
#set_property -dict { PACKAGE_PIN H46 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CLK }]; #SCK (SPI1_SCK/FPGA_MCU_1P8_5)     #FPGA_A_EXTB_LA18_P_CC (SMC J15)
#set_property -dict { PACKAGE_PIN G46 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D0 }];  #SDI (SPI1_MOSI/FPGA_MCU_1P8_3)    #FPGA_A_EXTB_LA18_N_CC (SMC J15)
#set_property -dict { PACKAGE_PIN J53 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D1 }];  #SDO (SPI1_MISO/FPGA_MCU_1P8_4)    #FPGA_A_EXTB_LA27_P    (SMC J15)
#set_property -dict { PACKAGE_PIN H53 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CS_L }];#CSB (SPI1_NSS/FPGA_MCU_1P8_6)     #FPGA_A_EXTB_LA27_N    (SMC J15)

## SPI_Device  Option 2: (SPI Device direct to GPIO at J28 (no ADBUS SPI on V6) at 1.8V, Bank LVCMOS18)
set_property -dict { PACKAGE_PIN M49 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CLK }];  #SCK (FT_AD0_SCK)                  #FPGA_A_EXTB_LA05_P (SMC J15)
set_property -dict { PACKAGE_PIN L49 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D0 }];   #SDI (FT_AD1_MOSI)                 #FPGA_A_EXTB_LA05_N (SMC J15)
set_property -dict { PACKAGE_PIN P41 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D1 }];   #SDO (FT_AD2_MISO)                 #FPGA_A_EXTB_LA09_P (SMC J15)
set_property -dict { PACKAGE_PIN N41 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CS_L }]; #CSB (FT_AD3_SS)                   #FPGA_A_EXTB_LA09_N (SMC J15)

## JTAG (Dedicate JTAG pin header for ARM/RISC-V, connected to header J26 through level shifter U20 TXS0108E)
## in bank 65 and 66 LVCMOS18
## This is different from CW310 in which JTAG and SPI_Device are overlaid.
## TODO(pbf): Check PULLUP/DN for JTAG signals
set_property -dict { PACKAGE_PIN C34 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR0 }];      #JTAG TMS  (FPGA_ARM_TMS)    #(FPGA_A_ARM_TMS)  (JTAG U20)
set_property -dict { PACKAGE_PIN E33 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR1 }];      #JTAG TDO  (FPGA_ARM_TDO)    #(FPGA_A_ARM_TDO)  (JTAG U20)
set_property -dict { PACKAGE_PIN D31 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR2 }];      #JTAG TDI  (FPGA_ARM_TDI)    #(FPGA_A_ARM_TDI)  (JTAG U20)
set_property -dict { PACKAGE_PIN B31 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR3 }];      #JTAG TCK  (FPGA_ARM_TCLK)   #(FPGA_A_ARM_TCLK) (JTAG U20)
set_property -dict { PACKAGE_PIN B32 IOSTANDARD LVCMOS18 } [get_ports { IOR4 }];                        #JTAG_TRST (FPGA_ARAM_TRSTN) #(FPGA_A_ARM_TRSTn)(JTAG U20)
set_property -dict { PACKAGE_PIN N47 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { IO_JSRST_N }];  #JTAG SRST (FPGA_ARM_NSRST)  #FPGA_A_EXTB_LA01_P_CC (SMC J15)

## SPI Flash identical to what is used on Nexus will be on HPS board on SMC connector. Pins TBD. Temporary routing to onboard QSPI GD5E1GQ4RBY U65 (eqiuvalent GD5F1GQ4UEYIGR)
## SPI HOST (connected to FLASH1 U6 on Nexus, FPGA Bank 73, LVCMOS18)
set_property -dict { PACKAGE_PIN M46 IOSTANDARD LVCMOS18 } [get_ports { SPI_HOST_CLK }];                #SCK (FLASH1_SCK)  #FPGA_A_GPIO5  (bank47) SCLK     #TODO SMC J14
set_property -dict { PACKAGE_PIN P48 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D0 }]; #SDO (FLASH1_D0)   #FPGA_A_GPIO6  (bank47) SI/SIO0  #TODO SMC J14
set_property -dict { PACKAGE_PIN B26 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D1 }]; #SD1 (FLASH1_D1)   #FPGA_A_GPIO2  (bank53) SO/SIO1  #TODO SMC J14
set_property -dict { PACKAGE_PIN M41 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D2 }]; #SD2 (FLASH1_D2)   #FPGA_A_GPIO3  (bank48) WP/SIO2  #TODO SMC J14
set_property -dict { PACKAGE_PIN K47 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D3 }]; #SD3 (FLASH1_D3)   #FPGA_A_GPIO4  (bank52) HLD/SIO3 #TODO SMC J14
set_property -dict { PACKAGE_PIN C39 IOSTANDARD LVCMOS18 } [get_ports { SPI_HOST_CS_L }];               #CSB (FLASH1_CSB)  #FPGA_A_GPIO1  (bank52) CS       #TODO SMC J14
## TODO(pbf): assign reset pin for external Flash.
#set_property -dict { PACKAGE_PIN C15 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_RST_L }]; #CSB (FLASH1_CSB)


## Need to drop all these PMOD signals for now to accomodate the lack of GPIO on V6 board
## Nexus PMOD3 connect to interace Connector (J263, 3.3V through level shifter), 
set_property -dict { PACKAGE_PIN M44  IOSTANDARD LVCMOS18 } [get_ports { IOC2 }];        #PMOD3_1_FPGA  #FPGA_A_EXTB_LA13_P     (SMC J15)
set_property -dict { PACKAGE_PIN L44  IOSTANDARD LVCMOS18 } [get_ports { IOC3 }];        #PMOD3_2_FPGA  #FPGA_A_EXTB_LA13_N     (SMC J15)
set_property -dict { PACKAGE_PIN M51  IOSTANDARD LVCMOS18 } [get_ports { IOC4 }];        #PMOD3_3_FPGA  #FPGA_A_EXTB_LA17_P_CC  (SMC J15)
set_property -dict { PACKAGE_PIN M52  IOSTANDARD LVCMOS18 } [get_ports { IOC5 }];        #PMOD3_4_FPGA  #FPGA_A_EXTB_LA17_N_CC  (SMC J15)
set_property -dict { PACKAGE_PIN L52  IOSTANDARD LVCMOS18 } [get_ports { IOC6 }];        #PMOD3_7_FPGA  #FPGA_A_EXTB_LA23_P     (SMC J15)
set_property -dict { PACKAGE_PIN L53  IOSTANDARD LVCMOS18 } [get_ports { IOC7 }];        #PMOD3_8_FPGA  #FPGA_A_EXTB_LA23_N     (SMC J15)
set_property -dict { PACKAGE_PIN K45  IOSTANDARD LVCMOS18 } [get_ports { IOC8 }];        #PMOD3_9_FPGA  #FPGA_A_EXTB_LA26_P     (SMC J15)
set_property -dict { PACKAGE_PIN K46  IOSTANDARD LVCMOS18 } [get_ports { IOC9 }];        #PMOD3_10_FPGA #FPGA_A_EXTB_LA26_N     (SMC J15)

## Nexus PMOD1 and 2 for Valiant camera parallel interace Connector (J255) ## VSI V6 HPS DEMO routed to J14
## Placeholder for now, will enable when RTL code ready for ISP and Camera interface.     #OLD_NAME    #NET_NAME_NEXUS     #VSI NET NAME
set_property -dict { PACKAGE_PIN H37  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D0 }];   #PCAM_D0     #FMC_LA03_P (61)    #FPGA_A_EXTA_LA03_P
set_property -dict { PACKAGE_PIN K31  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D1 }];   #PCAM_D1     #FMC_LA19_P (62)    #FPGA_A_EXTA_LA20_P (50)    MOVED TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN N37  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D2 }];   #PCAM_D2     #FMC_LA01_CC_P (61) #FPGA_A_EXTA_LA01_P_CC (51)
set_property -dict { PACKAGE_PIN V39  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D3 }];   #PCAM_D3     #FMC_LA20_P (60)    #FPGA_A_EXTA_LA15_P ()      MOVED TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN J39  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D4 }];   #PCAM_D4     #FMC_LA02_P (61)    #FPGA_A_EXTA_LA02_P (51)
set_property -dict { PACKAGE_PIN H31  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D5 }];   #PCAM_D5     #FMC_LA15_P (60)    #FPGA_A_EXTA_LA16_P (50)    MOVED TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN N39  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D6 }];   #PCAM_D6     #FMC_LA00_CC_P (61) #FPGA_A_EXTA_LA00_P_CC (51)
set_property -dict { PACKAGE_PIN J33  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_D7 }];   #PCAM_D7     #FMC_LA16_P (60)    #FPGA_A_EXTA_LA11_P (50)    MOVED TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN L33  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_PCLK}];  #PCAM_PCLK   #FMC_LA17_CC_P (60) #FPGA_A_EXTA_LA17_P_CC (50)
set_property -dict { PACKAGE_PIN V37  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_MCLK }]; #PCAM_MCLK   #FMC_LA18_CC_P (60) #FPGA_A_EXTA_LA18_P_CC (51)
set_property -dict { PACKAGE_PIN V36  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_FVLD }]; #PCAM_FVLD   #FMC_LA21_P (62)    #FPGA_A_EXTA_LA22_P (51)    MOVED TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN T38  IOSTANDARD LVCMOS18 } [get_ports { ISP_DVP_LVLD }]; #PCAM_LVLD   #FMC_LA23_P (60)    #FPGA_A_EXTA_LA19_P (51)    MOVED TODO: UPDATE NEXUS
## TO-DO(pbf): Later we may switchBE34 CAM_I2C pin to MIO instead of DIO, so IOR10 and IOR7 was reserved for it.
#set_property -dict { PACKAGE_PIN   IOSTANDARD LVCMOS18 } [get_ports { IOR10 }];      #PCAM_SCL/PMOD2_9_FPGA   #
#set_property -dict { PACKAGE_PIN   IOSTANDARD LVCMOS18 } [get_ports { IOR7 }];       #PCAM_SDA/PMOD2_3_FPGA   #
set_property -dict { PACKAGE_PIN G34  IOSTANDARD LVCMOS18 } [get_ports { CAM_SCL }];     #PCAM_SCL/PMOD4_9_FPGA   #FPGA_A_EXTA_LA07_P  TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN G32  IOSTANDARD LVCMOS18 } [get_ports { CAM_SDA }];     #PCAM_SDA/PMOD2_3_FPGA   #FPGA_A_EXTA_LA12_P  TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN P33  IOSTANDARD LVCMOS18 } [get_ports { CAM_INT }];     #PMOD2_4_FPGA            #FPGA_A_EXTA_LA23_P  TODO: UPDATE NEXUS
set_property -dict { PACKAGE_PIN P49  IOSTANDARD LVCMOS18 } [get_ports { CAM_TRIG }];    #PMOD2_10_FPGA           #NOT USED IN HPS > MAPPED TO FPGA_A_EXTB_LA04_P


## Nexus PMOD4 Connector (J264)
set_property -dict { PACKAGE_PIN MAY3450 IOSTANDARD LVCMOS18 } [get_ports { IO_TRIGGER }];        #J264 PIN 1 PMOD4_1_FPGA- Capture Trigger   #FPGA_A_EXTB_LA08_P
set_property -dict { PACKAGE_PIN L50 IOSTANDARD LVCMOS18 } [get_ports { IO_CLKOUT }];         #J264 PIN 2 PMOD4_2_FPGA - Target clock     #FPGA_A_EXTB_LA08_N

## Not used - route to header PMOD4 for now. 
set_property -dict { PACKAGE_PIN H51  IOSTANDARD LVCMOS18 } [get_ports { USB_P }];            #PMOD4_3_FPGA    #FPGA_A_EXTB_LA12_P
set_property -dict { PACKAGE_PIN H52  IOSTANDARD LVCMOS18 } [get_ports { USB_N }];            #PMOD4_4_FPGA    #FPGA_A_EXTB_LA12_N
set_property -dict { PACKAGE_PIN N42  IOSTANDARD LVCMOS18 } [get_ports { IO_USB_SENSE0 }];    #PMOD4_7_FPGA    #FPGA_A_EXTB_LA16_P
set_property -dict { PACKAGE_PIN M42  IOSTANDARD LVCMOS18 } [get_ports { IO_USB_DNPULLUP0 }]; #PMOD4_8_FPGA    #FPGA_A_EXTB_LA16_N
set_property -dict { PACKAGE_PIN N53  IOSTANDARD LVCMOS18 } [get_ports { IO_USB_DPPULLUP0 }]; #PMOD4_9_FPGA    #FPGA_A_EXTB_LA20_P

## Not used - - route to header  J271 for now. Bank63 LVCMOS18
set_property -dict { PACKAGE_PIN N54  IOSTANDARD LVCMOS18 } [get_ports { IOB7 }];             #EXP1x10_J271_P3 #FPGA_A_EXTB_LA20_N
set_property -dict { PACKAGE_PIN K52  IOSTANDARD LVCMOS18 } [get_ports { IOB8 }];             #EXP1x10_J271_P5 #FPGA_A_EXTB_LA22_P
set_property -dict { PACKAGE_PIN K53  IOSTANDARD LVCMOS18 } [get_ports { IOB9 }];             #EXP1x10_J271_P7 #FPGA_A_EXTB_LA22_N

## UART0 (Security Core UART0, default connect to FTDI CDBUS, late may map to SOM_FPGA_GPIO for in-system monitor) *USB CHIP U23
## Bank 65, LVCMOS18
set_property -dict { PACKAGE_PIN U30 IOSTANDARD LVCMOS18 } [get_ports { IOC11 }];      #FTDI_RX_FPGA_TX_1P8 - Matcha UART0 TX  #FPGA_A_UART_TXD1
set_property -dict { PACKAGE_PIN T27  IOSTANDARD LVCMOS18 } [get_ports { IOC10 }];     #FTDI_TX_FPGA_RX_1P8 - Matcha UART0 RX  #FPGA_A_UART_RXD1
#set_property -dict { PACKAGE_PIN BC20 IOSTANDARD LVCMOS18 } [get_ports { xx }];        #FTDI_FPGA_CTS - not used in Matcha
#set_property -dict { PACKAGE_PIN BE20 IOSTANDARD LVCMOS18 } [get_ports { xx }];        #FTDI_FPGA_RTS - not used in Matcha

## Only single USB-UART chip CP2103 (U23) on board. So UART1 is routed out to J28 headers
## UART1 (Security Core UART1 or SMC core UART, default connect to CP2103 U250, Bank 74, LVCMOS18
## late may map to SOM_FPGA_GPIO for in-system monitor)
set_property -dict { PACKAGE_PIN E53 IOSTANDARD LVCMOS18 } [get_ports { IOC9 }];        #FPGA_UART_TX - Matcha UART1 TX         #FPGA_A_GPIO9  (bank48)
set_property -dict { PACKAGE_PIN F49 IOSTANDARD LVCMOS18 } [get_ports { IOC8 }];        #FPGA_UART_RX - Matcha UART1 RX         #FPGA_A_GPIO10 (bank48)
#set_property -dict { PACKAGE_PIN P22 IOSTANDARD LVCMOS18 } [get_ports { xx }];         #FPGA_UART_CTS - not used in Matcha
#set_property -dict { PACKAGE_PIN R22 IOSTANDARD LVCMOS18 } [get_ports { xx }];         #FPGA_UART_RTS - not used in Matcha

#Moved USB to end
## TI TUSB1T1105AMHX USB Transceiver "usbdev" testing, Bank 64 LVCMOS18  
set_property -dict { PACKAGE_PIN AW23  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DP_TX }];               #USB0_VPO     #FPGA_A_EXTB_LA25_P
set_property -dict { PACKAGE_PIN AW22  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DN_TX }];               #USB0_VMO     #FPGA_A_EXTB_LA25_N
set_property -dict { PACKAGE_PIN AY22  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DP_RX }];               #USB0_VP      #FPGA_A_EXTB_LA29_P
set_property -dict { PACKAGE_PIN BA22  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DN_RX }];               #USB0_VM      #FPGA_A_EXTB_LA29_N
## USRUSB_SOFTCONN(not used, conneted to PMOD4_10_FPGA as placeholder)
set_property -dict { PACKAGE_PIN BC40  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DPPULLUP }];                          #FPGA_A_EXTB_LA31_P
## Roman added USB voltage sense pin to AY17 of Bank65  of Nexus FPGA in the latest revision board.
set_property -dict { PACKAGE_PIN AY17  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_SENSE }];               #USB0_VBUS_SENSEB #FPGA_A_EXTB_LA31_N
set_property -dict { PACKAGE_PIN AU21  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_OE_N }];                #USB0_OEB         #FPGA_A_EXTB_LA33_P
set_property -dict { PACKAGE_PIN AV21  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_D_RX }];                #USB0_RCV         #FPGA_A_EXTB_LA33_N
## TODO(pbf): Re-use port IO_UPHY_SPD/SUS for MODE/CFG of TI USB1T1105A tranciver. Need to tie either high or low with logic.
set_property -dict { PACKAGE_PIN BA21  IOSTANDARD LVCMOS18 PULLTYPE PULLUP} [get_ports { IO_UPHY_SPD }];  #USB0_MODE        #FPGA_A_EXTB_LA02_P
set_property -dict { PACKAGE_PIN AT21  IOSTANDARD LVCMOS18 PULLTYPE PULLUP} [get_ports { IO_UPHY_SUS }];  #USB0_CFG         #FPGA_A_EXTB_LA02_N

## Configuration options, can be used for all designs
set_property CONFIG_VOLTAGE 1.8 [current_design]
## Different from 7 Series or UltraScale, no CFGBVS pin in UltraScal+ device,
## Became RSVGND pin and need to be connected to GND (as Nexus schematic pin AB11)
set_property CFGBVS GND [current_design]
