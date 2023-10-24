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

class chip_sw_clkmgr_off_gateable_clk_vseq extends chip_sw_base_vseq;
  `uvm_object_utils(chip_sw_clkmgr_off_gateable_clk_vseq)

  `uvm_object_new

  localparam uint SampTimeNS = 2; // Sample time
  localparam uint NumOfSamples = 100000;
  localparam string ClkVideoPath = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_video_peri";
  localparam string ClkVideoSwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_video_peri_sw_en";
  localparam string ClkMlPath = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_ml_peri";
  localparam string ClkMlSwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_ml_peri_sw_en";
  localparam string ClkAudioPath = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_audio_peri";
  localparam string ClkAudioSwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_audio_peri_sw_en";
  localparam string ClkSmcPath = "tb.dut.top_matcha.u_clkmgr_aon.clocks_o.clk_smc_peri";
  localparam string ClkSmcSwEnPath = "tb.dut.top_matcha.u_clkmgr_aon.clk_smc_peri_sw_en";

  int unsigned clk_idx;
  string ClkPath;
  string ClkSwEnPath;

  virtual task body();
    super.body();

    // Set clock paths based on clk_idx
    // Use plusarg '+clk_idx' to specify the gated clock
    void'($value$plusargs("clk_idx=%0d", clk_idx));
    case(clk_idx)
      4: begin
        ClkPath = ClkVideoPath;
        ClkSwEnPath = ClkVideoSwEnPath;
      end
      5: begin
        ClkPath = ClkMlPath;
        ClkSwEnPath = ClkMlSwEnPath;
      end
      6: begin
        ClkPath = ClkAudioPath;
        ClkSwEnPath = ClkAudioSwEnPath;
      end
      7: begin
        ClkPath = ClkSmcPath;
        ClkSwEnPath = ClkSmcSwEnPath;
      end
      default:
        `uvm_error(`gfn, $sformatf("Unsupported clk_idx: %0d\n", clk_idx))
    endcase

    // Wait until we reach the SW test state.
    `DV_WAIT(cfg.sw_test_status_vif.sw_test_status == SwTestStatusInTest)

    // Run the clkmgr peri off tests.
    gateable_clk_off_test();

  endtask

  virtual task gateable_clk_off_test();
    bit retval = 1;

    `DV_WAIT(cfg.sw_logger_vif.printed_log == "Testing gateable clock ...");
    #100us;
    `DV_CHECK(uvm_hdl_read(ClkSwEnPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("Sw enable signal for gated clock has wrong value"));
    `DV_CHECK(uvm_hdl_read(ClkPath, retval));
    if (retval !== 1'b0)
      `uvm_error(`gfn, $sformatf("gated clock has wrong value"));
    for (int i=0; i<NumOfSamples; i++) begin
      #(SampTimeNS * 1ns);
      `DV_CHECK(uvm_hdl_read(ClkPath, retval));
      if (retval !== 1'b0)
        `uvm_error(`gfn, $sformatf("gated clock has wrong value"));
    end
  endtask

endclass : chip_sw_clkmgr_off_gateable_clk_vseq
