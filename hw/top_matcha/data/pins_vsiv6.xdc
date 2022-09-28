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
set_property -dict { PACKAGE_PIN W31  DRIVE 8 IOSTANDARD LVCMOS12 } [get_ports { IOB6 }]; #LED_B_7      #FPGA_A_GPIO0 #MOVE TO SMC CONNECTOR
#modified top_matcha.hjson in an attempt to delete IOs that don't really fit on the V6 yet.

## Buttons in Bank 70 LVCMOS12
set_property -dict { PACKAGE_PIN N16 IOSTANDARD LVCMOS12 } [get_ports { POR_N }]; #pushbutton PBA1      #FPGA_A_PB0

## Switches (4 in Bank70 for V6: FPGA_A_SW[0-3] LVCMOS18, to DIP Switch SW3)
set_property -dict { PACKAGE_PIN G16 IOSTANDARD LVCMOS18 }  [get_ports { IOA0 }]; #FPGA_SW0     #FPGA_A_SW0
set_property -dict { PACKAGE_PIN H13 IOSTANDARD LVCMOS18 }  [get_ports { IOA1 }]; #FPGA_SW1     #FPGA_A_SW1
set_property -dict { PACKAGE_PIN H16 IOSTANDARD LVCMOS18 }  [get_ports { IOA2 }]; #FPGA_SW2     #FPGA_A_SW2
set_property -dict { PACKAGE_PIN L14 IOSTANDARD LVCMOS18 }  [get_ports { IOA3 }]; #FPGA_SW3     #FPGA_A_SW3

##Unavailable on V6 (only 4 DIP switches on FPGA_A or FPGA_B)##
## Switches 4,5,6,7 can be added externally if necessary. Routed directly to J28 headers.
#set_property -dict { PACKAGE_PIN C39 IOSTANDARD LVCMOS18 }  [get_ports { IOA4 }]; #FPGA_SW4        #FPGA_A_GPIO1
#set_property -dict { PACKAGE_PIN B26 IOSTANDARD LVCMOS18 }  [get_ports { IOA5 }]; #FPGA_SW5        #FPGA_A_GPIO2
#set_property -dict { PACKAGE_PIN M41 IOSTANDARD LVCMOS18 }  [get_ports { IOA6 }]; #FPGA_SW6        #FPGA_A_GPIO3
#set_property -dict { PACKAGE_PIN K47 IOSTANDARD LVCMOS18 }  [get_ports { IOA7 }]; #FPGA_SW7        #FPGA_A_GPIO4

##Unavailable on V6 (No onboard MCU) - Option 2: Routing directly to GPIO is the only option.
## SPI_Device  Option 1: (SPI Device connect to SPI1 to MCU through 1v8<->3V3 level shifter, Bank60 LVCMOS18)
#set_property -dict { PACKAGE_PIN AT32 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CLK }]; #SCK (SPI1_SCK/FPGA_MCU_1P8_5)    #NA
#set_property -dict { PACKAGE_PIN AU33 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D0 }];  #SDI (SPI1_MOSI/FPGA_MCU_1P8_3)   #NA
#set_property -dict { PACKAGE_PIN AV34 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D1 }];  #SDO (SPI1_MISO/FPGA_MCU_1P8_4)   #NA
#set_property -dict { PACKAGE_PIN AU32 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CS_L }];#CSB (SPI1_NSS/FPGA_MCU_1P8_6)    #NA

## SPI_Device  Option 2: (SPI Device direct to GPIO at J28 (no ADBUS SPI on V6) at 1.8V, Bank LVCMOS18)
set_property -dict { PACKAGE_PIN M46 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CLK }]; #SCK (FT_AD0_SCK)       #SCK (FPGA_A_GPIO5)
set_property -dict { PACKAGE_PIN P46 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D0 }];  #SDI (FT_AD1_MOSI)      #SDI (FPGA_A_GPIO6)
set_property -dict { PACKAGE_PIN R53 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_D1 }];  #SDO (FT_AD2_MISO)      #SDO (FPGA_A_GPIO7)
set_property -dict { PACKAGE_PIN C51 IOSTANDARD LVCMOS18 } [get_ports { SPI_DEV_CS_L }];#CSB (FT_AD3_SS)        #CSB (FPGA_A_GPIO8)

