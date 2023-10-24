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

//
// Description: I2S core module
//

module i2s_core
    import i2s_pkg::*;
(
  input                  clk_i,
  input                  clk_audio_i,
  input                  rst_ni,

  input  i2s_reg_pkg::i2s_reg2hw_t reg2hw,
  output i2s_reg_pkg::i2s_hw2reg_t hw2reg,

  input                  rx_sd_i,
  output logic           rx_ws_o,
  output logic           rx_sclk_o,
  output logic           tx_sclk_o,
  output logic           tx_ws_o,
  output logic           tx_sd_o,

  output logic           intr_tx_watermark_o,
  output logic           intr_rx_watermark_o,
  output logic           intr_tx_empty_o,
  output logic           intr_rx_overflow_o
);

  import i2s_reg_pkg::*;

  localparam int NcoRxWidth = $bits(reg2hw.ctrl.nco_rx.q);
  localparam int NcoTxWidth = $bits(reg2hw.ctrl.nco_tx.q);

  logic   [SAMPLE_REG_WIDTH-1:0]  i2s_rdata;
  logic   [5:0]                   tx_fifo_depth, rx_fifo_depth;     //TODO: Update size
  logic   [5:0]                   rx_sclk_divide;         //WIP
  logic   [5:0]                   tx_sclk_divide;
  logic                           tx_enable, rx_enable;
  logic                           sys_loopback;
  logic                           i2s_fifo_rxrst, i2s_fifo_txrst;
  logic   [2:0]                   i2s_fifo_rxilvl;
  logic   [1:0]                   i2s_fifo_txilvl;
  logic   [SAMPLE_REG_WIDTH-1:0]  tx_fifo_data;
  logic                           tx_fifo_rready, tx_fifo_rvalid;
  logic                           tx_fifo_wready, tx_i2s_load;
  logic   [SAMPLE_REG_WIDTH-1:0]  rx_fifo_data;
  logic                           rx_fifo_wvalid, rx_fifo_rvalid;
  logic                           rx_fifo_wready;
  logic                           rx_in;
  logic                           event_tx_watermark, event_rx_watermark;
  logic                           event_tx_empty, event_rx_overflow;
  logic                           tx_watermark_d;
  logic                           rx_watermark_d;

  assign tx_enable                  = reg2hw.ctrl.tx.q;
  assign rx_enable                  = reg2hw.ctrl.rx.q;
  assign sys_loopback               = reg2hw.ctrl.slpbk.q;
  assign rx_sclk_divide             = reg2hw.ctrl.nco_rx.q;
  assign tx_sclk_divide             = reg2hw.ctrl.nco_tx.q;

  assign i2s_fifo_rxrst             = reg2hw.fifo_ctrl.rxrst.q & reg2hw.fifo_ctrl.rxrst.qe;
  assign i2s_fifo_txrst             = reg2hw.fifo_ctrl.txrst.q & reg2hw.fifo_ctrl.txrst.qe;
  assign i2s_fifo_rxilvl            = reg2hw.fifo_ctrl.rxilvl.q;
  assign i2s_fifo_txilvl            = reg2hw.fifo_ctrl.txilvl.q;

  assign hw2reg.rdata.d             = i2s_rdata;

  assign hw2reg.status.rxempty.d    = ~rx_fifo_rvalid;
  assign hw2reg.status.txempty.d    = ~tx_fifo_rvalid;
  assign hw2reg.status.rxfull.d     = ~rx_fifo_wready;
  assign hw2reg.status.txfull.d     = ~tx_fifo_wready;

  assign hw2reg.fifo_status.txlvl.d = tx_fifo_depth;
  assign hw2reg.fifo_status.rxlvl.d = rx_fifo_depth;

  // resets are self-clearing, so need to update FIFO_CTRL
  assign hw2reg.fifo_ctrl.rxilvl.de = 1'b0;
  assign hw2reg.fifo_ctrl.rxilvl.d  = 3'h0;
  assign hw2reg.fifo_ctrl.txilvl.de = 1'b0;
  assign hw2reg.fifo_ctrl.txilvl.d  = 2'h0;

  //////////////////////
  // TX Logic Divider //
  //////////////////////
  parameter int unsigned TX_SCLK_DIVIDE_W = $bits(tx_sclk_divide);
  logic [TX_SCLK_DIVIDE_W:0] tx_clk_div_cnt;
  logic tx_clk, tx_clk_prebuf, tx_clk_buf;

  always_ff @(posedge (clk_audio_i) or negedge (rst_ni)) begin
    if (!rst_ni) begin
      tx_clk            <= 0;
      tx_clk_div_cnt    <= 0;
    end else begin
      if (tx_clk_div_cnt == tx_sclk_divide - 1) begin
        tx_clk_div_cnt   <= 0;
        tx_clk           <= ~tx_clk;
      end else
        tx_clk_div_cnt <= tx_clk_div_cnt + 1;
    end
  end

  always_comb begin
    tx_clk_prebuf = (tx_sclk_divide == 'b0) ? clk_audio_i : tx_clk;
  end

  prim_clock_buf bufg_tx_audio_clk (
    .clk_i(tx_clk_prebuf),
    .clk_o(tx_clk_buf)
  );

  ////////////////
  //// TX Logic //
  ////////////////

  assign tx_fifo_rready             = tx_i2s_load & tx_enable;

  prim_fifo_async #(
    .Width(SAMPLE_REG_WIDTH),
    .Depth(FIFO_DEPTH)
  ) u_tx_fifo (
    .clk_wr_i (clk_i),
    .rst_wr_ni(~i2s_fifo_txrst),

    .clk_rd_i (tx_sclk_o),      // Gated in i2s_tx. Could use tx_clk_buf ungated clk.
    .rst_rd_ni(~i2s_fifo_txrst),

    .wvalid_i(reg2hw.wdata.qe),
    .wready_o(tx_fifo_wready),
    .wdata_i (reg2hw.wdata.q),

    .rvalid_o(tx_fifo_rvalid),  // Assigned to !empty in FIFO
    .rready_i(tx_fifo_rready),
    .rdata_o (tx_fifo_data),

    .wdepth_o(tx_fifo_depth),
    .rdepth_o()
  );

  i2s_tx #(
    .WordWidth(WORD_WIDTH),
    .TxDataRegWidth(SAMPLE_REG_WIDTH)
  ) i2s_tx (
    .clk_i          (tx_clk_buf),
    .rst_ni,
    .en_i           (tx_enable),
    .tx_fifo_data_i (tx_fifo_data),    //L top 16bits, R bottom 16 bits
    .tx_i2s_load_o  (tx_i2s_load),
    .word_select_o  (tx_ws_o),
    .sclk_o         (tx_sclk_o),     //TODO tx_sclk
    .serial_data_o  (tx_sd_o)
  );

  //////////////////////
  // RX Logic Divider //
  //////////////////////
  parameter int unsigned RX_SCLK_DIVIDE_W = $bits(rx_sclk_divide);
  logic [RX_SCLK_DIVIDE_W:0] rx_clk_div_cnt;
  logic rx_clk, rx_clk_prebuf, rx_clk_buf;

  always_ff @(posedge (clk_audio_i) or negedge (rst_ni)) begin
    if (!rst_ni) begin
      rx_clk            <= 0;
      rx_clk_div_cnt    <= 0;
    end else begin
      if (rx_clk_div_cnt == rx_sclk_divide - 1) begin
        rx_clk_div_cnt   <= 0;
        rx_clk           <= ~rx_clk;
      end else
        rx_clk_div_cnt <= rx_clk_div_cnt + 1;
    end
  end

  always_comb begin
    rx_clk_prebuf = (rx_sclk_divide == 'b0) ? clk_audio_i : rx_clk;
  end

  prim_clock_buf bufg_rx_audio_clk (
    .clk_i(rx_clk_prebuf),
    .clk_o(rx_clk_buf)
  );

  //////////////
  // RX Logic //
  //////////////

  //TODO(stefanhall@) tx not implemented. TX will hold SD high, so RX should expect all 1s if sys_loopback is set.
  assign rx_in = sys_loopback ? tx_sd_o : rx_sd_i;

  logic rx_channel;
  i2s_rx #(
    .WordWidth(WORD_WIDTH),
    .RxDataRegWidth(SAMPLE_REG_WIDTH)
  ) i2s_rx (
    .clk_i          (rx_clk_buf),
    .rst_ni,
    .en_i           (rx_enable),
    .data_o         (rx_fifo_data),
    .write_rx_fifo_o(rx_fifo_wvalid),
    .sclk_o         (rx_sclk_o),
    .word_select_o  (rx_ws_o),
    .serial_data_i  (rx_in)
  );

  prim_fifo_async #(
    .Width(SAMPLE_REG_WIDTH),
    .Depth(FIFO_DEPTH)
  ) u_rx_fifo (
    .clk_wr_i (rx_sclk_o),       // Gated in i2s_rx. Could use rx_clk_buf ungated clk.
    .rst_wr_ni(~i2s_fifo_rxrst),

    .clk_rd_i (clk_i),
    .rst_rd_ni(~i2s_fifo_rxrst),

    .wvalid_i(rx_fifo_wvalid),
    .wready_o(rx_fifo_wready),
    .wdata_i (rx_fifo_data),

    .rvalid_o(rx_fifo_rvalid),
    .rready_i(reg2hw.rdata.re),
    .rdata_o (i2s_rdata),

    .wdepth_o(),
    .rdepth_o(rx_fifo_depth)
  );

  ////////////////////////
  // Interrupt & Status //
  ////////////////////////

  always_comb begin
    unique case (i2s_fifo_txilvl)
      2'h0:    tx_watermark_d = (tx_fifo_depth < 6'd2);
      2'h1:    tx_watermark_d = (tx_fifo_depth < 6'd4);
      2'h2:    tx_watermark_d = (tx_fifo_depth < 6'd8);
      default: tx_watermark_d = (tx_fifo_depth < 6'd16);
    endcase
  end

  assign event_tx_watermark = tx_watermark_d;

  // The empty condition handling is a bit different.
  // If empty rising conditions were detected directly, then every first write of a burst
  // would trigger an empty.  This is due to the fact that the i2s_tx fsm immediately
  // withdraws the content and asserts "empty".
  // To guard against this false trigger, empty is qualified with idle to extend the window
  // in which software has an opportunity to deposit new data.
  // However, if software deposit speed is TOO slow, this would still be an issue.
  //
  // The alternative software fix is to disable tx_enable until it has a chance to
  // burst in the desired amount of data.

  assign event_tx_empty     = ~tx_fifo_rvalid;

  always_comb begin
    unique case (i2s_fifo_rxilvl)
      3'h0:    rx_watermark_d = (rx_fifo_depth >= 6'd1);
      3'h1:    rx_watermark_d = (rx_fifo_depth >= 6'd4);
      3'h2:    rx_watermark_d = (rx_fifo_depth >= 6'd8);
      3'h3:    rx_watermark_d = (rx_fifo_depth >= 6'd16);
      3'h4:    rx_watermark_d = (rx_fifo_depth >= 6'd30);
      default: rx_watermark_d = 1'b0;
    endcase
  end

  assign event_rx_watermark = rx_watermark_d;

  assign event_rx_overflow  = rx_fifo_wvalid & ~rx_fifo_wready;

  // instantiate interrupt hardware primitives

  prim_intr_hw #(
    .Width(1)
  ) intr_hw_tx_watermark (
    .clk_i,
    .rst_ni,
    .event_intr_i          (event_tx_watermark),
    .reg2hw_intr_enable_q_i(reg2hw.intr_enable.tx_watermark.q),
    .reg2hw_intr_test_q_i  (reg2hw.intr_test.tx_watermark.q),
    .reg2hw_intr_test_qe_i (reg2hw.intr_test.tx_watermark.qe),
    .reg2hw_intr_state_q_i (reg2hw.intr_state.tx_watermark.q),
    .hw2reg_intr_state_de_o(hw2reg.intr_state.tx_watermark.de),
    .hw2reg_intr_state_d_o (hw2reg.intr_state.tx_watermark.d),
    .intr_o                (intr_tx_watermark_o)
  );

  prim_intr_hw #(
    .Width(1)
  ) intr_hw_rx_watermark (
    .clk_i,
    .rst_ni,
    .event_intr_i          (event_rx_watermark),
    .reg2hw_intr_enable_q_i(reg2hw.intr_enable.rx_watermark.q),
    .reg2hw_intr_test_q_i  (reg2hw.intr_test.rx_watermark.q),
    .reg2hw_intr_test_qe_i (reg2hw.intr_test.rx_watermark.qe),
    .reg2hw_intr_state_q_i (reg2hw.intr_state.rx_watermark.q),
    .hw2reg_intr_state_de_o(hw2reg.intr_state.rx_watermark.de),
    .hw2reg_intr_state_d_o (hw2reg.intr_state.rx_watermark.d),
    .intr_o                (intr_rx_watermark_o)
  );

  prim_intr_hw #(
    .Width(1)
  ) intr_hw_tx_empty (
    .clk_i,
    .rst_ni,
    .event_intr_i          (event_tx_empty),
    .reg2hw_intr_enable_q_i(reg2hw.intr_enable.tx_empty.q),
    .reg2hw_intr_test_q_i  (reg2hw.intr_test.tx_empty.q),
    .reg2hw_intr_test_qe_i (reg2hw.intr_test.tx_empty.qe),
    .reg2hw_intr_state_q_i (reg2hw.intr_state.tx_empty.q),
    .hw2reg_intr_state_de_o(hw2reg.intr_state.tx_empty.de),
    .hw2reg_intr_state_d_o (hw2reg.intr_state.tx_empty.d),
    .intr_o                (intr_tx_empty_o)
  );

  prim_intr_hw #(
    .Width(1)
  ) intr_hw_rx_overflow (
    .clk_i,
    .rst_ni,
    .event_intr_i          (event_rx_overflow),
    .reg2hw_intr_enable_q_i(reg2hw.intr_enable.rx_overflow.q),
    .reg2hw_intr_test_q_i  (reg2hw.intr_test.rx_overflow.q),
    .reg2hw_intr_test_qe_i (reg2hw.intr_test.rx_overflow.qe),
    .reg2hw_intr_state_q_i (reg2hw.intr_state.rx_overflow.q),
    .hw2reg_intr_state_de_o(hw2reg.intr_state.rx_overflow.de),
    .hw2reg_intr_state_d_o (hw2reg.intr_state.rx_overflow.d),
    .intr_o                (intr_rx_overflow_o)
  );

endmodule
