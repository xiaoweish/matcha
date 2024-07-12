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


#ifndef MATCHA_HW_TOP_SENCHA_SW_AUTOGEN_TOP_SENCHA_H_
#define MATCHA_HW_TOP_SENCHA_SW_AUTOGEN_TOP_SENCHA_H_

/**
 * @file
 * @brief Top-specific Definitions
 *
 * This file contains preprocessor and type definitions for use within the
 * device C/C++ codebase.
 *
 * These definitions are for information that depends on the top-specific chip
 * configuration, which includes:
 * - Device Memory Information (for Peripherals and Memory)
 * - PLIC Interrupt ID Names and Source Mappings
 * - Alert ID Names and Source Mappings
 * - Pinmux Pin/Select Names
 * - Power Manager Wakeups
 */

#ifdef __cplusplus
extern "C" {
#endif

/**
 * Peripheral base address for uart0 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_UART0_BASE_ADDR 0x40000000u

/**
 * Peripheral size for uart0 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_UART0_BASE_ADDR and
 * `TOP_SENCHA_UART0_BASE_ADDR + TOP_SENCHA_UART0_SIZE_BYTES`.
 */
#define TOP_SENCHA_UART0_SIZE_BYTES 0x40u

/**
 * Peripheral base address for uart1 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_UART1_BASE_ADDR 0x40010000u

/**
 * Peripheral size for uart1 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_UART1_BASE_ADDR and
 * `TOP_SENCHA_UART1_BASE_ADDR + TOP_SENCHA_UART1_SIZE_BYTES`.
 */
#define TOP_SENCHA_UART1_SIZE_BYTES 0x40u

/**
 * Peripheral base address for uart2 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_UART2_BASE_ADDR 0x40020000u

/**
 * Peripheral size for uart2 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_UART2_BASE_ADDR and
 * `TOP_SENCHA_UART2_BASE_ADDR + TOP_SENCHA_UART2_SIZE_BYTES`.
 */
#define TOP_SENCHA_UART2_SIZE_BYTES 0x40u

/**
 * Peripheral base address for uart3 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_UART3_BASE_ADDR 0x40030000u

/**
 * Peripheral size for uart3 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_UART3_BASE_ADDR and
 * `TOP_SENCHA_UART3_BASE_ADDR + TOP_SENCHA_UART3_SIZE_BYTES`.
 */
#define TOP_SENCHA_UART3_SIZE_BYTES 0x40u

/**
 * Peripheral base address for gpio in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_GPIO_BASE_ADDR 0x40040000u

/**
 * Peripheral size for gpio in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_GPIO_BASE_ADDR and
 * `TOP_SENCHA_GPIO_BASE_ADDR + TOP_SENCHA_GPIO_SIZE_BYTES`.
 */
#define TOP_SENCHA_GPIO_SIZE_BYTES 0x40u

/**
 * Peripheral base address for spi_device in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SPI_DEVICE_BASE_ADDR 0x40050000u

/**
 * Peripheral size for spi_device in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SPI_DEVICE_BASE_ADDR and
 * `TOP_SENCHA_SPI_DEVICE_BASE_ADDR + TOP_SENCHA_SPI_DEVICE_SIZE_BYTES`.
 */
#define TOP_SENCHA_SPI_DEVICE_SIZE_BYTES 0x2000u

/**
 * Peripheral base address for i2c0 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_I2C0_BASE_ADDR 0x40080000u

/**
 * Peripheral size for i2c0 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_I2C0_BASE_ADDR and
 * `TOP_SENCHA_I2C0_BASE_ADDR + TOP_SENCHA_I2C0_SIZE_BYTES`.
 */
#define TOP_SENCHA_I2C0_SIZE_BYTES 0x80u

/**
 * Peripheral base address for i2c1 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_I2C1_BASE_ADDR 0x40090000u

/**
 * Peripheral size for i2c1 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_I2C1_BASE_ADDR and
 * `TOP_SENCHA_I2C1_BASE_ADDR + TOP_SENCHA_I2C1_SIZE_BYTES`.
 */
#define TOP_SENCHA_I2C1_SIZE_BYTES 0x80u

/**
 * Peripheral base address for i2c2 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_I2C2_BASE_ADDR 0x400A0000u

/**
 * Peripheral size for i2c2 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_I2C2_BASE_ADDR and
 * `TOP_SENCHA_I2C2_BASE_ADDR + TOP_SENCHA_I2C2_SIZE_BYTES`.
 */
#define TOP_SENCHA_I2C2_SIZE_BYTES 0x80u

/**
 * Peripheral base address for pattgen in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_PATTGEN_BASE_ADDR 0x400E0000u

/**
 * Peripheral size for pattgen in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_PATTGEN_BASE_ADDR and
 * `TOP_SENCHA_PATTGEN_BASE_ADDR + TOP_SENCHA_PATTGEN_SIZE_BYTES`.
 */
#define TOP_SENCHA_PATTGEN_SIZE_BYTES 0x40u

/**
 * Peripheral base address for rv_timer in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_TIMER_BASE_ADDR 0x40100000u

/**
 * Peripheral size for rv_timer in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_TIMER_BASE_ADDR and
 * `TOP_SENCHA_RV_TIMER_BASE_ADDR + TOP_SENCHA_RV_TIMER_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_TIMER_SIZE_BYTES 0x200u

/**
 * Peripheral base address for core device on otp_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_OTP_CTRL_CORE_BASE_ADDR 0x40130000u

/**
 * Peripheral size for core device on otp_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_OTP_CTRL_CORE_BASE_ADDR and
 * `TOP_SENCHA_OTP_CTRL_CORE_BASE_ADDR + TOP_SENCHA_OTP_CTRL_CORE_SIZE_BYTES`.
 */
#define TOP_SENCHA_OTP_CTRL_CORE_SIZE_BYTES 0x2000u

/**
 * Peripheral base address for prim device on otp_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_OTP_CTRL_PRIM_BASE_ADDR 0x40132000u

/**
 * Peripheral size for prim device on otp_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_OTP_CTRL_PRIM_BASE_ADDR and
 * `TOP_SENCHA_OTP_CTRL_PRIM_BASE_ADDR + TOP_SENCHA_OTP_CTRL_PRIM_SIZE_BYTES`.
 */
#define TOP_SENCHA_OTP_CTRL_PRIM_SIZE_BYTES 0x20u

/**
 * Peripheral base address for lc_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_LC_CTRL_BASE_ADDR 0x40140000u

/**
 * Peripheral size for lc_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_LC_CTRL_BASE_ADDR and
 * `TOP_SENCHA_LC_CTRL_BASE_ADDR + TOP_SENCHA_LC_CTRL_SIZE_BYTES`.
 */
#define TOP_SENCHA_LC_CTRL_SIZE_BYTES 0x100u

/**
 * Peripheral base address for alert_handler in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ALERT_HANDLER_BASE_ADDR 0x40150000u

/**
 * Peripheral size for alert_handler in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ALERT_HANDLER_BASE_ADDR and
 * `TOP_SENCHA_ALERT_HANDLER_BASE_ADDR + TOP_SENCHA_ALERT_HANDLER_SIZE_BYTES`.
 */
#define TOP_SENCHA_ALERT_HANDLER_SIZE_BYTES 0x800u

/**
 * Peripheral base address for spi_host0 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SPI_HOST0_BASE_ADDR 0x40300000u

/**
 * Peripheral size for spi_host0 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SPI_HOST0_BASE_ADDR and
 * `TOP_SENCHA_SPI_HOST0_BASE_ADDR + TOP_SENCHA_SPI_HOST0_SIZE_BYTES`.
 */
#define TOP_SENCHA_SPI_HOST0_SIZE_BYTES 0x40u

/**
 * Peripheral base address for spi_host1 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SPI_HOST1_BASE_ADDR 0x40310000u

/**
 * Peripheral size for spi_host1 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SPI_HOST1_BASE_ADDR and
 * `TOP_SENCHA_SPI_HOST1_BASE_ADDR + TOP_SENCHA_SPI_HOST1_SIZE_BYTES`.
 */
#define TOP_SENCHA_SPI_HOST1_SIZE_BYTES 0x40u

/**
 * Peripheral base address for usbdev in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_USBDEV_BASE_ADDR 0x40320000u

/**
 * Peripheral size for usbdev in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_USBDEV_BASE_ADDR and
 * `TOP_SENCHA_USBDEV_BASE_ADDR + TOP_SENCHA_USBDEV_SIZE_BYTES`.
 */
#define TOP_SENCHA_USBDEV_SIZE_BYTES 0x1000u

/**
 * Peripheral base address for pwrmgr_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_PWRMGR_AON_BASE_ADDR 0x40400000u

/**
 * Peripheral size for pwrmgr_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_PWRMGR_AON_BASE_ADDR and
 * `TOP_SENCHA_PWRMGR_AON_BASE_ADDR + TOP_SENCHA_PWRMGR_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_PWRMGR_AON_SIZE_BYTES 0x80u

/**
 * Peripheral base address for rstmgr_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RSTMGR_AON_BASE_ADDR 0x40410000u

/**
 * Peripheral size for rstmgr_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RSTMGR_AON_BASE_ADDR and
 * `TOP_SENCHA_RSTMGR_AON_BASE_ADDR + TOP_SENCHA_RSTMGR_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_RSTMGR_AON_SIZE_BYTES 0x100u

/**
 * Peripheral base address for clkmgr_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_CLKMGR_AON_BASE_ADDR 0x40420000u

/**
 * Peripheral size for clkmgr_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_CLKMGR_AON_BASE_ADDR and
 * `TOP_SENCHA_CLKMGR_AON_BASE_ADDR + TOP_SENCHA_CLKMGR_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_CLKMGR_AON_SIZE_BYTES 0x80u

/**
 * Peripheral base address for sysrst_ctrl_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SYSRST_CTRL_AON_BASE_ADDR 0x40430000u

/**
 * Peripheral size for sysrst_ctrl_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SYSRST_CTRL_AON_BASE_ADDR and
 * `TOP_SENCHA_SYSRST_CTRL_AON_BASE_ADDR + TOP_SENCHA_SYSRST_CTRL_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_SYSRST_CTRL_AON_SIZE_BYTES 0x100u

/**
 * Peripheral base address for adc_ctrl_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ADC_CTRL_AON_BASE_ADDR 0x40440000u

/**
 * Peripheral size for adc_ctrl_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ADC_CTRL_AON_BASE_ADDR and
 * `TOP_SENCHA_ADC_CTRL_AON_BASE_ADDR + TOP_SENCHA_ADC_CTRL_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_ADC_CTRL_AON_SIZE_BYTES 0x80u

/**
 * Peripheral base address for pwm_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_PWM_AON_BASE_ADDR 0x40450000u

/**
 * Peripheral size for pwm_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_PWM_AON_BASE_ADDR and
 * `TOP_SENCHA_PWM_AON_BASE_ADDR + TOP_SENCHA_PWM_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_PWM_AON_SIZE_BYTES 0x80u

/**
 * Peripheral base address for pinmux_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_PINMUX_AON_BASE_ADDR 0x40460000u

/**
 * Peripheral size for pinmux_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_PINMUX_AON_BASE_ADDR and
 * `TOP_SENCHA_PINMUX_AON_BASE_ADDR + TOP_SENCHA_PINMUX_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_PINMUX_AON_SIZE_BYTES 0x1000u

/**
 * Peripheral base address for aon_timer_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_AON_TIMER_AON_BASE_ADDR 0x40470000u

/**
 * Peripheral size for aon_timer_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_AON_TIMER_AON_BASE_ADDR and
 * `TOP_SENCHA_AON_TIMER_AON_BASE_ADDR + TOP_SENCHA_AON_TIMER_AON_SIZE_BYTES`.
 */
#define TOP_SENCHA_AON_TIMER_AON_SIZE_BYTES 0x40u

/**
 * Peripheral base address for ast in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_AST_BASE_ADDR 0x40480000u

/**
 * Peripheral size for ast in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_AST_BASE_ADDR and
 * `TOP_SENCHA_AST_BASE_ADDR + TOP_SENCHA_AST_SIZE_BYTES`.
 */
#define TOP_SENCHA_AST_SIZE_BYTES 0x400u

/**
 * Peripheral base address for sensor_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SENSOR_CTRL_BASE_ADDR 0x40490000u

/**
 * Peripheral size for sensor_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SENSOR_CTRL_BASE_ADDR and
 * `TOP_SENCHA_SENSOR_CTRL_BASE_ADDR + TOP_SENCHA_SENSOR_CTRL_SIZE_BYTES`.
 */
#define TOP_SENCHA_SENSOR_CTRL_SIZE_BYTES 0x40u

/**
 * Peripheral base address for regs device on sram_ctrl_ret_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SRAM_CTRL_RET_AON_REGS_BASE_ADDR 0x40500000u

/**
 * Peripheral size for regs device on sram_ctrl_ret_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SRAM_CTRL_RET_AON_REGS_BASE_ADDR and
 * `TOP_SENCHA_SRAM_CTRL_RET_AON_REGS_BASE_ADDR + TOP_SENCHA_SRAM_CTRL_RET_AON_REGS_SIZE_BYTES`.
 */
#define TOP_SENCHA_SRAM_CTRL_RET_AON_REGS_SIZE_BYTES 0x20u

/**
 * Peripheral base address for ram device on sram_ctrl_ret_aon in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SRAM_CTRL_RET_AON_RAM_BASE_ADDR 0x40600000u

/**
 * Peripheral size for ram device on sram_ctrl_ret_aon in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SRAM_CTRL_RET_AON_RAM_BASE_ADDR and
 * `TOP_SENCHA_SRAM_CTRL_RET_AON_RAM_BASE_ADDR + TOP_SENCHA_SRAM_CTRL_RET_AON_RAM_SIZE_BYTES`.
 */
#define TOP_SENCHA_SRAM_CTRL_RET_AON_RAM_SIZE_BYTES 0x1000u

/**
 * Peripheral base address for core device on flash_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_FLASH_CTRL_CORE_BASE_ADDR 0x41000000u

/**
 * Peripheral size for core device on flash_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_FLASH_CTRL_CORE_BASE_ADDR and
 * `TOP_SENCHA_FLASH_CTRL_CORE_BASE_ADDR + TOP_SENCHA_FLASH_CTRL_CORE_SIZE_BYTES`.
 */
#define TOP_SENCHA_FLASH_CTRL_CORE_SIZE_BYTES 0x200u

/**
 * Peripheral base address for prim device on flash_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_FLASH_CTRL_PRIM_BASE_ADDR 0x41008000u

/**
 * Peripheral size for prim device on flash_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_FLASH_CTRL_PRIM_BASE_ADDR and
 * `TOP_SENCHA_FLASH_CTRL_PRIM_BASE_ADDR + TOP_SENCHA_FLASH_CTRL_PRIM_SIZE_BYTES`.
 */
#define TOP_SENCHA_FLASH_CTRL_PRIM_SIZE_BYTES 0x80u

/**
 * Peripheral base address for mem device on flash_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_FLASH_CTRL_MEM_BASE_ADDR 0x20000000u

/**
 * Peripheral size for mem device on flash_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_FLASH_CTRL_MEM_BASE_ADDR and
 * `TOP_SENCHA_FLASH_CTRL_MEM_BASE_ADDR + TOP_SENCHA_FLASH_CTRL_MEM_SIZE_BYTES`.
 */
#define TOP_SENCHA_FLASH_CTRL_MEM_SIZE_BYTES 0x100000u

/**
 * Peripheral base address for regs device on rv_dm in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_DM_REGS_BASE_ADDR 0x6000u

/**
 * Peripheral size for regs device on rv_dm in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_DM_REGS_BASE_ADDR and
 * `TOP_SENCHA_RV_DM_REGS_BASE_ADDR + TOP_SENCHA_RV_DM_REGS_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_DM_REGS_SIZE_BYTES 0x4u

/**
 * Peripheral base address for mem device on rv_dm in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_DM_MEM_BASE_ADDR 0x4000u

/**
 * Peripheral size for mem device on rv_dm in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_DM_MEM_BASE_ADDR and
 * `TOP_SENCHA_RV_DM_MEM_BASE_ADDR + TOP_SENCHA_RV_DM_MEM_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_DM_MEM_SIZE_BYTES 0x1000u

/**
 * Peripheral base address for rv_plic in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_PLIC_BASE_ADDR 0x48000000u

/**
 * Peripheral size for rv_plic in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_PLIC_BASE_ADDR and
 * `TOP_SENCHA_RV_PLIC_BASE_ADDR + TOP_SENCHA_RV_PLIC_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_PLIC_SIZE_BYTES 0x8000000u

/**
 * Peripheral base address for aes in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_AES_BASE_ADDR 0x41100000u

/**
 * Peripheral size for aes in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_AES_BASE_ADDR and
 * `TOP_SENCHA_AES_BASE_ADDR + TOP_SENCHA_AES_SIZE_BYTES`.
 */
#define TOP_SENCHA_AES_SIZE_BYTES 0x100u

/**
 * Peripheral base address for hmac in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_HMAC_BASE_ADDR 0x41110000u

/**
 * Peripheral size for hmac in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_HMAC_BASE_ADDR and
 * `TOP_SENCHA_HMAC_BASE_ADDR + TOP_SENCHA_HMAC_SIZE_BYTES`.
 */
#define TOP_SENCHA_HMAC_SIZE_BYTES 0x1000u

/**
 * Peripheral base address for kmac in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_KMAC_BASE_ADDR 0x41120000u

/**
 * Peripheral size for kmac in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_KMAC_BASE_ADDR and
 * `TOP_SENCHA_KMAC_BASE_ADDR + TOP_SENCHA_KMAC_SIZE_BYTES`.
 */
#define TOP_SENCHA_KMAC_SIZE_BYTES 0x1000u

/**
 * Peripheral base address for otbn in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_OTBN_BASE_ADDR 0x41130000u

/**
 * Peripheral size for otbn in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_OTBN_BASE_ADDR and
 * `TOP_SENCHA_OTBN_BASE_ADDR + TOP_SENCHA_OTBN_SIZE_BYTES`.
 */
#define TOP_SENCHA_OTBN_SIZE_BYTES 0x10000u

/**
 * Peripheral base address for keymgr in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_KEYMGR_BASE_ADDR 0x41140000u

/**
 * Peripheral size for keymgr in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_KEYMGR_BASE_ADDR and
 * `TOP_SENCHA_KEYMGR_BASE_ADDR + TOP_SENCHA_KEYMGR_SIZE_BYTES`.
 */
#define TOP_SENCHA_KEYMGR_SIZE_BYTES 0x100u

/**
 * Peripheral base address for csrng in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_CSRNG_BASE_ADDR 0x41150000u

/**
 * Peripheral size for csrng in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_CSRNG_BASE_ADDR and
 * `TOP_SENCHA_CSRNG_BASE_ADDR + TOP_SENCHA_CSRNG_SIZE_BYTES`.
 */
#define TOP_SENCHA_CSRNG_SIZE_BYTES 0x80u

/**
 * Peripheral base address for entropy_src in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ENTROPY_SRC_BASE_ADDR 0x41160000u

/**
 * Peripheral size for entropy_src in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ENTROPY_SRC_BASE_ADDR and
 * `TOP_SENCHA_ENTROPY_SRC_BASE_ADDR + TOP_SENCHA_ENTROPY_SRC_SIZE_BYTES`.
 */
#define TOP_SENCHA_ENTROPY_SRC_SIZE_BYTES 0x100u

/**
 * Peripheral base address for edn0 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_EDN0_BASE_ADDR 0x41170000u

/**
 * Peripheral size for edn0 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_EDN0_BASE_ADDR and
 * `TOP_SENCHA_EDN0_BASE_ADDR + TOP_SENCHA_EDN0_SIZE_BYTES`.
 */
#define TOP_SENCHA_EDN0_SIZE_BYTES 0x80u

/**
 * Peripheral base address for edn1 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_EDN1_BASE_ADDR 0x41180000u

/**
 * Peripheral size for edn1 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_EDN1_BASE_ADDR and
 * `TOP_SENCHA_EDN1_BASE_ADDR + TOP_SENCHA_EDN1_SIZE_BYTES`.
 */
#define TOP_SENCHA_EDN1_SIZE_BYTES 0x80u

/**
 * Peripheral base address for regs device on sram_ctrl_main in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SRAM_CTRL_MAIN_REGS_BASE_ADDR 0x411C0000u

/**
 * Peripheral size for regs device on sram_ctrl_main in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SRAM_CTRL_MAIN_REGS_BASE_ADDR and
 * `TOP_SENCHA_SRAM_CTRL_MAIN_REGS_BASE_ADDR + TOP_SENCHA_SRAM_CTRL_MAIN_REGS_SIZE_BYTES`.
 */
#define TOP_SENCHA_SRAM_CTRL_MAIN_REGS_SIZE_BYTES 0x20u

/**
 * Peripheral base address for ram device on sram_ctrl_main in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SRAM_CTRL_MAIN_RAM_BASE_ADDR 0x10000000u

/**
 * Peripheral size for ram device on sram_ctrl_main in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SRAM_CTRL_MAIN_RAM_BASE_ADDR and
 * `TOP_SENCHA_SRAM_CTRL_MAIN_RAM_BASE_ADDR + TOP_SENCHA_SRAM_CTRL_MAIN_RAM_SIZE_BYTES`.
 */
#define TOP_SENCHA_SRAM_CTRL_MAIN_RAM_SIZE_BYTES 0x20000u

/**
 * Peripheral base address for regs device on rom_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ROM_CTRL_REGS_BASE_ADDR 0x411E0000u

/**
 * Peripheral size for regs device on rom_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ROM_CTRL_REGS_BASE_ADDR and
 * `TOP_SENCHA_ROM_CTRL_REGS_BASE_ADDR + TOP_SENCHA_ROM_CTRL_REGS_SIZE_BYTES`.
 */
#define TOP_SENCHA_ROM_CTRL_REGS_SIZE_BYTES 0x80u

/**
 * Peripheral base address for rom device on rom_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ROM_CTRL_ROM_BASE_ADDR 0x8000u

/**
 * Peripheral size for rom device on rom_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ROM_CTRL_ROM_BASE_ADDR and
 * `TOP_SENCHA_ROM_CTRL_ROM_BASE_ADDR + TOP_SENCHA_ROM_CTRL_ROM_SIZE_BYTES`.
 */
#define TOP_SENCHA_ROM_CTRL_ROM_SIZE_BYTES 0x8000u

/**
 * Peripheral base address for cfg device on rv_core_ibex_sec in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_CORE_IBEX_SEC_CFG_BASE_ADDR 0x411F0000u

/**
 * Peripheral size for cfg device on rv_core_ibex_sec in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_CORE_IBEX_SEC_CFG_BASE_ADDR and
 * `TOP_SENCHA_RV_CORE_IBEX_SEC_CFG_BASE_ADDR + TOP_SENCHA_RV_CORE_IBEX_SEC_CFG_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_CORE_IBEX_SEC_CFG_SIZE_BYTES 0x100u

/**
 * Peripheral base address for dma0 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_DMA0_BASE_ADDR 0x40200000u

/**
 * Peripheral size for dma0 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_DMA0_BASE_ADDR and
 * `TOP_SENCHA_DMA0_BASE_ADDR + TOP_SENCHA_DMA0_SIZE_BYTES`.
 */
#define TOP_SENCHA_DMA0_SIZE_BYTES 0x40u

/**
 * Peripheral base address for smc_uart in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SMC_UART_BASE_ADDR 0x54000000u

/**
 * Peripheral size for smc_uart in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SMC_UART_BASE_ADDR and
 * `TOP_SENCHA_SMC_UART_BASE_ADDR + TOP_SENCHA_SMC_UART_SIZE_BYTES`.
 */
#define TOP_SENCHA_SMC_UART_SIZE_BYTES 0x40u

/**
 * Peripheral base address for rv_timer_smc in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_TIMER_SMC_BASE_ADDR 0x54010000u

/**
 * Peripheral size for rv_timer_smc in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_TIMER_SMC_BASE_ADDR and
 * `TOP_SENCHA_RV_TIMER_SMC_BASE_ADDR + TOP_SENCHA_RV_TIMER_SMC_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_TIMER_SMC_SIZE_BYTES 0x200u

/**
 * Peripheral base address for smc_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SMC_CTRL_BASE_ADDR 0x54020000u

/**
 * Peripheral size for smc_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SMC_CTRL_BASE_ADDR and
 * `TOP_SENCHA_SMC_CTRL_BASE_ADDR + TOP_SENCHA_SMC_CTRL_SIZE_BYTES`.
 */
#define TOP_SENCHA_SMC_CTRL_SIZE_BYTES 0x8u

/**
 * Peripheral base address for cam_i2c in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_CAM_I2C_BASE_ADDR 0x54040000u

/**
 * Peripheral size for cam_i2c in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_CAM_I2C_BASE_ADDR and
 * `TOP_SENCHA_CAM_I2C_BASE_ADDR + TOP_SENCHA_CAM_I2C_SIZE_BYTES`.
 */
#define TOP_SENCHA_CAM_I2C_SIZE_BYTES 0x80u

/**
 * Peripheral base address for cam_ctrl in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_CAM_CTRL_BASE_ADDR 0x54050000u

/**
 * Peripheral size for cam_ctrl in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_CAM_CTRL_BASE_ADDR and
 * `TOP_SENCHA_CAM_CTRL_BASE_ADDR + TOP_SENCHA_CAM_CTRL_SIZE_BYTES`.
 */
#define TOP_SENCHA_CAM_CTRL_SIZE_BYTES 0x10u

/**
 * Peripheral base address for isp_wrapper in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ISP_WRAPPER_BASE_ADDR 0x54060000u

/**
 * Peripheral size for isp_wrapper in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ISP_WRAPPER_BASE_ADDR and
 * `TOP_SENCHA_ISP_WRAPPER_BASE_ADDR + TOP_SENCHA_ISP_WRAPPER_SIZE_BYTES`.
 */
#define TOP_SENCHA_ISP_WRAPPER_SIZE_BYTES 0x2000u

/**
 * Peripheral base address for dma_smc in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_DMA_SMC_BASE_ADDR 0x54070000u

/**
 * Peripheral size for dma_smc in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_DMA_SMC_BASE_ADDR and
 * `TOP_SENCHA_DMA_SMC_BASE_ADDR + TOP_SENCHA_DMA_SMC_SIZE_BYTES`.
 */
#define TOP_SENCHA_DMA_SMC_SIZE_BYTES 0x40u

/**
 * Peripheral base address for rv_plic_smc in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_PLIC_SMC_BASE_ADDR 0x60000000u

/**
 * Peripheral size for rv_plic_smc in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_PLIC_SMC_BASE_ADDR and
 * `TOP_SENCHA_RV_PLIC_SMC_BASE_ADDR + TOP_SENCHA_RV_PLIC_SMC_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_PLIC_SMC_SIZE_BYTES 0x8000000u

/**
 * Peripheral base address for tlul_mailbox_sec in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_TLUL_MAILBOX_SEC_BASE_ADDR 0x40800000u

/**
 * Peripheral size for tlul_mailbox_sec in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_TLUL_MAILBOX_SEC_BASE_ADDR and
 * `TOP_SENCHA_TLUL_MAILBOX_SEC_BASE_ADDR + TOP_SENCHA_TLUL_MAILBOX_SEC_SIZE_BYTES`.
 */
#define TOP_SENCHA_TLUL_MAILBOX_SEC_SIZE_BYTES 0x40u

/**
 * Peripheral base address for tlul_mailbox_smc in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_TLUL_MAILBOX_SMC_BASE_ADDR 0x540F1000u

/**
 * Peripheral size for tlul_mailbox_smc in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_TLUL_MAILBOX_SMC_BASE_ADDR and
 * `TOP_SENCHA_TLUL_MAILBOX_SMC_BASE_ADDR + TOP_SENCHA_TLUL_MAILBOX_SMC_SIZE_BYTES`.
 */
#define TOP_SENCHA_TLUL_MAILBOX_SMC_SIZE_BYTES 0x40u

/**
 * Peripheral base address for core device on ml_top in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ML_TOP_CORE_BASE_ADDR 0x5C000000u

/**
 * Peripheral size for core device on ml_top in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ML_TOP_CORE_BASE_ADDR and
 * `TOP_SENCHA_ML_TOP_CORE_BASE_ADDR + TOP_SENCHA_ML_TOP_CORE_SIZE_BYTES`.
 */
#define TOP_SENCHA_ML_TOP_CORE_SIZE_BYTES 0x40u

/**
 * Peripheral base address for dmem device on ml_top in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_ML_TOP_DMEM_BASE_ADDR 0x5A000000u

/**
 * Peripheral size for dmem device on ml_top in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_ML_TOP_DMEM_BASE_ADDR and
 * `TOP_SENCHA_ML_TOP_DMEM_BASE_ADDR + TOP_SENCHA_ML_TOP_DMEM_SIZE_BYTES`.
 */
#define TOP_SENCHA_ML_TOP_DMEM_SIZE_BYTES 0x400000u

/**
 * Peripheral base address for spi_host2 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_SPI_HOST2_BASE_ADDR 0x54090000u

/**
 * Peripheral size for spi_host2 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_SPI_HOST2_BASE_ADDR and
 * `TOP_SENCHA_SPI_HOST2_BASE_ADDR + TOP_SENCHA_SPI_HOST2_SIZE_BYTES`.
 */
#define TOP_SENCHA_SPI_HOST2_SIZE_BYTES 0x40u

/**
 * Peripheral base address for rv_timer_smc2 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_TIMER_SMC2_BASE_ADDR 0x54011000u

/**
 * Peripheral size for rv_timer_smc2 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_TIMER_SMC2_BASE_ADDR and
 * `TOP_SENCHA_RV_TIMER_SMC2_BASE_ADDR + TOP_SENCHA_RV_TIMER_SMC2_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_TIMER_SMC2_SIZE_BYTES 0x200u

/**
 * Peripheral base address for i2s0 in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_I2S0_BASE_ADDR 0x54100000u

/**
 * Peripheral size for i2s0 in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_I2S0_BASE_ADDR and
 * `TOP_SENCHA_I2S0_BASE_ADDR + TOP_SENCHA_I2S0_SIZE_BYTES`.
 */
#define TOP_SENCHA_I2S0_SIZE_BYTES 0x40u

/**
 * Peripheral base address for cfg device on rv_core_ibex_smc in top sencha.
 *
 * This should be used with #mmio_region_from_addr to access the memory-mapped
 * registers associated with the peripheral (usually via a DIF).
 */
#define TOP_SENCHA_RV_CORE_IBEX_SMC_CFG_BASE_ADDR 0x54030000u

/**
 * Peripheral size for cfg device on rv_core_ibex_smc in top sencha.
 *
 * This is the size (in bytes) of the peripheral's reserved memory area. All
 * memory-mapped registers associated with this peripheral should have an
 * address between #TOP_SENCHA_RV_CORE_IBEX_SMC_CFG_BASE_ADDR and
 * `TOP_SENCHA_RV_CORE_IBEX_SMC_CFG_BASE_ADDR + TOP_SENCHA_RV_CORE_IBEX_SMC_CFG_SIZE_BYTES`.
 */
#define TOP_SENCHA_RV_CORE_IBEX_SMC_CFG_SIZE_BYTES 0x100u


/**
 * Memory base address for ram_smc in top sencha.
 */
#define TOP_SENCHA_RAM_SMC_BASE_ADDR 0x50000000u

/**
 * Memory size for ram_smc in top sencha.
 */
#define TOP_SENCHA_RAM_SMC_SIZE_BYTES 0x400000u

/**
 * Memory base address for ram_ret_aon in top sencha.
 */
#define TOP_SENCHA_RAM_RET_AON_BASE_ADDR 0x40600000u

/**
 * Memory size for ram_ret_aon in top sencha.
 */
#define TOP_SENCHA_RAM_RET_AON_SIZE_BYTES 0x1000u

/**
 * Memory base address for eflash in top sencha.
 */
#define TOP_SENCHA_EFLASH_BASE_ADDR 0x20000000u

/**
 * Memory size for eflash in top sencha.
 */
#define TOP_SENCHA_EFLASH_SIZE_BYTES 0x100000u

/**
 * Memory base address for ram_main in top sencha.
 */
#define TOP_SENCHA_RAM_MAIN_BASE_ADDR 0x10000000u

/**
 * Memory size for ram_main in top sencha.
 */
#define TOP_SENCHA_RAM_MAIN_SIZE_BYTES 0x20000u

/**
 * Memory base address for rom in top sencha.
 */
#define TOP_SENCHA_ROM_BASE_ADDR 0x8000u

/**
 * Memory size for rom in top sencha.
 */
#define TOP_SENCHA_ROM_SIZE_BYTES 0x8000u

/**
 * Memory base address for ram_ml_dmem in top sencha.
 */
#define TOP_SENCHA_RAM_ML_DMEM_BASE_ADDR 0x5A000000u

/**
 * Memory size for ram_ml_dmem in top sencha.
 */
#define TOP_SENCHA_RAM_ML_DMEM_SIZE_BYTES 0x400000u


/**
 * PLIC Interrupt Source Peripheral.
 *
 * Enumeration used to determine which peripheral asserted the corresponding
 * interrupt.
 */
typedef enum top_sencha_plic_peripheral {
  kTopSenchaPlicPeripheralUnknown = 0, /**< Unknown Peripheral */
  kTopSenchaPlicPeripheralUart0 = 1, /**< uart0 */
  kTopSenchaPlicPeripheralUart1 = 2, /**< uart1 */
  kTopSenchaPlicPeripheralUart2 = 3, /**< uart2 */
  kTopSenchaPlicPeripheralUart3 = 4, /**< uart3 */
  kTopSenchaPlicPeripheralGpio = 5, /**< gpio */
  kTopSenchaPlicPeripheralSpiDevice = 6, /**< spi_device */
  kTopSenchaPlicPeripheralI2c0 = 7, /**< i2c0 */
  kTopSenchaPlicPeripheralI2c1 = 8, /**< i2c1 */
  kTopSenchaPlicPeripheralI2c2 = 9, /**< i2c2 */
  kTopSenchaPlicPeripheralPattgen = 10, /**< pattgen */
  kTopSenchaPlicPeripheralRvTimer = 11, /**< rv_timer */
  kTopSenchaPlicPeripheralOtpCtrl = 12, /**< otp_ctrl */
  kTopSenchaPlicPeripheralAlertHandler = 13, /**< alert_handler */
  kTopSenchaPlicPeripheralSpiHost0 = 14, /**< spi_host0 */
  kTopSenchaPlicPeripheralSpiHost1 = 15, /**< spi_host1 */
  kTopSenchaPlicPeripheralUsbdev = 16, /**< usbdev */
  kTopSenchaPlicPeripheralPwrmgrAon = 17, /**< pwrmgr_aon */
  kTopSenchaPlicPeripheralSysrstCtrlAon = 18, /**< sysrst_ctrl_aon */
  kTopSenchaPlicPeripheralAdcCtrlAon = 19, /**< adc_ctrl_aon */
  kTopSenchaPlicPeripheralAonTimerAon = 20, /**< aon_timer_aon */
  kTopSenchaPlicPeripheralSensorCtrl = 21, /**< sensor_ctrl */
  kTopSenchaPlicPeripheralFlashCtrl = 22, /**< flash_ctrl */
  kTopSenchaPlicPeripheralHmac = 23, /**< hmac */
  kTopSenchaPlicPeripheralKmac = 24, /**< kmac */
  kTopSenchaPlicPeripheralOtbn = 25, /**< otbn */
  kTopSenchaPlicPeripheralKeymgr = 26, /**< keymgr */
  kTopSenchaPlicPeripheralCsrng = 27, /**< csrng */
  kTopSenchaPlicPeripheralEntropySrc = 28, /**< entropy_src */
  kTopSenchaPlicPeripheralEdn0 = 29, /**< edn0 */
  kTopSenchaPlicPeripheralEdn1 = 30, /**< edn1 */
  kTopSenchaPlicPeripheralDma0 = 31, /**< dma0 */
  kTopSenchaPlicPeripheralTlulMailboxSec = 32, /**< tlul_mailbox_sec */
  kTopSenchaPlicPeripheralLast = 32, /**< \internal Final PLIC peripheral */
} top_sencha_plic_peripheral_t;

typedef enum top_sencha_plic_peripheral_smc {
  kTopSenchaPlicPeripheralUnknownSmc = 0, /**< Unknown Peripheral */
  kTopSenchaPlicPeripheralSmcUart = 1, /**< smc_uart */
  kTopSenchaPlicPeripheralRvTimerSmc = 2, /**< rv_timer_smc */
  kTopSenchaPlicPeripheralCamI2c = 3, /**< cam_i2c */
  kTopSenchaPlicPeripheralCamCtrl = 4, /**< cam_ctrl */
  kTopSenchaPlicPeripheralIspWrapper = 5, /**< isp_wrapper */
  kTopSenchaPlicPeripheralDmaSmc = 6, /**< dma_smc */
  kTopSenchaPlicPeripheralTlulMailboxSmc = 7, /**< tlul_mailbox_smc */
  kTopSenchaPlicPeripheralMlTop = 8, /**< ml_top */
  kTopSenchaPlicPeripheralSpiHost2 = 9, /**< spi_host2 */
  kTopSenchaPlicPeripheralRvTimerSmc2 = 10, /**< rv_timer_smc2 */
  kTopSenchaPlicPeripheralI2s0 = 11, /**< i2s0 */
  kTopSenchaPlicPeripheralLastSmc = 11, /**< \internal Final PLIC peripheral */
} top_sencha_plic_peripheral_smc_t;

/**
 * PLIC Interrupt Source.
 *
 * Enumeration of all PLIC interrupt sources. The interrupt sources belonging to
 * the same peripheral are guaranteed to be consecutive.
 */
typedef enum top_sencha_plic_irq_id {
  kTopSenchaPlicIrqIdNone = 0, /**< No Interrupt */
  kTopSenchaPlicIrqIdUart0TxWatermark = 1, /**< uart0_tx_watermark */
  kTopSenchaPlicIrqIdUart0RxWatermark = 2, /**< uart0_rx_watermark */
  kTopSenchaPlicIrqIdUart0TxEmpty = 3, /**< uart0_tx_empty */
  kTopSenchaPlicIrqIdUart0RxOverflow = 4, /**< uart0_rx_overflow */
  kTopSenchaPlicIrqIdUart0RxFrameErr = 5, /**< uart0_rx_frame_err */
  kTopSenchaPlicIrqIdUart0RxBreakErr = 6, /**< uart0_rx_break_err */
  kTopSenchaPlicIrqIdUart0RxTimeout = 7, /**< uart0_rx_timeout */
  kTopSenchaPlicIrqIdUart0RxParityErr = 8, /**< uart0_rx_parity_err */
  kTopSenchaPlicIrqIdUart1TxWatermark = 9, /**< uart1_tx_watermark */
  kTopSenchaPlicIrqIdUart1RxWatermark = 10, /**< uart1_rx_watermark */
  kTopSenchaPlicIrqIdUart1TxEmpty = 11, /**< uart1_tx_empty */
  kTopSenchaPlicIrqIdUart1RxOverflow = 12, /**< uart1_rx_overflow */
  kTopSenchaPlicIrqIdUart1RxFrameErr = 13, /**< uart1_rx_frame_err */
  kTopSenchaPlicIrqIdUart1RxBreakErr = 14, /**< uart1_rx_break_err */
  kTopSenchaPlicIrqIdUart1RxTimeout = 15, /**< uart1_rx_timeout */
  kTopSenchaPlicIrqIdUart1RxParityErr = 16, /**< uart1_rx_parity_err */
  kTopSenchaPlicIrqIdUart2TxWatermark = 17, /**< uart2_tx_watermark */
  kTopSenchaPlicIrqIdUart2RxWatermark = 18, /**< uart2_rx_watermark */
  kTopSenchaPlicIrqIdUart2TxEmpty = 19, /**< uart2_tx_empty */
  kTopSenchaPlicIrqIdUart2RxOverflow = 20, /**< uart2_rx_overflow */
  kTopSenchaPlicIrqIdUart2RxFrameErr = 21, /**< uart2_rx_frame_err */
  kTopSenchaPlicIrqIdUart2RxBreakErr = 22, /**< uart2_rx_break_err */
  kTopSenchaPlicIrqIdUart2RxTimeout = 23, /**< uart2_rx_timeout */
  kTopSenchaPlicIrqIdUart2RxParityErr = 24, /**< uart2_rx_parity_err */
  kTopSenchaPlicIrqIdUart3TxWatermark = 25, /**< uart3_tx_watermark */
  kTopSenchaPlicIrqIdUart3RxWatermark = 26, /**< uart3_rx_watermark */
  kTopSenchaPlicIrqIdUart3TxEmpty = 27, /**< uart3_tx_empty */
  kTopSenchaPlicIrqIdUart3RxOverflow = 28, /**< uart3_rx_overflow */
  kTopSenchaPlicIrqIdUart3RxFrameErr = 29, /**< uart3_rx_frame_err */
  kTopSenchaPlicIrqIdUart3RxBreakErr = 30, /**< uart3_rx_break_err */
  kTopSenchaPlicIrqIdUart3RxTimeout = 31, /**< uart3_rx_timeout */
  kTopSenchaPlicIrqIdUart3RxParityErr = 32, /**< uart3_rx_parity_err */
  kTopSenchaPlicIrqIdGpioGpio0 = 33, /**< gpio_gpio 0 */
  kTopSenchaPlicIrqIdGpioGpio1 = 34, /**< gpio_gpio 1 */
  kTopSenchaPlicIrqIdGpioGpio2 = 35, /**< gpio_gpio 2 */
  kTopSenchaPlicIrqIdGpioGpio3 = 36, /**< gpio_gpio 3 */
  kTopSenchaPlicIrqIdGpioGpio4 = 37, /**< gpio_gpio 4 */
  kTopSenchaPlicIrqIdGpioGpio5 = 38, /**< gpio_gpio 5 */
  kTopSenchaPlicIrqIdGpioGpio6 = 39, /**< gpio_gpio 6 */
  kTopSenchaPlicIrqIdGpioGpio7 = 40, /**< gpio_gpio 7 */
  kTopSenchaPlicIrqIdGpioGpio8 = 41, /**< gpio_gpio 8 */
  kTopSenchaPlicIrqIdGpioGpio9 = 42, /**< gpio_gpio 9 */
  kTopSenchaPlicIrqIdGpioGpio10 = 43, /**< gpio_gpio 10 */
  kTopSenchaPlicIrqIdGpioGpio11 = 44, /**< gpio_gpio 11 */
  kTopSenchaPlicIrqIdGpioGpio12 = 45, /**< gpio_gpio 12 */
  kTopSenchaPlicIrqIdGpioGpio13 = 46, /**< gpio_gpio 13 */
  kTopSenchaPlicIrqIdGpioGpio14 = 47, /**< gpio_gpio 14 */
  kTopSenchaPlicIrqIdGpioGpio15 = 48, /**< gpio_gpio 15 */
  kTopSenchaPlicIrqIdGpioGpio16 = 49, /**< gpio_gpio 16 */
  kTopSenchaPlicIrqIdGpioGpio17 = 50, /**< gpio_gpio 17 */
  kTopSenchaPlicIrqIdGpioGpio18 = 51, /**< gpio_gpio 18 */
  kTopSenchaPlicIrqIdGpioGpio19 = 52, /**< gpio_gpio 19 */
  kTopSenchaPlicIrqIdGpioGpio20 = 53, /**< gpio_gpio 20 */
  kTopSenchaPlicIrqIdGpioGpio21 = 54, /**< gpio_gpio 21 */
  kTopSenchaPlicIrqIdGpioGpio22 = 55, /**< gpio_gpio 22 */
  kTopSenchaPlicIrqIdGpioGpio23 = 56, /**< gpio_gpio 23 */
  kTopSenchaPlicIrqIdGpioGpio24 = 57, /**< gpio_gpio 24 */
  kTopSenchaPlicIrqIdGpioGpio25 = 58, /**< gpio_gpio 25 */
  kTopSenchaPlicIrqIdGpioGpio26 = 59, /**< gpio_gpio 26 */
  kTopSenchaPlicIrqIdGpioGpio27 = 60, /**< gpio_gpio 27 */
  kTopSenchaPlicIrqIdGpioGpio28 = 61, /**< gpio_gpio 28 */
  kTopSenchaPlicIrqIdGpioGpio29 = 62, /**< gpio_gpio 29 */
  kTopSenchaPlicIrqIdGpioGpio30 = 63, /**< gpio_gpio 30 */
  kTopSenchaPlicIrqIdGpioGpio31 = 64, /**< gpio_gpio 31 */
  kTopSenchaPlicIrqIdSpiDeviceGenericRxFull = 65, /**< spi_device_generic_rx_full */
  kTopSenchaPlicIrqIdSpiDeviceGenericRxWatermark = 66, /**< spi_device_generic_rx_watermark */
  kTopSenchaPlicIrqIdSpiDeviceGenericTxWatermark = 67, /**< spi_device_generic_tx_watermark */
  kTopSenchaPlicIrqIdSpiDeviceGenericRxError = 68, /**< spi_device_generic_rx_error */
  kTopSenchaPlicIrqIdSpiDeviceGenericRxOverflow = 69, /**< spi_device_generic_rx_overflow */
  kTopSenchaPlicIrqIdSpiDeviceGenericTxUnderflow = 70, /**< spi_device_generic_tx_underflow */
  kTopSenchaPlicIrqIdSpiDeviceUploadCmdfifoNotEmpty = 71, /**< spi_device_upload_cmdfifo_not_empty */
  kTopSenchaPlicIrqIdSpiDeviceUploadPayloadNotEmpty = 72, /**< spi_device_upload_payload_not_empty */
  kTopSenchaPlicIrqIdSpiDeviceUploadPayloadOverflow = 73, /**< spi_device_upload_payload_overflow */
  kTopSenchaPlicIrqIdSpiDeviceReadbufWatermark = 74, /**< spi_device_readbuf_watermark */
  kTopSenchaPlicIrqIdSpiDeviceReadbufFlip = 75, /**< spi_device_readbuf_flip */
  kTopSenchaPlicIrqIdSpiDeviceTpmHeaderNotEmpty = 76, /**< spi_device_tpm_header_not_empty */
  kTopSenchaPlicIrqIdI2c0FmtThreshold = 77, /**< i2c0_fmt_threshold */
  kTopSenchaPlicIrqIdI2c0RxThreshold = 78, /**< i2c0_rx_threshold */
  kTopSenchaPlicIrqIdI2c0FmtOverflow = 79, /**< i2c0_fmt_overflow */
  kTopSenchaPlicIrqIdI2c0RxOverflow = 80, /**< i2c0_rx_overflow */
  kTopSenchaPlicIrqIdI2c0Nak = 81, /**< i2c0_nak */
  kTopSenchaPlicIrqIdI2c0SclInterference = 82, /**< i2c0_scl_interference */
  kTopSenchaPlicIrqIdI2c0SdaInterference = 83, /**< i2c0_sda_interference */
  kTopSenchaPlicIrqIdI2c0StretchTimeout = 84, /**< i2c0_stretch_timeout */
  kTopSenchaPlicIrqIdI2c0SdaUnstable = 85, /**< i2c0_sda_unstable */
  kTopSenchaPlicIrqIdI2c0CmdComplete = 86, /**< i2c0_cmd_complete */
  kTopSenchaPlicIrqIdI2c0TxStretch = 87, /**< i2c0_tx_stretch */
  kTopSenchaPlicIrqIdI2c0TxOverflow = 88, /**< i2c0_tx_overflow */
  kTopSenchaPlicIrqIdI2c0AcqFull = 89, /**< i2c0_acq_full */
  kTopSenchaPlicIrqIdI2c0UnexpStop = 90, /**< i2c0_unexp_stop */
  kTopSenchaPlicIrqIdI2c0HostTimeout = 91, /**< i2c0_host_timeout */
  kTopSenchaPlicIrqIdI2c1FmtThreshold = 92, /**< i2c1_fmt_threshold */
  kTopSenchaPlicIrqIdI2c1RxThreshold = 93, /**< i2c1_rx_threshold */
  kTopSenchaPlicIrqIdI2c1FmtOverflow = 94, /**< i2c1_fmt_overflow */
  kTopSenchaPlicIrqIdI2c1RxOverflow = 95, /**< i2c1_rx_overflow */
  kTopSenchaPlicIrqIdI2c1Nak = 96, /**< i2c1_nak */
  kTopSenchaPlicIrqIdI2c1SclInterference = 97, /**< i2c1_scl_interference */
  kTopSenchaPlicIrqIdI2c1SdaInterference = 98, /**< i2c1_sda_interference */
  kTopSenchaPlicIrqIdI2c1StretchTimeout = 99, /**< i2c1_stretch_timeout */
  kTopSenchaPlicIrqIdI2c1SdaUnstable = 100, /**< i2c1_sda_unstable */
  kTopSenchaPlicIrqIdI2c1CmdComplete = 101, /**< i2c1_cmd_complete */
  kTopSenchaPlicIrqIdI2c1TxStretch = 102, /**< i2c1_tx_stretch */
  kTopSenchaPlicIrqIdI2c1TxOverflow = 103, /**< i2c1_tx_overflow */
  kTopSenchaPlicIrqIdI2c1AcqFull = 104, /**< i2c1_acq_full */
  kTopSenchaPlicIrqIdI2c1UnexpStop = 105, /**< i2c1_unexp_stop */
  kTopSenchaPlicIrqIdI2c1HostTimeout = 106, /**< i2c1_host_timeout */
  kTopSenchaPlicIrqIdI2c2FmtThreshold = 107, /**< i2c2_fmt_threshold */
  kTopSenchaPlicIrqIdI2c2RxThreshold = 108, /**< i2c2_rx_threshold */
  kTopSenchaPlicIrqIdI2c2FmtOverflow = 109, /**< i2c2_fmt_overflow */
  kTopSenchaPlicIrqIdI2c2RxOverflow = 110, /**< i2c2_rx_overflow */
  kTopSenchaPlicIrqIdI2c2Nak = 111, /**< i2c2_nak */
  kTopSenchaPlicIrqIdI2c2SclInterference = 112, /**< i2c2_scl_interference */
  kTopSenchaPlicIrqIdI2c2SdaInterference = 113, /**< i2c2_sda_interference */
  kTopSenchaPlicIrqIdI2c2StretchTimeout = 114, /**< i2c2_stretch_timeout */
  kTopSenchaPlicIrqIdI2c2SdaUnstable = 115, /**< i2c2_sda_unstable */
  kTopSenchaPlicIrqIdI2c2CmdComplete = 116, /**< i2c2_cmd_complete */
  kTopSenchaPlicIrqIdI2c2TxStretch = 117, /**< i2c2_tx_stretch */
  kTopSenchaPlicIrqIdI2c2TxOverflow = 118, /**< i2c2_tx_overflow */
  kTopSenchaPlicIrqIdI2c2AcqFull = 119, /**< i2c2_acq_full */
  kTopSenchaPlicIrqIdI2c2UnexpStop = 120, /**< i2c2_unexp_stop */
  kTopSenchaPlicIrqIdI2c2HostTimeout = 121, /**< i2c2_host_timeout */
  kTopSenchaPlicIrqIdPattgenDoneCh0 = 122, /**< pattgen_done_ch0 */
  kTopSenchaPlicIrqIdPattgenDoneCh1 = 123, /**< pattgen_done_ch1 */
  kTopSenchaPlicIrqIdRvTimerTimerExpiredHart0Timer0 = 124, /**< rv_timer_timer_expired_hart0_timer0 */
  kTopSenchaPlicIrqIdOtpCtrlOtpOperationDone = 125, /**< otp_ctrl_otp_operation_done */
  kTopSenchaPlicIrqIdOtpCtrlOtpError = 126, /**< otp_ctrl_otp_error */
  kTopSenchaPlicIrqIdAlertHandlerClassa = 127, /**< alert_handler_classa */
  kTopSenchaPlicIrqIdAlertHandlerClassb = 128, /**< alert_handler_classb */
  kTopSenchaPlicIrqIdAlertHandlerClassc = 129, /**< alert_handler_classc */
  kTopSenchaPlicIrqIdAlertHandlerClassd = 130, /**< alert_handler_classd */
  kTopSenchaPlicIrqIdSpiHost0Error = 131, /**< spi_host0_error */
  kTopSenchaPlicIrqIdSpiHost0SpiEvent = 132, /**< spi_host0_spi_event */
  kTopSenchaPlicIrqIdSpiHost1Error = 133, /**< spi_host1_error */
  kTopSenchaPlicIrqIdSpiHost1SpiEvent = 134, /**< spi_host1_spi_event */
  kTopSenchaPlicIrqIdUsbdevPktReceived = 135, /**< usbdev_pkt_received */
  kTopSenchaPlicIrqIdUsbdevPktSent = 136, /**< usbdev_pkt_sent */
  kTopSenchaPlicIrqIdUsbdevDisconnected = 137, /**< usbdev_disconnected */
  kTopSenchaPlicIrqIdUsbdevHostLost = 138, /**< usbdev_host_lost */
  kTopSenchaPlicIrqIdUsbdevLinkReset = 139, /**< usbdev_link_reset */
  kTopSenchaPlicIrqIdUsbdevLinkSuspend = 140, /**< usbdev_link_suspend */
  kTopSenchaPlicIrqIdUsbdevLinkResume = 141, /**< usbdev_link_resume */
  kTopSenchaPlicIrqIdUsbdevAvEmpty = 142, /**< usbdev_av_empty */
  kTopSenchaPlicIrqIdUsbdevRxFull = 143, /**< usbdev_rx_full */
  kTopSenchaPlicIrqIdUsbdevAvOverflow = 144, /**< usbdev_av_overflow */
  kTopSenchaPlicIrqIdUsbdevLinkInErr = 145, /**< usbdev_link_in_err */
  kTopSenchaPlicIrqIdUsbdevRxCrcErr = 146, /**< usbdev_rx_crc_err */
  kTopSenchaPlicIrqIdUsbdevRxPidErr = 147, /**< usbdev_rx_pid_err */
  kTopSenchaPlicIrqIdUsbdevRxBitstuffErr = 148, /**< usbdev_rx_bitstuff_err */
  kTopSenchaPlicIrqIdUsbdevFrame = 149, /**< usbdev_frame */
  kTopSenchaPlicIrqIdUsbdevPowered = 150, /**< usbdev_powered */
  kTopSenchaPlicIrqIdUsbdevLinkOutErr = 151, /**< usbdev_link_out_err */
  kTopSenchaPlicIrqIdPwrmgrAonWakeup = 152, /**< pwrmgr_aon_wakeup */
  kTopSenchaPlicIrqIdSysrstCtrlAonEventDetected = 153, /**< sysrst_ctrl_aon_event_detected */
  kTopSenchaPlicIrqIdAdcCtrlAonMatchDone = 154, /**< adc_ctrl_aon_match_done */
  kTopSenchaPlicIrqIdAonTimerAonWkupTimerExpired = 155, /**< aon_timer_aon_wkup_timer_expired */
  kTopSenchaPlicIrqIdAonTimerAonWdogTimerBark = 156, /**< aon_timer_aon_wdog_timer_bark */
  kTopSenchaPlicIrqIdSensorCtrlIoStatusChange = 157, /**< sensor_ctrl_io_status_change */
  kTopSenchaPlicIrqIdSensorCtrlInitStatusChange = 158, /**< sensor_ctrl_init_status_change */
  kTopSenchaPlicIrqIdFlashCtrlProgEmpty = 159, /**< flash_ctrl_prog_empty */
  kTopSenchaPlicIrqIdFlashCtrlProgLvl = 160, /**< flash_ctrl_prog_lvl */
  kTopSenchaPlicIrqIdFlashCtrlRdFull = 161, /**< flash_ctrl_rd_full */
  kTopSenchaPlicIrqIdFlashCtrlRdLvl = 162, /**< flash_ctrl_rd_lvl */
  kTopSenchaPlicIrqIdFlashCtrlOpDone = 163, /**< flash_ctrl_op_done */
  kTopSenchaPlicIrqIdFlashCtrlCorrErr = 164, /**< flash_ctrl_corr_err */
  kTopSenchaPlicIrqIdHmacHmacDone = 165, /**< hmac_hmac_done */
  kTopSenchaPlicIrqIdHmacFifoEmpty = 166, /**< hmac_fifo_empty */
  kTopSenchaPlicIrqIdHmacHmacErr = 167, /**< hmac_hmac_err */
  kTopSenchaPlicIrqIdKmacKmacDone = 168, /**< kmac_kmac_done */
  kTopSenchaPlicIrqIdKmacFifoEmpty = 169, /**< kmac_fifo_empty */
  kTopSenchaPlicIrqIdKmacKmacErr = 170, /**< kmac_kmac_err */
  kTopSenchaPlicIrqIdOtbnDone = 171, /**< otbn_done */
  kTopSenchaPlicIrqIdKeymgrOpDone = 172, /**< keymgr_op_done */
  kTopSenchaPlicIrqIdCsrngCsCmdReqDone = 173, /**< csrng_cs_cmd_req_done */
  kTopSenchaPlicIrqIdCsrngCsEntropyReq = 174, /**< csrng_cs_entropy_req */
  kTopSenchaPlicIrqIdCsrngCsHwInstExc = 175, /**< csrng_cs_hw_inst_exc */
  kTopSenchaPlicIrqIdCsrngCsFatalErr = 176, /**< csrng_cs_fatal_err */
  kTopSenchaPlicIrqIdEntropySrcEsEntropyValid = 177, /**< entropy_src_es_entropy_valid */
  kTopSenchaPlicIrqIdEntropySrcEsHealthTestFailed = 178, /**< entropy_src_es_health_test_failed */
  kTopSenchaPlicIrqIdEntropySrcEsObserveFifoReady = 179, /**< entropy_src_es_observe_fifo_ready */
  kTopSenchaPlicIrqIdEntropySrcEsFatalErr = 180, /**< entropy_src_es_fatal_err */
  kTopSenchaPlicIrqIdEdn0EdnCmdReqDone = 181, /**< edn0_edn_cmd_req_done */
  kTopSenchaPlicIrqIdEdn0EdnFatalErr = 182, /**< edn0_edn_fatal_err */
  kTopSenchaPlicIrqIdEdn1EdnCmdReqDone = 183, /**< edn1_edn_cmd_req_done */
  kTopSenchaPlicIrqIdEdn1EdnFatalErr = 184, /**< edn1_edn_fatal_err */
  kTopSenchaPlicIrqIdDma0WriterDone = 185, /**< dma0_writer_done */
  kTopSenchaPlicIrqIdDma0ReaderDone = 186, /**< dma0_reader_done */
  kTopSenchaPlicIrqIdTlulMailboxSecWtirq = 187, /**< tlul_mailbox_sec_wtirq */
  kTopSenchaPlicIrqIdTlulMailboxSecRtirq = 188, /**< tlul_mailbox_sec_rtirq */
  kTopSenchaPlicIrqIdTlulMailboxSecEirq = 189, /**< tlul_mailbox_sec_eirq */
  kTopSenchaPlicIrqIdLast = 189, /**< \internal The Last Valid Interrupt ID. */
} top_sencha_plic_irq_id_t;

typedef enum top_sencha_plic_irq_id_smc {
  kTopSenchaPlicIrqIdNoneSmc = 0, /**< No Interrupt */
  kTopSenchaPlicIrqIdSmcUartTxWatermark = 1, /**< smc_uart_tx_watermark */
  kTopSenchaPlicIrqIdSmcUartRxWatermark = 2, /**< smc_uart_rx_watermark */
  kTopSenchaPlicIrqIdSmcUartTxEmpty = 3, /**< smc_uart_tx_empty */
  kTopSenchaPlicIrqIdSmcUartRxOverflow = 4, /**< smc_uart_rx_overflow */
  kTopSenchaPlicIrqIdSmcUartRxFrameErr = 5, /**< smc_uart_rx_frame_err */
  kTopSenchaPlicIrqIdSmcUartRxBreakErr = 6, /**< smc_uart_rx_break_err */
  kTopSenchaPlicIrqIdSmcUartRxTimeout = 7, /**< smc_uart_rx_timeout */
  kTopSenchaPlicIrqIdSmcUartRxParityErr = 8, /**< smc_uart_rx_parity_err */
  kTopSenchaPlicIrqIdRvTimerSmcTimerExpiredHart0Timer0 = 9, /**< rv_timer_smc_timer_expired_hart0_timer0 */
  kTopSenchaPlicIrqIdCamI2cFmtThreshold = 10, /**< cam_i2c_fmt_threshold */
  kTopSenchaPlicIrqIdCamI2cRxThreshold = 11, /**< cam_i2c_rx_threshold */
  kTopSenchaPlicIrqIdCamI2cFmtOverflow = 12, /**< cam_i2c_fmt_overflow */
  kTopSenchaPlicIrqIdCamI2cRxOverflow = 13, /**< cam_i2c_rx_overflow */
  kTopSenchaPlicIrqIdCamI2cNak = 14, /**< cam_i2c_nak */
  kTopSenchaPlicIrqIdCamI2cSclInterference = 15, /**< cam_i2c_scl_interference */
  kTopSenchaPlicIrqIdCamI2cSdaInterference = 16, /**< cam_i2c_sda_interference */
  kTopSenchaPlicIrqIdCamI2cStretchTimeout = 17, /**< cam_i2c_stretch_timeout */
  kTopSenchaPlicIrqIdCamI2cSdaUnstable = 18, /**< cam_i2c_sda_unstable */
  kTopSenchaPlicIrqIdCamI2cCmdComplete = 19, /**< cam_i2c_cmd_complete */
  kTopSenchaPlicIrqIdCamI2cTxStretch = 20, /**< cam_i2c_tx_stretch */
  kTopSenchaPlicIrqIdCamI2cTxOverflow = 21, /**< cam_i2c_tx_overflow */
  kTopSenchaPlicIrqIdCamI2cAcqFull = 22, /**< cam_i2c_acq_full */
  kTopSenchaPlicIrqIdCamI2cUnexpStop = 23, /**< cam_i2c_unexp_stop */
  kTopSenchaPlicIrqIdCamI2cHostTimeout = 24, /**< cam_i2c_host_timeout */
  kTopSenchaPlicIrqIdCamCtrlCamMotionDetect = 25, /**< cam_ctrl_cam_motion_detect */
  kTopSenchaPlicIrqIdIspWrapperIsp = 26, /**< isp_wrapper_isp */
  kTopSenchaPlicIrqIdIspWrapperMi = 27, /**< isp_wrapper_mi */
  kTopSenchaPlicIrqIdDmaSmcWriterDone = 28, /**< dma_smc_writer_done */
  kTopSenchaPlicIrqIdDmaSmcReaderDone = 29, /**< dma_smc_reader_done */
  kTopSenchaPlicIrqIdTlulMailboxSmcWtirq = 30, /**< tlul_mailbox_smc_wtirq */
  kTopSenchaPlicIrqIdTlulMailboxSmcRtirq = 31, /**< tlul_mailbox_smc_rtirq */
  kTopSenchaPlicIrqIdTlulMailboxSmcEirq = 32, /**< tlul_mailbox_smc_eirq */
  kTopSenchaPlicIrqIdMlTopHostReq = 33, /**< ml_top_host_req */
  kTopSenchaPlicIrqIdMlTopFinish = 34, /**< ml_top_finish */
  kTopSenchaPlicIrqIdMlTopFault = 35, /**< ml_top_fault */
  kTopSenchaPlicIrqIdSpiHost2Error = 36, /**< spi_host2_error */
  kTopSenchaPlicIrqIdSpiHost2SpiEvent = 37, /**< spi_host2_spi_event */
  kTopSenchaPlicIrqIdRvTimerSmc2TimerExpiredHart0Timer0 = 38, /**< rv_timer_smc2_timer_expired_hart0_timer0 */
  kTopSenchaPlicIrqIdI2s0TxWatermark = 39, /**< i2s0_tx_watermark */
  kTopSenchaPlicIrqIdI2s0RxWatermark = 40, /**< i2s0_rx_watermark */
  kTopSenchaPlicIrqIdI2s0TxEmpty = 41, /**< i2s0_tx_empty */
  kTopSenchaPlicIrqIdI2s0RxOverflow = 42, /**< i2s0_rx_overflow */
  kTopSenchaPlicIrqIdLastSmc = 42, /**< \internal The Last Valid Interrupt ID. */
} top_sencha_plic_irq_id_smc_t;

/**
 * PLIC Interrupt Source to Peripheral Map
 *
 * This array is a mapping from `top_sencha_plic_irq_id_t` to
 * `top_sencha_plic_peripheral_t`.
 */
extern const top_sencha_plic_peripheral_t
    top_sencha_plic_interrupt_for_peripheral[190];

extern const top_sencha_plic_peripheral_smc_t
    top_sencha_plic_interrupt_for_peripheral_smc[43];

/**
 * PLIC Interrupt Target.
 *
 * Enumeration used to determine which set of IE, CC, threshold registers to
 * access for a given interrupt target.
 */
typedef enum top_sencha_plic_target {
  kTopSenchaPlicTargetIbex0 = 0, /**< Ibex Core 0 */
  kTopSenchaPlicTargetIbex1 = 1, /**< Ibex Core 1 */
  kTopSenchaPlicTargetLast = 1, /**< \internal Final PLIC target */
} top_sencha_plic_target_t;

typedef enum top_sencha_plic_target_smc {
  kTopSenchaPlicTargetIbex0Smc = 0, /**< Ibex Core 0 */
  kTopSenchaPlicTargetLastSmc = 0, /**< \internal Final PLIC target */
} top_sencha_plic_target_smc_t;

/**
 * Alert Handler Source Peripheral.
 *
 * Enumeration used to determine which peripheral asserted the corresponding
 * alert.
 */
typedef enum top_sencha_alert_peripheral {
  kTopSenchaAlertPeripheralUart0 = 0, /**< uart0 */
  kTopSenchaAlertPeripheralUart1 = 1, /**< uart1 */
  kTopSenchaAlertPeripheralUart2 = 2, /**< uart2 */
  kTopSenchaAlertPeripheralUart3 = 3, /**< uart3 */
  kTopSenchaAlertPeripheralGpio = 4, /**< gpio */
  kTopSenchaAlertPeripheralSpiDevice = 5, /**< spi_device */
  kTopSenchaAlertPeripheralI2c0 = 6, /**< i2c0 */
  kTopSenchaAlertPeripheralI2c1 = 7, /**< i2c1 */
  kTopSenchaAlertPeripheralI2c2 = 8, /**< i2c2 */
  kTopSenchaAlertPeripheralPattgen = 9, /**< pattgen */
  kTopSenchaAlertPeripheralRvTimer = 10, /**< rv_timer */
  kTopSenchaAlertPeripheralOtpCtrl = 11, /**< otp_ctrl */
  kTopSenchaAlertPeripheralLcCtrl = 12, /**< lc_ctrl */
  kTopSenchaAlertPeripheralSpiHost0 = 13, /**< spi_host0 */
  kTopSenchaAlertPeripheralSpiHost1 = 14, /**< spi_host1 */
  kTopSenchaAlertPeripheralUsbdev = 15, /**< usbdev */
  kTopSenchaAlertPeripheralPwrmgrAon = 16, /**< pwrmgr_aon */
  kTopSenchaAlertPeripheralRstmgrAon = 17, /**< rstmgr_aon */
  kTopSenchaAlertPeripheralClkmgrAon = 18, /**< clkmgr_aon */
  kTopSenchaAlertPeripheralSysrstCtrlAon = 19, /**< sysrst_ctrl_aon */
  kTopSenchaAlertPeripheralAdcCtrlAon = 20, /**< adc_ctrl_aon */
  kTopSenchaAlertPeripheralPwmAon = 21, /**< pwm_aon */
  kTopSenchaAlertPeripheralPinmuxAon = 22, /**< pinmux_aon */
  kTopSenchaAlertPeripheralAonTimerAon = 23, /**< aon_timer_aon */
  kTopSenchaAlertPeripheralSensorCtrl = 24, /**< sensor_ctrl */
  kTopSenchaAlertPeripheralSramCtrlRetAon = 25, /**< sram_ctrl_ret_aon */
  kTopSenchaAlertPeripheralFlashCtrl = 26, /**< flash_ctrl */
  kTopSenchaAlertPeripheralRvDm = 27, /**< rv_dm */
  kTopSenchaAlertPeripheralRvPlic = 28, /**< rv_plic */
  kTopSenchaAlertPeripheralAes = 29, /**< aes */
  kTopSenchaAlertPeripheralHmac = 30, /**< hmac */
  kTopSenchaAlertPeripheralKmac = 31, /**< kmac */
  kTopSenchaAlertPeripheralOtbn = 32, /**< otbn */
  kTopSenchaAlertPeripheralKeymgr = 33, /**< keymgr */
  kTopSenchaAlertPeripheralCsrng = 34, /**< csrng */
  kTopSenchaAlertPeripheralEntropySrc = 35, /**< entropy_src */
  kTopSenchaAlertPeripheralEdn0 = 36, /**< edn0 */
  kTopSenchaAlertPeripheralEdn1 = 37, /**< edn1 */
  kTopSenchaAlertPeripheralSramCtrlMain = 38, /**< sram_ctrl_main */
  kTopSenchaAlertPeripheralRomCtrl = 39, /**< rom_ctrl */
  kTopSenchaAlertPeripheralRvCoreIbexSec = 40, /**< rv_core_ibex_sec */
  kTopSenchaAlertPeripheralSmcUart = 41, /**< smc_uart */
  kTopSenchaAlertPeripheralRvTimerSmc = 42, /**< rv_timer_smc */
  kTopSenchaAlertPeripheralCamI2c = 43, /**< cam_i2c */
  kTopSenchaAlertPeripheralRvPlicSmc = 44, /**< rv_plic_smc */
  kTopSenchaAlertPeripheralSpiHost2 = 45, /**< spi_host2 */
  kTopSenchaAlertPeripheralRvTimerSmc2 = 46, /**< rv_timer_smc2 */
  kTopSenchaAlertPeripheralRvCoreIbexSmc = 47, /**< rv_core_ibex_smc */
  kTopSenchaAlertPeripheralLast = 47, /**< \internal Final Alert peripheral */
} top_sencha_alert_peripheral_t;

/**
 * Alert Handler Alert Source.
 *
 * Enumeration of all Alert Handler Alert Sources. The alert sources belonging to
 * the same peripheral are guaranteed to be consecutive.
 */
typedef enum top_sencha_alert_id {
  kTopSenchaAlertIdUart0FatalFault = 0, /**< uart0_fatal_fault */
  kTopSenchaAlertIdUart1FatalFault = 1, /**< uart1_fatal_fault */
  kTopSenchaAlertIdUart2FatalFault = 2, /**< uart2_fatal_fault */
  kTopSenchaAlertIdUart3FatalFault = 3, /**< uart3_fatal_fault */
  kTopSenchaAlertIdGpioFatalFault = 4, /**< gpio_fatal_fault */
  kTopSenchaAlertIdSpiDeviceFatalFault = 5, /**< spi_device_fatal_fault */
  kTopSenchaAlertIdI2c0FatalFault = 6, /**< i2c0_fatal_fault */
  kTopSenchaAlertIdI2c1FatalFault = 7, /**< i2c1_fatal_fault */
  kTopSenchaAlertIdI2c2FatalFault = 8, /**< i2c2_fatal_fault */
  kTopSenchaAlertIdPattgenFatalFault = 9, /**< pattgen_fatal_fault */
  kTopSenchaAlertIdRvTimerFatalFault = 10, /**< rv_timer_fatal_fault */
  kTopSenchaAlertIdOtpCtrlFatalMacroError = 11, /**< otp_ctrl_fatal_macro_error */
  kTopSenchaAlertIdOtpCtrlFatalCheckError = 12, /**< otp_ctrl_fatal_check_error */
  kTopSenchaAlertIdOtpCtrlFatalBusIntegError = 13, /**< otp_ctrl_fatal_bus_integ_error */
  kTopSenchaAlertIdOtpCtrlFatalPrimOtpAlert = 14, /**< otp_ctrl_fatal_prim_otp_alert */
  kTopSenchaAlertIdOtpCtrlRecovPrimOtpAlert = 15, /**< otp_ctrl_recov_prim_otp_alert */
  kTopSenchaAlertIdLcCtrlFatalProgError = 16, /**< lc_ctrl_fatal_prog_error */
  kTopSenchaAlertIdLcCtrlFatalStateError = 17, /**< lc_ctrl_fatal_state_error */
  kTopSenchaAlertIdLcCtrlFatalBusIntegError = 18, /**< lc_ctrl_fatal_bus_integ_error */
  kTopSenchaAlertIdSpiHost0FatalFault = 19, /**< spi_host0_fatal_fault */
  kTopSenchaAlertIdSpiHost1FatalFault = 20, /**< spi_host1_fatal_fault */
  kTopSenchaAlertIdUsbdevFatalFault = 21, /**< usbdev_fatal_fault */
  kTopSenchaAlertIdPwrmgrAonFatalFault = 22, /**< pwrmgr_aon_fatal_fault */
  kTopSenchaAlertIdRstmgrAonFatalFault = 23, /**< rstmgr_aon_fatal_fault */
  kTopSenchaAlertIdRstmgrAonFatalCnstyFault = 24, /**< rstmgr_aon_fatal_cnsty_fault */
  kTopSenchaAlertIdClkmgrAonRecovFault = 25, /**< clkmgr_aon_recov_fault */
  kTopSenchaAlertIdClkmgrAonFatalFault = 26, /**< clkmgr_aon_fatal_fault */
  kTopSenchaAlertIdSysrstCtrlAonFatalFault = 27, /**< sysrst_ctrl_aon_fatal_fault */
  kTopSenchaAlertIdAdcCtrlAonFatalFault = 28, /**< adc_ctrl_aon_fatal_fault */
  kTopSenchaAlertIdPwmAonFatalFault = 29, /**< pwm_aon_fatal_fault */
  kTopSenchaAlertIdPinmuxAonFatalFault = 30, /**< pinmux_aon_fatal_fault */
  kTopSenchaAlertIdAonTimerAonFatalFault = 31, /**< aon_timer_aon_fatal_fault */
  kTopSenchaAlertIdSensorCtrlRecovAlert = 32, /**< sensor_ctrl_recov_alert */
  kTopSenchaAlertIdSensorCtrlFatalAlert = 33, /**< sensor_ctrl_fatal_alert */
  kTopSenchaAlertIdSramCtrlRetAonFatalError = 34, /**< sram_ctrl_ret_aon_fatal_error */
  kTopSenchaAlertIdFlashCtrlRecovErr = 35, /**< flash_ctrl_recov_err */
  kTopSenchaAlertIdFlashCtrlFatalStdErr = 36, /**< flash_ctrl_fatal_std_err */
  kTopSenchaAlertIdFlashCtrlFatalErr = 37, /**< flash_ctrl_fatal_err */
  kTopSenchaAlertIdFlashCtrlFatalPrimFlashAlert = 38, /**< flash_ctrl_fatal_prim_flash_alert */
  kTopSenchaAlertIdFlashCtrlRecovPrimFlashAlert = 39, /**< flash_ctrl_recov_prim_flash_alert */
  kTopSenchaAlertIdRvDmFatalFault = 40, /**< rv_dm_fatal_fault */
  kTopSenchaAlertIdRvPlicFatalFault = 41, /**< rv_plic_fatal_fault */
  kTopSenchaAlertIdAesRecovCtrlUpdateErr = 42, /**< aes_recov_ctrl_update_err */
  kTopSenchaAlertIdAesFatalFault = 43, /**< aes_fatal_fault */
  kTopSenchaAlertIdHmacFatalFault = 44, /**< hmac_fatal_fault */
  kTopSenchaAlertIdKmacRecovOperationErr = 45, /**< kmac_recov_operation_err */
  kTopSenchaAlertIdKmacFatalFaultErr = 46, /**< kmac_fatal_fault_err */
  kTopSenchaAlertIdOtbnFatal = 47, /**< otbn_fatal */
  kTopSenchaAlertIdOtbnRecov = 48, /**< otbn_recov */
  kTopSenchaAlertIdKeymgrRecovOperationErr = 49, /**< keymgr_recov_operation_err */
  kTopSenchaAlertIdKeymgrFatalFaultErr = 50, /**< keymgr_fatal_fault_err */
  kTopSenchaAlertIdCsrngRecovAlert = 51, /**< csrng_recov_alert */
  kTopSenchaAlertIdCsrngFatalAlert = 52, /**< csrng_fatal_alert */
  kTopSenchaAlertIdEntropySrcRecovAlert = 53, /**< entropy_src_recov_alert */
  kTopSenchaAlertIdEntropySrcFatalAlert = 54, /**< entropy_src_fatal_alert */
  kTopSenchaAlertIdEdn0RecovAlert = 55, /**< edn0_recov_alert */
  kTopSenchaAlertIdEdn0FatalAlert = 56, /**< edn0_fatal_alert */
  kTopSenchaAlertIdEdn1RecovAlert = 57, /**< edn1_recov_alert */
  kTopSenchaAlertIdEdn1FatalAlert = 58, /**< edn1_fatal_alert */
  kTopSenchaAlertIdSramCtrlMainFatalError = 59, /**< sram_ctrl_main_fatal_error */
  kTopSenchaAlertIdRomCtrlFatal = 60, /**< rom_ctrl_fatal */
  kTopSenchaAlertIdRvCoreIbexSecFatalSwErr = 61, /**< rv_core_ibex_sec_fatal_sw_err */
  kTopSenchaAlertIdRvCoreIbexSecRecovSwErr = 62, /**< rv_core_ibex_sec_recov_sw_err */
  kTopSenchaAlertIdRvCoreIbexSecFatalHwErr = 63, /**< rv_core_ibex_sec_fatal_hw_err */
  kTopSenchaAlertIdRvCoreIbexSecRecovHwErr = 64, /**< rv_core_ibex_sec_recov_hw_err */
  kTopSenchaAlertIdSmcUartFatalFault = 65, /**< smc_uart_fatal_fault */
  kTopSenchaAlertIdRvTimerSmcFatalFault = 66, /**< rv_timer_smc_fatal_fault */
  kTopSenchaAlertIdCamI2cFatalFault = 67, /**< cam_i2c_fatal_fault */
  kTopSenchaAlertIdRvPlicSmcFatalFault = 68, /**< rv_plic_smc_fatal_fault */
  kTopSenchaAlertIdSpiHost2FatalFault = 69, /**< spi_host2_fatal_fault */
  kTopSenchaAlertIdRvTimerSmc2FatalFault = 70, /**< rv_timer_smc2_fatal_fault */
  kTopSenchaAlertIdRvCoreIbexSmcFatalSwErr = 71, /**< rv_core_ibex_smc_fatal_sw_err */
  kTopSenchaAlertIdRvCoreIbexSmcRecovSwErr = 72, /**< rv_core_ibex_smc_recov_sw_err */
  kTopSenchaAlertIdRvCoreIbexSmcFatalHwErr = 73, /**< rv_core_ibex_smc_fatal_hw_err */
  kTopSenchaAlertIdRvCoreIbexSmcRecovHwErr = 74, /**< rv_core_ibex_smc_recov_hw_err */
  kTopSenchaAlertIdLast = 74, /**< \internal The Last Valid Alert ID. */
} top_sencha_alert_id_t;

/**
 * Alert Handler Alert Source to Peripheral Map
 *
 * This array is a mapping from `top_sencha_alert_id_t` to
 * `top_sencha_alert_peripheral_t`.
 */
extern const top_sencha_alert_peripheral_t
    top_sencha_alert_for_peripheral[75];

#define PINMUX_MIO_PERIPH_INSEL_IDX_OFFSET 2

// PERIPH_INSEL ranges from 0 to NUM_MIO_PADS + 2 -1}
//  0 and 1 are tied to value 0 and 1
#define NUM_MIO_PADS 53
#define NUM_DIO_PADS 16

#define PINMUX_PERIPH_OUTSEL_IDX_OFFSET 3

/**
 * Pinmux Peripheral Input.
 */
typedef enum top_sencha_pinmux_peripheral_in {
  kTopSenchaPinmuxPeripheralInGpioGpio0 = 0, /**< Peripheral Input 0 */
  kTopSenchaPinmuxPeripheralInGpioGpio1 = 1, /**< Peripheral Input 1 */
  kTopSenchaPinmuxPeripheralInGpioGpio2 = 2, /**< Peripheral Input 2 */
  kTopSenchaPinmuxPeripheralInGpioGpio3 = 3, /**< Peripheral Input 3 */
  kTopSenchaPinmuxPeripheralInGpioGpio4 = 4, /**< Peripheral Input 4 */
  kTopSenchaPinmuxPeripheralInGpioGpio5 = 5, /**< Peripheral Input 5 */
  kTopSenchaPinmuxPeripheralInGpioGpio6 = 6, /**< Peripheral Input 6 */
  kTopSenchaPinmuxPeripheralInGpioGpio7 = 7, /**< Peripheral Input 7 */
  kTopSenchaPinmuxPeripheralInGpioGpio8 = 8, /**< Peripheral Input 8 */
  kTopSenchaPinmuxPeripheralInGpioGpio9 = 9, /**< Peripheral Input 9 */
  kTopSenchaPinmuxPeripheralInGpioGpio10 = 10, /**< Peripheral Input 10 */
  kTopSenchaPinmuxPeripheralInGpioGpio11 = 11, /**< Peripheral Input 11 */
  kTopSenchaPinmuxPeripheralInGpioGpio12 = 12, /**< Peripheral Input 12 */
  kTopSenchaPinmuxPeripheralInGpioGpio13 = 13, /**< Peripheral Input 13 */
  kTopSenchaPinmuxPeripheralInGpioGpio14 = 14, /**< Peripheral Input 14 */
  kTopSenchaPinmuxPeripheralInGpioGpio15 = 15, /**< Peripheral Input 15 */
  kTopSenchaPinmuxPeripheralInGpioGpio16 = 16, /**< Peripheral Input 16 */
  kTopSenchaPinmuxPeripheralInGpioGpio17 = 17, /**< Peripheral Input 17 */
  kTopSenchaPinmuxPeripheralInGpioGpio18 = 18, /**< Peripheral Input 18 */
  kTopSenchaPinmuxPeripheralInGpioGpio19 = 19, /**< Peripheral Input 19 */
  kTopSenchaPinmuxPeripheralInGpioGpio20 = 20, /**< Peripheral Input 20 */
  kTopSenchaPinmuxPeripheralInGpioGpio21 = 21, /**< Peripheral Input 21 */
  kTopSenchaPinmuxPeripheralInGpioGpio22 = 22, /**< Peripheral Input 22 */
  kTopSenchaPinmuxPeripheralInGpioGpio23 = 23, /**< Peripheral Input 23 */
  kTopSenchaPinmuxPeripheralInGpioGpio24 = 24, /**< Peripheral Input 24 */
  kTopSenchaPinmuxPeripheralInGpioGpio25 = 25, /**< Peripheral Input 25 */
  kTopSenchaPinmuxPeripheralInGpioGpio26 = 26, /**< Peripheral Input 26 */
  kTopSenchaPinmuxPeripheralInGpioGpio27 = 27, /**< Peripheral Input 27 */
  kTopSenchaPinmuxPeripheralInGpioGpio28 = 28, /**< Peripheral Input 28 */
  kTopSenchaPinmuxPeripheralInGpioGpio29 = 29, /**< Peripheral Input 29 */
  kTopSenchaPinmuxPeripheralInGpioGpio30 = 30, /**< Peripheral Input 30 */
  kTopSenchaPinmuxPeripheralInGpioGpio31 = 31, /**< Peripheral Input 31 */
  kTopSenchaPinmuxPeripheralInI2c0Sda = 32, /**< Peripheral Input 32 */
  kTopSenchaPinmuxPeripheralInI2c0Scl = 33, /**< Peripheral Input 33 */
  kTopSenchaPinmuxPeripheralInI2c1Sda = 34, /**< Peripheral Input 34 */
  kTopSenchaPinmuxPeripheralInI2c1Scl = 35, /**< Peripheral Input 35 */
  kTopSenchaPinmuxPeripheralInI2c2Sda = 36, /**< Peripheral Input 36 */
  kTopSenchaPinmuxPeripheralInI2c2Scl = 37, /**< Peripheral Input 37 */
  kTopSenchaPinmuxPeripheralInCamI2cSda = 38, /**< Peripheral Input 38 */
  kTopSenchaPinmuxPeripheralInCamI2cScl = 39, /**< Peripheral Input 39 */
  kTopSenchaPinmuxPeripheralInSpiHost1Sd0 = 40, /**< Peripheral Input 40 */
  kTopSenchaPinmuxPeripheralInSpiHost1Sd1 = 41, /**< Peripheral Input 41 */
  kTopSenchaPinmuxPeripheralInSpiHost1Sd2 = 42, /**< Peripheral Input 42 */
  kTopSenchaPinmuxPeripheralInSpiHost1Sd3 = 43, /**< Peripheral Input 43 */
  kTopSenchaPinmuxPeripheralInSpiHost2Sd0 = 44, /**< Peripheral Input 44 */
  kTopSenchaPinmuxPeripheralInSpiHost2Sd1 = 45, /**< Peripheral Input 45 */
  kTopSenchaPinmuxPeripheralInSpiHost2Sd2 = 46, /**< Peripheral Input 46 */
  kTopSenchaPinmuxPeripheralInSpiHost2Sd3 = 47, /**< Peripheral Input 47 */
  kTopSenchaPinmuxPeripheralInUart0Rx = 48, /**< Peripheral Input 48 */
  kTopSenchaPinmuxPeripheralInUart1Rx = 49, /**< Peripheral Input 49 */
  kTopSenchaPinmuxPeripheralInUart2Rx = 50, /**< Peripheral Input 50 */
  kTopSenchaPinmuxPeripheralInSmcUartRx = 51, /**< Peripheral Input 51 */
  kTopSenchaPinmuxPeripheralInCamCtrlCamInt = 52, /**< Peripheral Input 52 */
  kTopSenchaPinmuxPeripheralInIspWrapperSPclk = 53, /**< Peripheral Input 53 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData0 = 54, /**< Peripheral Input 54 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData1 = 55, /**< Peripheral Input 55 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData2 = 56, /**< Peripheral Input 56 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData3 = 57, /**< Peripheral Input 57 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData4 = 58, /**< Peripheral Input 58 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData5 = 59, /**< Peripheral Input 59 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData6 = 60, /**< Peripheral Input 60 */
  kTopSenchaPinmuxPeripheralInIspWrapperSData7 = 61, /**< Peripheral Input 61 */
  kTopSenchaPinmuxPeripheralInIspWrapperSHsync = 62, /**< Peripheral Input 62 */
  kTopSenchaPinmuxPeripheralInIspWrapperSVsync = 63, /**< Peripheral Input 63 */
  kTopSenchaPinmuxPeripheralInI2s0RxSd = 64, /**< Peripheral Input 64 */
  kTopSenchaPinmuxPeripheralInSpiDeviceTpmCsb = 65, /**< Peripheral Input 65 */
  kTopSenchaPinmuxPeripheralInFlashCtrlTck = 66, /**< Peripheral Input 66 */
  kTopSenchaPinmuxPeripheralInFlashCtrlTms = 67, /**< Peripheral Input 67 */
  kTopSenchaPinmuxPeripheralInFlashCtrlTdi = 68, /**< Peripheral Input 68 */
  kTopSenchaPinmuxPeripheralInSysrstCtrlAonAcPresent = 69, /**< Peripheral Input 69 */
  kTopSenchaPinmuxPeripheralInSysrstCtrlAonKey0In = 70, /**< Peripheral Input 70 */
  kTopSenchaPinmuxPeripheralInSysrstCtrlAonKey1In = 71, /**< Peripheral Input 71 */
  kTopSenchaPinmuxPeripheralInSysrstCtrlAonKey2In = 72, /**< Peripheral Input 72 */
  kTopSenchaPinmuxPeripheralInSysrstCtrlAonPwrbIn = 73, /**< Peripheral Input 73 */
  kTopSenchaPinmuxPeripheralInSysrstCtrlAonLidOpen = 74, /**< Peripheral Input 74 */
  kTopSenchaPinmuxPeripheralInUsbdevSense = 75, /**< Peripheral Input 75 */
  kTopSenchaPinmuxPeripheralInLast = 75, /**< \internal Last valid peripheral input */
} top_sencha_pinmux_peripheral_in_t;

/**
 * Pinmux MIO Input Selector.
 */
typedef enum top_sencha_pinmux_insel {
  kTopSenchaPinmuxInselConstantZero = 0, /**< Tie constantly to zero */
  kTopSenchaPinmuxInselConstantOne = 1, /**< Tie constantly to one */
  kTopSenchaPinmuxInselIoa0 = 2, /**< MIO Pad 0 */
  kTopSenchaPinmuxInselIoa1 = 3, /**< MIO Pad 1 */
  kTopSenchaPinmuxInselIoa2 = 4, /**< MIO Pad 2 */
  kTopSenchaPinmuxInselIoa3 = 5, /**< MIO Pad 3 */
  kTopSenchaPinmuxInselIoa4 = 6, /**< MIO Pad 4 */
  kTopSenchaPinmuxInselIoa5 = 7, /**< MIO Pad 5 */
  kTopSenchaPinmuxInselIoa6 = 8, /**< MIO Pad 6 */
  kTopSenchaPinmuxInselIoa7 = 9, /**< MIO Pad 7 */
  kTopSenchaPinmuxInselIoa8 = 10, /**< MIO Pad 8 */
  kTopSenchaPinmuxInselIob0 = 11, /**< MIO Pad 9 */
  kTopSenchaPinmuxInselIob1 = 12, /**< MIO Pad 10 */
  kTopSenchaPinmuxInselIob2 = 13, /**< MIO Pad 11 */
  kTopSenchaPinmuxInselIob3 = 14, /**< MIO Pad 12 */
  kTopSenchaPinmuxInselIob4 = 15, /**< MIO Pad 13 */
  kTopSenchaPinmuxInselIob5 = 16, /**< MIO Pad 14 */
  kTopSenchaPinmuxInselIob6 = 17, /**< MIO Pad 15 */
  kTopSenchaPinmuxInselIob7 = 18, /**< MIO Pad 16 */
  kTopSenchaPinmuxInselIob8 = 19, /**< MIO Pad 17 */
  kTopSenchaPinmuxInselIob9 = 20, /**< MIO Pad 18 */
  kTopSenchaPinmuxInselIob10 = 21, /**< MIO Pad 19 */
  kTopSenchaPinmuxInselIob11 = 22, /**< MIO Pad 20 */
  kTopSenchaPinmuxInselIob12 = 23, /**< MIO Pad 21 */
  kTopSenchaPinmuxInselIoc0 = 24, /**< MIO Pad 22 */
  kTopSenchaPinmuxInselIoc1 = 25, /**< MIO Pad 23 */
  kTopSenchaPinmuxInselIoc2 = 26, /**< MIO Pad 24 */
  kTopSenchaPinmuxInselIoc3 = 27, /**< MIO Pad 25 */
  kTopSenchaPinmuxInselIoc4 = 28, /**< MIO Pad 26 */
  kTopSenchaPinmuxInselIoc5 = 29, /**< MIO Pad 27 */
  kTopSenchaPinmuxInselIoc6 = 30, /**< MIO Pad 28 */
  kTopSenchaPinmuxInselIoc7 = 31, /**< MIO Pad 29 */
  kTopSenchaPinmuxInselIoc8 = 32, /**< MIO Pad 30 */
  kTopSenchaPinmuxInselIoc9 = 33, /**< MIO Pad 31 */
  kTopSenchaPinmuxInselIoc10 = 34, /**< MIO Pad 32 */
  kTopSenchaPinmuxInselIoc11 = 35, /**< MIO Pad 33 */
  kTopSenchaPinmuxInselIoc12 = 36, /**< MIO Pad 34 */
  kTopSenchaPinmuxInselIor0 = 37, /**< MIO Pad 35 */
  kTopSenchaPinmuxInselIor1 = 38, /**< MIO Pad 36 */
  kTopSenchaPinmuxInselIor2 = 39, /**< MIO Pad 37 */
  kTopSenchaPinmuxInselIor3 = 40, /**< MIO Pad 38 */
  kTopSenchaPinmuxInselIor4 = 41, /**< MIO Pad 39 */
  kTopSenchaPinmuxInselIor5 = 42, /**< MIO Pad 40 */
  kTopSenchaPinmuxInselIor6 = 43, /**< MIO Pad 41 */
  kTopSenchaPinmuxInselIor7 = 44, /**< MIO Pad 42 */
  kTopSenchaPinmuxInselIor10 = 45, /**< MIO Pad 43 */
  kTopSenchaPinmuxInselIor11 = 46, /**< MIO Pad 44 */
  kTopSenchaPinmuxInselIor12 = 47, /**< MIO Pad 45 */
  kTopSenchaPinmuxInselIor13 = 48, /**< MIO Pad 46 */
  kTopSenchaPinmuxInselIod0 = 49, /**< MIO Pad 47 */
  kTopSenchaPinmuxInselIod1 = 50, /**< MIO Pad 48 */
  kTopSenchaPinmuxInselIod2 = 51, /**< MIO Pad 49 */
  kTopSenchaPinmuxInselIod3 = 52, /**< MIO Pad 50 */
  kTopSenchaPinmuxInselIod4 = 53, /**< MIO Pad 51 */
  kTopSenchaPinmuxInselIod5 = 54, /**< MIO Pad 52 */
  kTopSenchaPinmuxInselLast = 54, /**< \internal Last valid insel value */
} top_sencha_pinmux_insel_t;

/**
 * Pinmux MIO Output.
 */
typedef enum top_sencha_pinmux_mio_out {
  kTopSenchaPinmuxMioOutIoa0 = 0, /**< MIO Pad 0 */
  kTopSenchaPinmuxMioOutIoa1 = 1, /**< MIO Pad 1 */
  kTopSenchaPinmuxMioOutIoa2 = 2, /**< MIO Pad 2 */
  kTopSenchaPinmuxMioOutIoa3 = 3, /**< MIO Pad 3 */
  kTopSenchaPinmuxMioOutIoa4 = 4, /**< MIO Pad 4 */
  kTopSenchaPinmuxMioOutIoa5 = 5, /**< MIO Pad 5 */
  kTopSenchaPinmuxMioOutIoa6 = 6, /**< MIO Pad 6 */
  kTopSenchaPinmuxMioOutIoa7 = 7, /**< MIO Pad 7 */
  kTopSenchaPinmuxMioOutIoa8 = 8, /**< MIO Pad 8 */
  kTopSenchaPinmuxMioOutIob0 = 9, /**< MIO Pad 9 */
  kTopSenchaPinmuxMioOutIob1 = 10, /**< MIO Pad 10 */
  kTopSenchaPinmuxMioOutIob2 = 11, /**< MIO Pad 11 */
  kTopSenchaPinmuxMioOutIob3 = 12, /**< MIO Pad 12 */
  kTopSenchaPinmuxMioOutIob4 = 13, /**< MIO Pad 13 */
  kTopSenchaPinmuxMioOutIob5 = 14, /**< MIO Pad 14 */
  kTopSenchaPinmuxMioOutIob6 = 15, /**< MIO Pad 15 */
  kTopSenchaPinmuxMioOutIob7 = 16, /**< MIO Pad 16 */
  kTopSenchaPinmuxMioOutIob8 = 17, /**< MIO Pad 17 */
  kTopSenchaPinmuxMioOutIob9 = 18, /**< MIO Pad 18 */
  kTopSenchaPinmuxMioOutIob10 = 19, /**< MIO Pad 19 */
  kTopSenchaPinmuxMioOutIob11 = 20, /**< MIO Pad 20 */
  kTopSenchaPinmuxMioOutIob12 = 21, /**< MIO Pad 21 */
  kTopSenchaPinmuxMioOutIoc0 = 22, /**< MIO Pad 22 */
  kTopSenchaPinmuxMioOutIoc1 = 23, /**< MIO Pad 23 */
  kTopSenchaPinmuxMioOutIoc2 = 24, /**< MIO Pad 24 */
  kTopSenchaPinmuxMioOutIoc3 = 25, /**< MIO Pad 25 */
  kTopSenchaPinmuxMioOutIoc4 = 26, /**< MIO Pad 26 */
  kTopSenchaPinmuxMioOutIoc5 = 27, /**< MIO Pad 27 */
  kTopSenchaPinmuxMioOutIoc6 = 28, /**< MIO Pad 28 */
  kTopSenchaPinmuxMioOutIoc7 = 29, /**< MIO Pad 29 */
  kTopSenchaPinmuxMioOutIoc8 = 30, /**< MIO Pad 30 */
  kTopSenchaPinmuxMioOutIoc9 = 31, /**< MIO Pad 31 */
  kTopSenchaPinmuxMioOutIoc10 = 32, /**< MIO Pad 32 */
  kTopSenchaPinmuxMioOutIoc11 = 33, /**< MIO Pad 33 */
  kTopSenchaPinmuxMioOutIoc12 = 34, /**< MIO Pad 34 */
  kTopSenchaPinmuxMioOutIor0 = 35, /**< MIO Pad 35 */
  kTopSenchaPinmuxMioOutIor1 = 36, /**< MIO Pad 36 */
  kTopSenchaPinmuxMioOutIor2 = 37, /**< MIO Pad 37 */
  kTopSenchaPinmuxMioOutIor3 = 38, /**< MIO Pad 38 */
  kTopSenchaPinmuxMioOutIor4 = 39, /**< MIO Pad 39 */
  kTopSenchaPinmuxMioOutIor5 = 40, /**< MIO Pad 40 */
  kTopSenchaPinmuxMioOutIor6 = 41, /**< MIO Pad 41 */
  kTopSenchaPinmuxMioOutIor7 = 42, /**< MIO Pad 42 */
  kTopSenchaPinmuxMioOutIor10 = 43, /**< MIO Pad 43 */
  kTopSenchaPinmuxMioOutIor11 = 44, /**< MIO Pad 44 */
  kTopSenchaPinmuxMioOutIor12 = 45, /**< MIO Pad 45 */
  kTopSenchaPinmuxMioOutIor13 = 46, /**< MIO Pad 46 */
  kTopSenchaPinmuxMioOutIod0 = 47, /**< MIO Pad 47 */
  kTopSenchaPinmuxMioOutIod1 = 48, /**< MIO Pad 48 */
  kTopSenchaPinmuxMioOutIod2 = 49, /**< MIO Pad 49 */
  kTopSenchaPinmuxMioOutIod3 = 50, /**< MIO Pad 50 */
  kTopSenchaPinmuxMioOutIod4 = 51, /**< MIO Pad 51 */
  kTopSenchaPinmuxMioOutIod5 = 52, /**< MIO Pad 52 */
  kTopSenchaPinmuxMioOutLast = 52, /**< \internal Last valid mio output */
} top_sencha_pinmux_mio_out_t;

/**
 * Pinmux Peripheral Output Selector.
 */
typedef enum top_sencha_pinmux_outsel {
  kTopSenchaPinmuxOutselConstantZero = 0, /**< Tie constantly to zero */
  kTopSenchaPinmuxOutselConstantOne = 1, /**< Tie constantly to one */
  kTopSenchaPinmuxOutselConstantHighZ = 2, /**< Tie constantly to high-Z */
  kTopSenchaPinmuxOutselGpioGpio0 = 3, /**< Peripheral Output 0 */
  kTopSenchaPinmuxOutselGpioGpio1 = 4, /**< Peripheral Output 1 */
  kTopSenchaPinmuxOutselGpioGpio2 = 5, /**< Peripheral Output 2 */
  kTopSenchaPinmuxOutselGpioGpio3 = 6, /**< Peripheral Output 3 */
  kTopSenchaPinmuxOutselGpioGpio4 = 7, /**< Peripheral Output 4 */
  kTopSenchaPinmuxOutselGpioGpio5 = 8, /**< Peripheral Output 5 */
  kTopSenchaPinmuxOutselGpioGpio6 = 9, /**< Peripheral Output 6 */
  kTopSenchaPinmuxOutselGpioGpio7 = 10, /**< Peripheral Output 7 */
  kTopSenchaPinmuxOutselGpioGpio8 = 11, /**< Peripheral Output 8 */
  kTopSenchaPinmuxOutselGpioGpio9 = 12, /**< Peripheral Output 9 */
  kTopSenchaPinmuxOutselGpioGpio10 = 13, /**< Peripheral Output 10 */
  kTopSenchaPinmuxOutselGpioGpio11 = 14, /**< Peripheral Output 11 */
  kTopSenchaPinmuxOutselGpioGpio12 = 15, /**< Peripheral Output 12 */
  kTopSenchaPinmuxOutselGpioGpio13 = 16, /**< Peripheral Output 13 */
  kTopSenchaPinmuxOutselGpioGpio14 = 17, /**< Peripheral Output 14 */
  kTopSenchaPinmuxOutselGpioGpio15 = 18, /**< Peripheral Output 15 */
  kTopSenchaPinmuxOutselGpioGpio16 = 19, /**< Peripheral Output 16 */
  kTopSenchaPinmuxOutselGpioGpio17 = 20, /**< Peripheral Output 17 */
  kTopSenchaPinmuxOutselGpioGpio18 = 21, /**< Peripheral Output 18 */
  kTopSenchaPinmuxOutselGpioGpio19 = 22, /**< Peripheral Output 19 */
  kTopSenchaPinmuxOutselGpioGpio20 = 23, /**< Peripheral Output 20 */
  kTopSenchaPinmuxOutselGpioGpio21 = 24, /**< Peripheral Output 21 */
  kTopSenchaPinmuxOutselGpioGpio22 = 25, /**< Peripheral Output 22 */
  kTopSenchaPinmuxOutselGpioGpio23 = 26, /**< Peripheral Output 23 */
  kTopSenchaPinmuxOutselGpioGpio24 = 27, /**< Peripheral Output 24 */
  kTopSenchaPinmuxOutselGpioGpio25 = 28, /**< Peripheral Output 25 */
  kTopSenchaPinmuxOutselGpioGpio26 = 29, /**< Peripheral Output 26 */
  kTopSenchaPinmuxOutselGpioGpio27 = 30, /**< Peripheral Output 27 */
  kTopSenchaPinmuxOutselGpioGpio28 = 31, /**< Peripheral Output 28 */
  kTopSenchaPinmuxOutselGpioGpio29 = 32, /**< Peripheral Output 29 */
  kTopSenchaPinmuxOutselGpioGpio30 = 33, /**< Peripheral Output 30 */
  kTopSenchaPinmuxOutselGpioGpio31 = 34, /**< Peripheral Output 31 */
  kTopSenchaPinmuxOutselI2c0Sda = 35, /**< Peripheral Output 32 */
  kTopSenchaPinmuxOutselI2c0Scl = 36, /**< Peripheral Output 33 */
  kTopSenchaPinmuxOutselI2c1Sda = 37, /**< Peripheral Output 34 */
  kTopSenchaPinmuxOutselI2c1Scl = 38, /**< Peripheral Output 35 */
  kTopSenchaPinmuxOutselI2c2Sda = 39, /**< Peripheral Output 36 */
  kTopSenchaPinmuxOutselI2c2Scl = 40, /**< Peripheral Output 37 */
  kTopSenchaPinmuxOutselCamI2cSda = 41, /**< Peripheral Output 38 */
  kTopSenchaPinmuxOutselCamI2cScl = 42, /**< Peripheral Output 39 */
  kTopSenchaPinmuxOutselSpiHost1Sd0 = 43, /**< Peripheral Output 40 */
  kTopSenchaPinmuxOutselSpiHost1Sd1 = 44, /**< Peripheral Output 41 */
  kTopSenchaPinmuxOutselSpiHost1Sd2 = 45, /**< Peripheral Output 42 */
  kTopSenchaPinmuxOutselSpiHost1Sd3 = 46, /**< Peripheral Output 43 */
  kTopSenchaPinmuxOutselSpiHost2Sd0 = 47, /**< Peripheral Output 44 */
  kTopSenchaPinmuxOutselSpiHost2Sd1 = 48, /**< Peripheral Output 45 */
  kTopSenchaPinmuxOutselSpiHost2Sd2 = 49, /**< Peripheral Output 46 */
  kTopSenchaPinmuxOutselSpiHost2Sd3 = 50, /**< Peripheral Output 47 */
  kTopSenchaPinmuxOutselUart0Tx = 51, /**< Peripheral Output 48 */
  kTopSenchaPinmuxOutselUart1Tx = 52, /**< Peripheral Output 49 */
  kTopSenchaPinmuxOutselUart2Tx = 53, /**< Peripheral Output 50 */
  kTopSenchaPinmuxOutselSmcUartTx = 54, /**< Peripheral Output 51 */
  kTopSenchaPinmuxOutselCamCtrlCamTrig = 55, /**< Peripheral Output 52 */
  kTopSenchaPinmuxOutselI2s0RxSclk = 56, /**< Peripheral Output 53 */
  kTopSenchaPinmuxOutselI2s0RxWs = 57, /**< Peripheral Output 54 */
  kTopSenchaPinmuxOutselI2s0TxSclk = 58, /**< Peripheral Output 55 */
  kTopSenchaPinmuxOutselI2s0TxWs = 59, /**< Peripheral Output 56 */
  kTopSenchaPinmuxOutselI2s0TxSd = 60, /**< Peripheral Output 57 */
  kTopSenchaPinmuxOutselPattgenPda0Tx = 61, /**< Peripheral Output 58 */
  kTopSenchaPinmuxOutselPattgenPcl0Tx = 62, /**< Peripheral Output 59 */
  kTopSenchaPinmuxOutselPattgenPda1Tx = 63, /**< Peripheral Output 60 */
  kTopSenchaPinmuxOutselPattgenPcl1Tx = 64, /**< Peripheral Output 61 */
  kTopSenchaPinmuxOutselSpiHost1Sck = 65, /**< Peripheral Output 62 */
  kTopSenchaPinmuxOutselSpiHost1Csb = 66, /**< Peripheral Output 63 */
  kTopSenchaPinmuxOutselSpiHost2Sck = 67, /**< Peripheral Output 64 */
  kTopSenchaPinmuxOutselSpiHost2Csb = 68, /**< Peripheral Output 65 */
  kTopSenchaPinmuxOutselFlashCtrlTdo = 69, /**< Peripheral Output 66 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut0 = 70, /**< Peripheral Output 67 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut1 = 71, /**< Peripheral Output 68 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut2 = 72, /**< Peripheral Output 69 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut3 = 73, /**< Peripheral Output 70 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut4 = 74, /**< Peripheral Output 71 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut5 = 75, /**< Peripheral Output 72 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut6 = 76, /**< Peripheral Output 73 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut7 = 77, /**< Peripheral Output 74 */
  kTopSenchaPinmuxOutselSensorCtrlAstDebugOut8 = 78, /**< Peripheral Output 75 */
  kTopSenchaPinmuxOutselPwmAonPwm0 = 79, /**< Peripheral Output 76 */
  kTopSenchaPinmuxOutselPwmAonPwm1 = 80, /**< Peripheral Output 77 */
  kTopSenchaPinmuxOutselPwmAonPwm2 = 81, /**< Peripheral Output 78 */
  kTopSenchaPinmuxOutselPwmAonPwm3 = 82, /**< Peripheral Output 79 */
  kTopSenchaPinmuxOutselPwmAonPwm4 = 83, /**< Peripheral Output 80 */
  kTopSenchaPinmuxOutselPwmAonPwm5 = 84, /**< Peripheral Output 81 */
  kTopSenchaPinmuxOutselOtpCtrlTest0 = 85, /**< Peripheral Output 82 */
  kTopSenchaPinmuxOutselSysrstCtrlAonBatDisable = 86, /**< Peripheral Output 83 */
  kTopSenchaPinmuxOutselSysrstCtrlAonKey0Out = 87, /**< Peripheral Output 84 */
  kTopSenchaPinmuxOutselSysrstCtrlAonKey1Out = 88, /**< Peripheral Output 85 */
  kTopSenchaPinmuxOutselSysrstCtrlAonKey2Out = 89, /**< Peripheral Output 86 */
  kTopSenchaPinmuxOutselSysrstCtrlAonPwrbOut = 90, /**< Peripheral Output 87 */
  kTopSenchaPinmuxOutselSysrstCtrlAonZ3Wakeup = 91, /**< Peripheral Output 88 */
  kTopSenchaPinmuxOutselLast = 91, /**< \internal Last valid outsel value */
} top_sencha_pinmux_outsel_t;

/**
 * Dedicated Pad Selects
 */
typedef enum top_sencha_direct_pads {
  kTopSenchaDirectPadsUsbdevUsbDp = 0, /**<  */
  kTopSenchaDirectPadsUsbdevUsbDn = 1, /**<  */
  kTopSenchaDirectPadsSpiHost0Sd0 = 2, /**<  */
  kTopSenchaDirectPadsSpiHost0Sd1 = 3, /**<  */
  kTopSenchaDirectPadsSpiHost0Sd2 = 4, /**<  */
  kTopSenchaDirectPadsSpiHost0Sd3 = 5, /**<  */
  kTopSenchaDirectPadsSpiDeviceSd0 = 6, /**<  */
  kTopSenchaDirectPadsSpiDeviceSd1 = 7, /**<  */
  kTopSenchaDirectPadsSpiDeviceSd2 = 8, /**<  */
  kTopSenchaDirectPadsSpiDeviceSd3 = 9, /**<  */
  kTopSenchaDirectPadsSysrstCtrlAonEcRstL = 10, /**<  */
  kTopSenchaDirectPadsSysrstCtrlAonFlashWpL = 11, /**<  */
  kTopSenchaDirectPadsSpiDeviceSck = 12, /**<  */
  kTopSenchaDirectPadsSpiDeviceCsb = 13, /**<  */
  kTopSenchaDirectPadsSpiHost0Sck = 14, /**<  */
  kTopSenchaDirectPadsSpiHost0Csb = 15, /**<  */
  kTopSenchaDirectPadsLast = 15, /**< \internal Last valid direct pad */
} top_sencha_direct_pads_t;

/**
 * Muxed Pad Selects
 */
typedef enum top_sencha_muxed_pads {
  kTopSenchaMuxedPadsIoa0 = 0, /**<  */
  kTopSenchaMuxedPadsIoa1 = 1, /**<  */
  kTopSenchaMuxedPadsIoa2 = 2, /**<  */
  kTopSenchaMuxedPadsIoa3 = 3, /**<  */
  kTopSenchaMuxedPadsIoa4 = 4, /**<  */
  kTopSenchaMuxedPadsIoa5 = 5, /**<  */
  kTopSenchaMuxedPadsIoa6 = 6, /**<  */
  kTopSenchaMuxedPadsIoa7 = 7, /**<  */
  kTopSenchaMuxedPadsIoa8 = 8, /**<  */
  kTopSenchaMuxedPadsIob0 = 9, /**<  */
  kTopSenchaMuxedPadsIob1 = 10, /**<  */
  kTopSenchaMuxedPadsIob2 = 11, /**<  */
  kTopSenchaMuxedPadsIob3 = 12, /**<  */
  kTopSenchaMuxedPadsIob4 = 13, /**<  */
  kTopSenchaMuxedPadsIob5 = 14, /**<  */
  kTopSenchaMuxedPadsIob6 = 15, /**<  */
  kTopSenchaMuxedPadsIob7 = 16, /**<  */
  kTopSenchaMuxedPadsIob8 = 17, /**<  */
  kTopSenchaMuxedPadsIob9 = 18, /**<  */
  kTopSenchaMuxedPadsIob10 = 19, /**<  */
  kTopSenchaMuxedPadsIob11 = 20, /**<  */
  kTopSenchaMuxedPadsIob12 = 21, /**<  */
  kTopSenchaMuxedPadsIoc0 = 22, /**<  */
  kTopSenchaMuxedPadsIoc1 = 23, /**<  */
  kTopSenchaMuxedPadsIoc2 = 24, /**<  */
  kTopSenchaMuxedPadsIoc3 = 25, /**<  */
  kTopSenchaMuxedPadsIoc4 = 26, /**<  */
  kTopSenchaMuxedPadsIoc5 = 27, /**<  */
  kTopSenchaMuxedPadsIoc6 = 28, /**<  */
  kTopSenchaMuxedPadsIoc7 = 29, /**<  */
  kTopSenchaMuxedPadsIoc8 = 30, /**<  */
  kTopSenchaMuxedPadsIoc9 = 31, /**<  */
  kTopSenchaMuxedPadsIoc10 = 32, /**<  */
  kTopSenchaMuxedPadsIoc11 = 33, /**<  */
  kTopSenchaMuxedPadsIoc12 = 34, /**<  */
  kTopSenchaMuxedPadsIor0 = 35, /**<  */
  kTopSenchaMuxedPadsIor1 = 36, /**<  */
  kTopSenchaMuxedPadsIor2 = 37, /**<  */
  kTopSenchaMuxedPadsIor3 = 38, /**<  */
  kTopSenchaMuxedPadsIor4 = 39, /**<  */
  kTopSenchaMuxedPadsIor5 = 40, /**<  */
  kTopSenchaMuxedPadsIor6 = 41, /**<  */
  kTopSenchaMuxedPadsIor7 = 42, /**<  */
  kTopSenchaMuxedPadsIor10 = 43, /**<  */
  kTopSenchaMuxedPadsIor11 = 44, /**<  */
  kTopSenchaMuxedPadsIor12 = 45, /**<  */
  kTopSenchaMuxedPadsIor13 = 46, /**<  */
  kTopSenchaMuxedPadsIod0 = 47, /**<  */
  kTopSenchaMuxedPadsIod1 = 48, /**<  */
  kTopSenchaMuxedPadsIod2 = 49, /**<  */
  kTopSenchaMuxedPadsIod3 = 50, /**<  */
  kTopSenchaMuxedPadsIod4 = 51, /**<  */
  kTopSenchaMuxedPadsIod5 = 52, /**<  */
  kTopSenchaMuxedPadsLast = 52, /**< \internal Last valid muxed pad */
} top_sencha_muxed_pads_t;

/**
 * Power Manager Wakeup Signals
 */
typedef enum top_sencha_power_manager_wake_ups {
  kTopSenchaPowerManagerWakeUpsSysrstCtrlAonWkupReq = 0, /**<  */
  kTopSenchaPowerManagerWakeUpsAdcCtrlAonWkupReq = 1, /**<  */
  kTopSenchaPowerManagerWakeUpsPinmuxAonPinWkupReq = 2, /**<  */
  kTopSenchaPowerManagerWakeUpsPinmuxAonUsbWkupReq = 3, /**<  */
  kTopSenchaPowerManagerWakeUpsAonTimerAonWkupReq = 4, /**<  */
  kTopSenchaPowerManagerWakeUpsSensorCtrlWkupReq = 5, /**<  */
  kTopSenchaPowerManagerWakeUpsLast = 5, /**< \internal Last valid pwrmgr wakeup signal */
} top_sencha_power_manager_wake_ups_t;

/**
 * Reset Manager Software Controlled Resets
 */
typedef enum top_sencha_reset_manager_sw_resets {
  kTopSenchaResetManagerSwResetsSpiDevice = 0, /**<  */
  kTopSenchaResetManagerSwResetsSpiHost0 = 1, /**<  */
  kTopSenchaResetManagerSwResetsSpiHost1 = 2, /**<  */
  kTopSenchaResetManagerSwResetsSpiHost2 = 3, /**<  */
  kTopSenchaResetManagerSwResetsUsb = 4, /**<  */
  kTopSenchaResetManagerSwResetsUsbAon = 5, /**<  */
  kTopSenchaResetManagerSwResetsI2c0 = 6, /**<  */
  kTopSenchaResetManagerSwResetsI2c1 = 7, /**<  */
  kTopSenchaResetManagerSwResetsI2c2 = 8, /**<  */
  kTopSenchaResetManagerSwResetsSmc = 9, /**<  */
  kTopSenchaResetManagerSwResetsMl = 10, /**<  */
  kTopSenchaResetManagerSwResetsCamI2c = 11, /**<  */
  kTopSenchaResetManagerSwResetsVideo = 12, /**<  */
  kTopSenchaResetManagerSwResetsAudio = 13, /**<  */
  kTopSenchaResetManagerSwResetsLast = 13, /**< \internal Last valid rstmgr software reset request */
} top_sencha_reset_manager_sw_resets_t;

/**
 * Power Manager Reset Request Signals
 */
typedef enum top_sencha_power_manager_reset_requests {
  kTopSenchaPowerManagerResetRequestsSysrstCtrlAonRstReq = 0, /**<  */
  kTopSenchaPowerManagerResetRequestsAonTimerAonAonTimerRstReq = 1, /**<  */
  kTopSenchaPowerManagerResetRequestsLast = 1, /**< \internal Last valid pwrmgr reset_request signal */
} top_sencha_power_manager_reset_requests_t;

/**
 * Clock Manager Software-Controlled ("Gated") Clocks.
 *
 * The Software has full control over these clocks.
 */
typedef enum top_sencha_gateable_clocks {
  kTopSenchaGateableClocksIoDiv4Peri = 0, /**< Clock clk_io_div4_peri in group peri */
  kTopSenchaGateableClocksIoDiv2Peri = 1, /**< Clock clk_io_div2_peri in group peri */
  kTopSenchaGateableClocksIoPeri = 2, /**< Clock clk_io_peri in group peri */
  kTopSenchaGateableClocksUsbPeri = 3, /**< Clock clk_usb_peri in group peri */
  kTopSenchaGateableClocksVideoPeri = 4, /**< Clock clk_video_peri in group peri */
  kTopSenchaGateableClocksMlPeri = 5, /**< Clock clk_ml_peri in group peri */
  kTopSenchaGateableClocksAudioPeri = 6, /**< Clock clk_audio_peri in group peri */
  kTopSenchaGateableClocksSmcPeri = 7, /**< Clock clk_smc_peri in group peri */
  kTopSenchaGateableClocksLast = 7, /**< \internal Last Valid Gateable Clock */
} top_sencha_gateable_clocks_t;

/**
 * Clock Manager Software-Hinted Clocks.
 *
 * The Software has partial control over these clocks. It can ask them to stop,
 * but the clock manager is in control of whether the clock actually is stopped.
 */
typedef enum top_sencha_hintable_clocks {
  kTopSenchaHintableClocksMainAes = 0, /**< Clock clk_main_aes in group trans */
  kTopSenchaHintableClocksMainHmac = 1, /**< Clock clk_main_hmac in group trans */
  kTopSenchaHintableClocksMainKmac = 2, /**< Clock clk_main_kmac in group trans */
  kTopSenchaHintableClocksMainOtbn = 3, /**< Clock clk_main_otbn in group trans */
  kTopSenchaHintableClocksLast = 3, /**< \internal Last Valid Hintable Clock */
} top_sencha_hintable_clocks_t;

/**
 * MMIO Region
 *
 * MMIO region excludes any memory that is separate from the module
 * configuration space, i.e. ROM, main SRAM, and flash are excluded but
 * retention SRAM, spi_device memory, or usbdev memory are included.
 */
#define TOP_SENCHA_MMIO_BASE_ADDR 0x40000000u
#define TOP_SENCHA_MMIO_SIZE_BYTES 0x28000000u

// Header Extern Guard
#ifdef __cplusplus
}  // extern "C"
#endif

#endif  // MATCHA_HW_TOP_SENCHA_SW_AUTOGEN_TOP_SENCHA_H_