## JTAG (Dedicate JTAG pin header for ARM/RISC-V, connected to header J26 through level shifter U20 TXS0108E)
## in bank 65 and 66 LVCMOS18
## This is different from CW310 in which JTAG and SPI_Device are overlaid.
## TODO(pbf): Check PULLUP/DN for JTAG signals
set_property -dict { PACKAGE_PIN C34 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR0 }];  #JTAG TMS (FPGA_ARM_TMS)        #(FPGA_A_ARM_TMS)
set_property -dict { PACKAGE_PIN E33 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR1 }];  #JTAG TDO (FPGA_ARM_TDO)        #(FPGA_A_ARM_TDO)
set_property -dict { PACKAGE_PIN D31 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR2 }];  #JTAG TDI (FPGA_ARM_TDI)        #(FPGA_A_ARM_TDI)
set_property -dict { PACKAGE_PIN B31 IOSTANDARD LVCMOS18 PULLTYPE PULLDOWN } [get_ports { IOR3 }];  #JTAG TCK (FPGA_ARM_TCLK)       #(FPGA_A_ARM_TCLK)
set_property -dict { PACKAGE_PIN B32 IOSTANDARD LVCMOS18 } [get_ports { IOR4 }];                    #JTAG_TRST (FPGA_ARAM_TRSTN)    #(FPGA_A_ARM_TRSTn)
set_property -dict { PACKAGE_PIN BC16 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { IO_JSRST_N }]; #JTAG SRST (FPGA_ARM_NSRST) ###NA NOT ON V6 JTAG CON###

## SPI Flash is single spi and 16Mb (2MB). Inadequate so routing to GPIO header. V6 has these spread over mutliple banks. May need updating.
## SPI HOST (connected to FLASH1 U6 on Nexus, FPGA Bank 73, LVCMOS18)
set_property -dict { PACKAGE_PIN E53 IOSTANDARD LVCMOS18 } [get_ports { SPI_HOST_CLK }];                #SCK (FLASH1_SCK)   #FPGA_A_GPIO9 (bank48)
set_property -dict { PACKAGE_PIN F49 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D0 }]; #SDO (FLASH1_D0)    #FPGA_A_GPIO10 (bank48)
set_property -dict { PACKAGE_PIN E48 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D1 }]; #SD1 (FLASH1_D1)    #FPGA_A_GPIO11 (bank48)
set_property -dict { PACKAGE_PIN J54 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D2 }]; #SD2 (FLASH1_D2)    #FPGA_A_GPIO12 (bank48)
set_property -dict { PACKAGE_PIN H42 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_D3 }]; #SD3 (FLASH1_D3)    #FPGA_A_GPIO13 (bank52)
set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS18 } [get_ports { SPI_HOST_CS_L }]; #CSB (FLASH1_CSB)                 #FPGA_A_GPIO14 (bank52)
## TODO(pbf): assign reset pin for external Flash.
#set_property -dict { PACKAGE_PIN C15 IOSTANDARD LVCMOS18 PULLTYPE PULLUP } [get_ports { SPI_HOST_RST_L }]; #CSB (FLASH1_CSB)

###################################################################################
####  ABOVE HAVE BEEN UPDATED to match V6 SCH ^ Below still requires updating  ####
###################################################################################

## Need to drop all these PMOD signals for now to accomodate the lack of GPIO on V6 board
## Nexus PMOD3 connect to interace Connector (J263, 3.3V through level shifter), Bank62 LVCMOS18
set_property -dict { PACKAGE_PIN AU40  IOSTANDARD LVCMOS18 } [get_ports { IOC2 }]; #PMOD3_1_FPGA
set_property -dict { PACKAGE_PIN AV40  IOSTANDARD LVCMOS18 } [get_ports { IOC3 }]; #PMOD3_2_FPGA
set_property -dict { PACKAGE_PIN AW40  IOSTANDARD LVCMOS18 } [get_ports { IOC4 }]; #PMOD3_3_FPGA
set_property -dict { PACKAGE_PIN AY39  IOSTANDARD LVCMOS18 } [get_ports { IOC5 }]; #PMOD3_4_FPGA
set_property -dict { PACKAGE_PIN AU39  IOSTANDARD LVCMOS18 } [get_ports { IOC6 }]; #PMOD3_7_FPGA
set_property -dict { PACKAGE_PIN AV39  IOSTANDARD LVCMOS18 } [get_ports { IOC7 }]; #PMOD3_8_FPGA
set_property -dict { PACKAGE_PIN AW37  IOSTANDARD LVCMOS18 } [get_ports { IOC8 }]; #PMOD3_9_FPGA
set_property -dict { PACKAGE_PIN AW38  IOSTANDARD LVCMOS18 } [get_ports { IOC9 }]; #PMOD3_10_FPGA

