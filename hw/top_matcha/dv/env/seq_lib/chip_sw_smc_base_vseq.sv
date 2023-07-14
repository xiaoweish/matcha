// Copyright 2023 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class chip_sw_smc_base_vseq extends chip_sw_base_vseq;
  `uvm_object_utils(chip_sw_smc_base_vseq)

  `uvm_object_new

  virtual task cpu_init();
    super.cpu_init();

   `uvm_info(`gfn, "Starting SMC cpu_init", UVM_MEDIUM)

    foreach (cfg.sw_images[i]) begin
      if (i inside {SwTypeSmc}) begin
        cfg.sw_smc_logger_vif.add_sw_log_db(cfg.sw_images[i]);
      end
    end
    cfg.sw_smc_logger_vif.sw_log_addr = SW_DV_SMC_LOG_ADDR;
    cfg.sw_smc_logger_vif.write_sw_logs_to_file = cfg.write_sw_logs_to_file;
    cfg.sw_smc_logger_vif.ready();

    // Initialize the sw test status.
    cfg.sw_smc_test_status_vif.sw_test_status_addr = SW_DV_SMC_TEST_STATUS_ADDR;

    // SMC RAM sw image load
    if (cfg.sw_images.exists(SwTypeSmc)) begin
      cfg.mem_bkdr_util_h[Smc_ram].load_mem_from_file(
            {cfg.sw_images[SwTypeSmc], ".32.vmem"});
    end

    `uvm_info(`gfn, "SMC cpu_init completed", UVM_MEDIUM)
  endtask

  virtual task body();
    cfg.sw_smc_test_status_vif.set_num_iterations(num_trans);
    // Initialize the CPU to kick off the sw test. TODO: Should be called in pre_start() instead.
    cpu_init();
  endtask

  virtual task wait_for_sw_test_done();
   `uvm_info(`gfn, "Waiting for the SW test to finish", UVM_MEDIUM)
    fork
      begin: isolation_thread
        fork
          wait (cfg.sw_smc_test_status_vif.sw_test_done);
          #(cfg.sw_test_timeout_ns * 1ns);
        join_any
        disable fork;
        log_sw_test_status();
      end: isolation_thread
    join
  endtask

  virtual function void log_sw_test_status();
    case (cfg.sw_smc_test_status_vif.sw_test_status)
      SwTestStatusPassed: `uvm_info(`gfn, "SW TEST PASSED!", UVM_LOW)
      SwTestStatusFailed: `uvm_error(`gfn, "SW TEST FAILED!")
      default: begin
        // If the SW test has not reached the passed / failed state, then it timed out.
        `uvm_error(`gfn, $sformatf("SW TEST TIMED OUT. STATE: %0s, TIMEOUT = %0d ns\n",
            cfg.sw_smc_test_status_vif.sw_test_status.name(), cfg.sw_test_timeout_ns))
      end
    endcase
  endfunction

endclass
