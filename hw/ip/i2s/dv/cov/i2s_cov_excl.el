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

// I2S DV not yet implemented. File structure based off UART left as placeholder
// Reference file history for original content with all instances of uart replaced with i2s

// Coverage exclusion file for i2s
ANNOTATION: "[UNR] default branch"
CHECKSUM: "2856317324 3065048585"
INSTANCE: tb.dut.i2s_core
Branch 7 "2483258407" "(!rst_ni)" (5) "(!rst_ni) 0,default,-,-"