## Nexus PMOD1 and 2 for Valiant camera parallel interace Connector (J255), Bank63 LVCMOS18
## Placeholder for now, will enable when RTL code ready for ISP and Camera interface.
#set_property -dict { PACKAGE_PIN AK29  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D0 }]; #PMOD1_7_FPGA
#set_property -dict { PACKAGE_PIN AL29  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D1 }]; #PMOD1_1_FPGA
#set_property -dict { PACKAGE_PIN AL31  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D2 }]; #PMOD1_8_FPGA
#set_property -dict { PACKAGE_PIN AL32  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D3 }]; #PMOD1_2_FPGA
#set_property -dict { PACKAGE_PIN AL30  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D4 }]; #PMOD1_9_FPGA
#set_property -dict { PACKAGE_PIN AM29  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D5 }]; #PMOD1_3_FPGA
#set_property -dict { PACKAGE_PIN AM33  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D6 }]; #PMOD1_10_FPGA
#set_property -dict { PACKAGE_PIN AM32  IOSTANDARD LVCMOS18 } [get_ports { PCAM_D7 }]; #PMOD1_4_FPGA
#set_property -dict { PACKAGE_PIN AN33  IOSTANDARD LVCMOS18 } [get_ports { PCAM_PCLK}]; #PMOD2_1_FPGA
#set_property -dict { PACKAGE_PIN AN34  IOSTANDARD LVCMOS18 } [get_ports { PCAM_MCLK }]; #PMOD2_7_FPGA
#set_property -dict { PACKAGE_PIN AM31  IOSTANDARD LVCMOS18 } [get_ports { PCAM_FVLD }]; #PMOD2_2_FPGA
#set_property -dict { PACKAGE_PIN AP33  IOSTANDARD LVCMOS18 } [get_ports { PCAM_LVLD }]; #PMOD2_8_FPGA
## TO-DO(pbf): Later we may switch CAM_I2C pin to MIO instead of DIO, so IOR10 and IOR7 was reserved for it.
#set_property -dict { PACKAGE_PIN AR35  IOSTANDARD LVCMOS18 } [get_ports { IOR10 }];   #PCAM_SCL/PMOD2_9_FPGA
#set_property -dict { PACKAGE_PIN AT35  IOSTANDARD LVCMOS18 } [get_ports { IOR7 }];    #PCAM_SDA/PMOD2_3_FPGA
set_property -dict { PACKAGE_PIN AR35  IOSTANDARD LVCMOS18 } [get_ports { CAM_SCL }];  #PCAM_SCL/PMOD2_9_FPGA
set_property -dict { PACKAGE_PIN AT35  IOSTANDARD LVCMOS18 } [get_ports { CAM_SDA }];  #PCAM_SDA/PMOD2_3_FPGA
set_property -dict { PACKAGE_PIN AT36  IOSTANDARD LVCMOS18 } [get_ports { CAM_INT }];  #PMOD2_4_FPGA
set_property -dict { PACKAGE_PIN AT37  IOSTANDARD LVCMOS18 } [get_ports { CAM_TRIG }]; #PMOD2_10_FPGA


## Nexus PMOD4 Connector (J264) Bank63 LVCMOS18
set_property -dict { PACKAGE_PIN AY38 IOSTANDARD LVCMOS18 } [get_ports { IO_TRIGGER }]; #J264 PIN 1 PMOD4_1_FPGA- Capture Trigger
set_property -dict { PACKAGE_PIN BA39 IOSTANDARD LVCMOS18 } [get_ports { IO_CLKOUT }];  #J264 PIN 2 PMOD4_2_FPGA - Target clock

## TI TUSB1T1105AMHX USB Transceiver "usbdev" testing, Bank 64 LVCMOS18
set_property -dict { PACKAGE_PIN AW23  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DP_TX }]; #USB0_VPO
set_property -dict { PACKAGE_PIN AW22  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DN_TX }]; #USB0_VMO
set_property -dict { PACKAGE_PIN AY22   IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DP_RX }]; #USB0_VP
set_property -dict { PACKAGE_PIN BA22   IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DN_RX }]; #USB0_VM
## USRUSB_SOFTCONN(not used, conneted to PMOD4_10_FPGA as placeholder)
set_property -dict { PACKAGE_PIN BC40  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_DPPULLUP }];
## Roman added USB voltage sense pin to AY17 of Bank65  of Nexus FPGA in the latest revision board.
set_property -dict { PACKAGE_PIN AY17   IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_SENSE }]; #USB0_VBUS_SENSEB
set_property -dict { PACKAGE_PIN AU21  IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_OE_N }]; #USB0_OEB
set_property -dict { PACKAGE_PIN AV21   IOSTANDARD LVCMOS18 } [get_ports { IO_UPHY_D_RX }]; #USB0_RCV
## TODO(pbf): Re-use port IO_UPHY_SPD/SUS for MODE/CFG of TI USB1T1105A tranciver. Need to tie either high or low with logic.
set_property -dict { PACKAGE_PIN BA21  IOSTANDARD LVCMOS18 PULLTYPE PULLUP} [get_ports { IO_UPHY_SPD }]; #USB0_MODE
set_property -dict { PACKAGE_PIN AT21  IOSTANDARD LVCMOS18 PULLTYPE PULLUP} [get_ports { IO_UPHY_SUS }]; #USB0_CFG

