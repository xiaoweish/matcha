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

class chip_sw_all_escalation_resets_vseq extends chip_sw_base_vseq;
  `uvm_object_utils(chip_sw_all_escalation_resets_vseq)

  `uvm_object_new

  // This associates a regex used to match the instance path and an alert number.
  typedef struct {
    string ip_inst_regex;
    byte alert_num;
  } ip_fatal_alert_t;

  ip_fatal_alert_t ip_alerts[] = '{
    '{"*adc_ctrl*prim_reg_we_check*", TopMatchaAlertIdAdcCtrlAonFatalFault},
    '{"*aes*prim_reg_we_check*", TopMatchaAlertIdAesFatalFault},
    '{"*aon_timer*prim_reg_we_check*", TopMatchaAlertIdAonTimerAonFatalFault},
    '{"*clkmgr*prim_reg_we_check*", TopMatchaAlertIdClkmgrAonFatalFault},
    '{"*csrng*prim_reg_we_check*", TopMatchaAlertIdCsrngFatalAlert},
    '{"*edn0*prim_reg_we_check*", TopMatchaAlertIdEdn0FatalAlert},
    '{"*edn1*prim_reg_we_check*", TopMatchaAlertIdEdn1FatalAlert},
    '{"*entropy_src*prim_reg_we_check*", TopMatchaAlertIdEntropySrcFatalAlert},
    '{"*flash_ctrl*prim_reg_we_check*", TopMatchaAlertIdFlashCtrlFatalStdErr},
    // test u_eflash.u_flash alert TopMatchaAlertIdFlashCtrlFatalErr is implemented in the
    // `chip_sw_flash_host_gnt_err_inj_vseq` sequence.
    // TODO TopMatchaAlertIdFlashCtrlFatalPrimFlashAlert.
    '{"*gpio*prim_reg_we_check*", TopMatchaAlertIdGpioFatalFault},
    '{"*hmac*prim_reg_we_check*", TopMatchaAlertIdHmacFatalFault},
    '{"*i2c0*prim_reg_we_check*", TopMatchaAlertIdI2c0FatalFault},
    '{"*i2c1*prim_reg_we_check*", TopMatchaAlertIdI2c1FatalFault},
    '{"*i2c2*prim_reg_we_check*", TopMatchaAlertIdI2c2FatalFault},
    '{"*keymgr*prim_reg_we_check*", TopMatchaAlertIdKeymgrFatalFaultErr},
    '{"*kmac*prim_reg_we_check*", TopMatchaAlertIdKmacFatalFaultErr},
    // TODO TopMatchaAlertIdLcCtrlFatalProgError: done in sw/device/tests/sim_dv/lc_ctrl_program_error.c?
    '{"*lc_ctrl*state_regs*", TopMatchaAlertIdLcCtrlFatalStateError},
    '{"*lc_ctrl*prim_reg_we_check*", TopMatchaAlertIdLcCtrlFatalBusIntegError},
    '{"*otbn*prim_reg_we_check*", TopMatchaAlertIdOtbnFatal},
    // TopMatchaAlertIdOtpCtrlFatalMacroError: done in chip_sw_otp_ctrl_escalation_vseq
    '{"*otp_ctrl.u_otp.*u_state_regs", TopMatchaAlertIdOtpCtrlFatalPrimOtpAlert},
    '{"*otp_ctrl*u_otp_ctrl_dai*", TopMatchaAlertIdOtpCtrlFatalCheckError},
    '{"*otp_ctrl*prim_reg_we_check*", TopMatchaAlertIdOtpCtrlFatalBusIntegError},
    '{"*pattgen*prim_reg_we_check*", TopMatchaAlertIdPattgenFatalFault},
    '{"*pinmux*prim_reg_we_check*", TopMatchaAlertIdPinmuxAonFatalFault},
    '{"*pwm*prim_reg_we_check*", TopMatchaAlertIdPwmAonFatalFault},
    '{"*pwrmgr*prim_reg_we_check*", TopMatchaAlertIdPwrmgrAonFatalFault},
    '{"*rom_ctrl*prim_reg_we_check*", TopMatchaAlertIdRomCtrlFatal},
    '{"*rstmgr*prim_reg_we_check*", TopMatchaAlertIdRstmgrAonFatalFault},
    // TopMatchaAlertIdRstmgrAonFatalCnstyFault cannot use this test.
    // TODO TopMatchaAlertIdRvCoreIbexFatalSwErr
    '{"*rv_core_ibex*prim_reg_we_check*", TopMatchaAlertIdRvCoreIbexSecFatalHwErr},
    '{"*rv_dm*prim_reg_we_check*", TopMatchaAlertIdRvDmFatalFault},
    '{"*rv_plic*prim_reg_we_check*", TopMatchaAlertIdRvPlicFatalFault},
    '{"*rv_timer*prim_reg_we_check*", TopMatchaAlertIdRvTimerFatalFault},
    '{"*sensor_ctrl*prim_reg_we_check*", TopMatchaAlertIdSensorCtrlFatalAlert},
    '{"*spi_device*prim_reg_we_check*", TopMatchaAlertIdSpiDeviceFatalFault},
    '{"*spi_host0*prim_reg_we_check*", TopMatchaAlertIdSpiHost0FatalFault},
    '{"*spi_host1*prim_reg_we_check*", TopMatchaAlertIdSpiHost1FatalFault},
    '{"*sram_ctrl_main*prim_reg_we_check*", TopMatchaAlertIdSramCtrlMainFatalError},
    '{"*sram_ctrl_ret*prim_reg_we_check*", TopMatchaAlertIdSramCtrlRetAonFatalError},
    '{"*sysrst_ctrl*prim_reg_we_check*", TopMatchaAlertIdSysrstCtrlAonFatalFault},
    '{"*uart0*prim_reg_we_check*", TopMatchaAlertIdUart0FatalFault},
    '{"*uart1*prim_reg_we_check*", TopMatchaAlertIdUart1FatalFault},
    '{"*uart2*prim_reg_we_check*", TopMatchaAlertIdUart2FatalFault},
    '{"*uart3*prim_reg_we_check*", TopMatchaAlertIdUart3FatalFault},
    '{"*usbdev*prim_reg_we_check*", TopMatchaAlertIdUsbdevFatalFault}
  };

  rand int ip_index;
  constraint ip_index_c {ip_index inside {[0 : ip_alerts.size() - 1]};}

  // Finds an entry in ip_alerts matching an ip and a security counter-measure by name.
  // It returns the index of the matching entry. It is fatal if no entry is found.
  function int get_ip_index_from_name(string ip_name, string sec_cm);
    string regex = {"*", ip_name, "*", sec_cm, "*"};
    foreach (ip_alerts[i]) begin
      if (ip_alerts[i].ip_inst_regex == regex) return i;
    end
    `uvm_error(`gfn, $sformatf("%0s does not have a matched ip_index", ip_name))
  endfunction

  virtual task body();
    sec_cm_pkg::sec_cm_base_if_proxy if_proxy;
    ip_fatal_alert_t ip_alert;
    bit [7:0] sw_alert_num[];
    string sec_cm;
    string actual_ip;
    bit show_proxies;

    if ($value$plusargs("inject_fatal_error_for_sec_cm=%s", sec_cm)) begin
      `uvm_info(`gfn, $sformatf("Will inject error on %0s interface", sec_cm), UVM_MEDIUM)
    end else sec_cm = "prim_reg_we_check";
    if ($value$plusargs("inject_fatal_error_for_ip=%s", actual_ip)) begin
      ip_index = get_ip_index_from_name(actual_ip, sec_cm);
    end else begin
      string excluded_ips[$];
      int excluded_ip_idxs[$];
      `DV_GET_QUEUE_PLUSARG(excluded_ips, avoid_inject_fatal_error_for_ips)
      foreach (excluded_ips[i]) begin
        excluded_ip_idxs.push_back(get_ip_index_from_name(excluded_ips[i], "prim_reg_we_check"));
      end
      `DV_CHECK_MEMBER_RANDOMIZE_WITH_FATAL(ip_index, !(ip_index inside {excluded_ip_idxs});)
    end

    if ($value$plusargs("show_proxies=%s", show_proxies)) begin
      if (show_proxies) begin
        foreach (sec_cm_pkg::sec_cm_if_proxy_q[i]) begin
          `uvm_info(`gfn, $sformatf(
                    "sec_cm type %0d at %s",
                    sec_cm_pkg::sec_cm_if_proxy_q[i].sec_cm_type,
                    sec_cm_pkg::sec_cm_if_proxy_q[i].path
                    ), UVM_MEDIUM)
        end
      end
    end
    ip_alert = ip_alerts[ip_index];

    // This sequence will trigger a fatal sec_cm failure.
    super.body();

    `uvm_info(`gfn, $sformatf(
              "Will inject fault for %s, expecting alert %0d",
              ip_alert.ip_inst_regex,
              ip_alert.alert_num
              ), UVM_MEDIUM)

    // Disable scoreboard tl error checks since we will trigger faults which cannot be predicted.
    cfg.en_scb_tl_err_chk = 0;

    // Let SW know the expected alert.
    sw_alert_num = {ip_alert.alert_num};
    sw_symbol_backdoor_overwrite("kExpectedAlertNumber", sw_alert_num);

    ip_alert = ip_alerts[ip_index];
    if_proxy = sec_cm_pkg::find_sec_cm_if_proxy(.path(ip_alert.ip_inst_regex), .is_regex(1));
    `DV_WAIT(cfg.sw_logger_vif.printed_log == "Ready for fault injection",
             "Timeout waiting for fault injection request.")

    `uvm_info(`gfn, $sformatf(
              "Injecting fault for IP %s, with alert %0d",
              ip_alert.ip_inst_regex,
              ip_alert.alert_num
              ), UVM_MEDIUM);
    if_proxy.inject_fault();
  endtask
endclass
