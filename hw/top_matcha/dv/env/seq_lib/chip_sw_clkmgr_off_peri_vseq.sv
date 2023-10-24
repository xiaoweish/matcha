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

class chip_sw_clkmgr_off_peri_vseq extends chip_sw_base_vseq;
  `uvm_object_utils(chip_sw_clkmgr_off_peri_vseq)

  `uvm_object_new

  localparam uint SampTimeNS = 2; // Sample time
  localparam uint NumOfSamples = 100000;
  localparam string ClkIoDiv2Path = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_io_div2_peri";
  localparam string ClkIoDiv2SwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_io_div2_peri_sw_en";
  localparam string ClkVideoPath = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_video_peri";
  localparam string ClkVideoSwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_video_peri_sw_en";
  localparam string ClkAudioPath = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_audio_peri";
  localparam string ClkAudioSwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_audio_peri_sw_en";
  localparam string ClkSmcPath = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_smc_peri";
  localparam string ClkSmcSwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_smc_peri_sw_en";


  virtual task body();
    super.body();

    // Wait until we reach the SW test state.
    `DV_WAIT(cfg.sw_test_status_vif.sw_test_status == SwTestStatusInTest)

    // Run the clkmgr peri off tests.
    clk_io_div2_peri_off_test();
    clk_video_peri_off_test();
    clk_audio_peri_off_test();
    clk_smc_peri_off_test();

  endtask

  virtual task clk_io_div2_peri_off_test();
    bit retval = 1;

    `DV_WAIT(cfg.sw_logger_vif.printed_log == "Testing peripheral clock 1");
    #100us;
    `DV_CHECK(uvm_hdl_read(ClkIoDiv2SwEnPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("Sw enable signal for clk_io_div2 has wrong value"));
    `DV_CHECK(uvm_hdl_read(ClkIoDiv2Path, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("clk_io_div2 has wrong value"));
    for (int i=0; i<NumOfSamples; i++) begin
      #(SampTimeNS * 1ns);
      `DV_CHECK(uvm_hdl_read(ClkIoDiv2Path, retval));
      if (retval !== 1'b0)
        `uvm_error(`gfn, $sformatf("clk_io_div2 has wrong value"));
    end
  endtask

  virtual task clk_video_peri_off_test();
    bit retval = 1;

    `DV_WAIT(cfg.sw_logger_vif.printed_log == "Testing peripheral clock 4");
    #100us;
    `DV_CHECK(uvm_hdl_read(ClkVideoSwEnPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("Sw enable signal for clk_video has wrong value"));
    `DV_CHECK(uvm_hdl_read(ClkVideoPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("clk_video has wrong value"));
    for (int i=0; i<NumOfSamples; i++) begin
      #(SampTimeNS * 1ns);
      `DV_CHECK(uvm_hdl_read(ClkVideoPath, retval));
      if (retval !== 1'b0)
        `uvm_error(`gfn, $sformatf("clk_video has wrong value"));
    end
  endtask

  virtual task clk_audio_peri_off_test();
    bit retval = 1;

    `DV_WAIT(cfg.sw_logger_vif.printed_log == "Testing peripheral clock 6");
    #100us;
    `DV_CHECK(uvm_hdl_read(ClkAudioSwEnPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("Sw enable signal for clk_audio has wrong value"));
    `DV_CHECK(uvm_hdl_read(ClkAudioPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("clk_audio has wrong value"));
    for (int i=0; i<NumOfSamples; i++) begin
      #(SampTimeNS * 1ns);
      `DV_CHECK(uvm_hdl_read(ClkAudioPath, retval));
      if (retval !== 1'b0)
        `uvm_error(`gfn, $sformatf("clk_audio has wrong value"));
    end
  endtask

  virtual task clk_smc_peri_off_test();
    bit retval = 1;

    `DV_WAIT(cfg.sw_logger_vif.printed_log == "Testing peripheral clock 7");
    #100us;
    `DV_CHECK(uvm_hdl_read(ClkSmcSwEnPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("Sw enable signal for clk_smc has wrong value"));
    `DV_CHECK(uvm_hdl_read(ClkSmcPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("clk_smc has wrong value"));
    for (int i=0; i<NumOfSamples; i++) begin
      #(SampTimeNS * 1ns);
      `DV_CHECK(uvm_hdl_read(ClkSmcPath, retval));
      if (retval !== 1'b0)
        `uvm_error(`gfn, $sformatf("clk_smc has wrong value"));
    end
  endtask

endclass : chip_sw_clkmgr_off_peri_vseq
