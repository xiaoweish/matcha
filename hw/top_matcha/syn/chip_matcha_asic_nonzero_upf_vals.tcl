# Copyright 2023 Google LLC
# Copyright lowRISC contributors
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# Defines paths to signals that require non-zero isolation values in UPF.

# The LC OFF value is set to 0x1010 in RTL. Note that changing this encoding has
# implications on isolation cell values in RTL. Do not change this unless
# absolutely needed. See #4244 for the audit / discussion about which ports
# should have nonzero values.
set UPF_ISO_LC_OFF_PORTS_CLAMP1 {
  top_matcha/u_aon_timer_aon/lc_escalate_en_i[3] \
  top_matcha/u_aon_timer_aon/lc_escalate_en_i[1] \
  top_matcha/u_pinmux_aon/lc_escalate_en_i[3]    \
  top_matcha/u_pinmux_aon/lc_escalate_en_i[1]    \
  top_matcha/u_pinmux_aon/lc_check_byp_en_i[3]   \
  top_matcha/u_pinmux_aon/lc_check_byp_en_i[1]   }