## Not used - route to header PMOD4 for now. Bank62 LVCMOS18
set_property -dict { PACKAGE_PIN AW35   IOSTANDARD LVCMOS18 } [get_ports { USB_P }]; #PMOD4_3_FPGA
set_property -dict { PACKAGE_PIN AY35   IOSTANDARD LVCMOS18 } [get_ports { USB_N }]; #PMOD4_4_FPGA
set_property -dict { PACKAGE_PIN AY40   IOSTANDARD LVCMOS18 } [get_ports { IO_USB_SENSE0 }]; #PMOD4_7_FPGA
set_property -dict { PACKAGE_PIN BA40   IOSTANDARD LVCMOS18 } [get_ports { IO_USB_DNPULLUP0 }]; #PMOD4_8_FPGA
set_property -dict { PACKAGE_PIN AW36   IOSTANDARD LVCMOS18 } [get_ports { IO_USB_DPPULLUP0 }]; #PMOD4_9_FPGA

## Not used - - route to header  J271 for now. Bank63 LVCMOS18
set_property -dict { PACKAGE_PIN AJ30   IOSTANDARD LVCMOS18 } [get_ports { IOB7 }]; #EXP1x10_J271_P3
set_property -dict { PACKAGE_PIN AH30   IOSTANDARD LVCMOS18 } [get_ports { IOB8 }]; #EXP1x10_J271_P5
set_property -dict { PACKAGE_PIN AJ31   IOSTANDARD LVCMOS18 } [get_ports { IOB9 }]; #EXP1x10_J271_P7

## UART0 (Security Core UART0, default connect to FTDI CDBUS, late may map to SOM_FPGA_GPIO for in-system monitor)
## Bank 65, LVCMOS18
set_property -dict { PACKAGE_PIN BF20 IOSTANDARD LVCMOS18 } [get_ports { IOC11 }]; #FTDI_RX_FPGA_TX_1P8 - Matcha UART0 TX
set_property -dict { PACKAGE_PIN BD20  IOSTANDARD LVCMOS18 } [get_ports { IOC10 }]; #FTDI_TX_FPGA_RX_1P8 - Matcha UART0 RX
#set_property -dict { PACKAGE_PIN BC20 IOSTANDARD LVCMOS18 } [get_ports { xx }]; #FTDI_FPGA_CTS - not used in Matcha
#set_property -dict { PACKAGE_PIN BE20 IOSTANDARD LVCMOS18 } [get_ports { xx }]; #FTDI_FPGA_RTS - not used in Matcha

## Only single USB-UART chip CP2103 on board. So UART1 is routed out to J28 headers
## UART1 (Security Core UART1 or SMC core UART, default connect to CP2103 U250, Bank 74, LVCMOS18
## late may map to SOM_FPGA_GPIO for in-system monitor)
set_property -dict { PACKAGE_PIN R23 IOSTANDARD LVCMOS18 } [get_ports { IOC9 }]; #FPGA_UART_TX - Matcha UART1 TX
set_property -dict { PACKAGE_PIN T23 IOSTANDARD LVCMOS18 } [get_ports { IOC8 }]; #FPGA_UART_RX - Matcha UART1 RX
#set_property -dict { PACKAGE_PIN P22 IOSTANDARD LVCMOS18 } [get_ports { xx }]; #FPGA_UART_CTS - not used in Matcha
#set_property -dict { PACKAGE_PIN R22 IOSTANDARD LVCMOS18 } [get_ports { xx }]; #FPGA_UART_RTS - not used in Matcha

## Configuration options, can be used for all designs
set_property CONFIG_VOLTAGE 1.8 [current_design]
## Different from 7 Series or UltraScale, no CFGBVS pin in UltraScal+ device,
## Became RSVGND pin and need to be connected to GND (as Nexus schematic pin AB11)
#set_property CFGBVS GND [current_design]
