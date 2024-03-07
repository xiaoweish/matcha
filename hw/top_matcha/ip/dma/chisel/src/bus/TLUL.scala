/*
Copyright 2024 Google LLC
Copyright (C) 2019-2022 Antmicro

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

SPDX-License-Identifier: Apache-2.0
*/

package DMAController.Bus

import chisel3._

class TLULA(val addrWidth : Int, val dataWidth: Int) extends Bundle{
  val opcode = Output(UInt(TLUL.codeWidth.W))
  val param = Output(UInt(TLUL.aparamWidth.W))
  val size = Output(UInt(TLUL.size.W))
  val source = Output(UInt(TLUL.sourceWidth.W))
  val address = Output(UInt(addrWidth.W))
  val mask = Output(UInt((dataWidth/8).W))
  val data = Output(UInt(dataWidth.W))
  val corrupt = Output(Bool())
  val valid = Output(Bool())
  val ready = Input(Bool())
}

object TLULA {
  def apply(addr : UInt, data : UInt, valid : UInt) : TLULA = {
    val a = Wire(new TLULA(addr.getWidth, data.getWidth))
    a.opcode := 0.U
    a.param := 0.U
    a.size := 0.U
    a.source := 0.U
    a.address := addr
    a.mask := 0.U
    a.data := data
    a.corrupt := 0.U
    a.valid := valid
    a.ready := 0.U
    a
  }
  def tieOff(addrWidth : Int, dataWidth: Int): TLULA = {
    val a = Wire(new TLULA(addrWidth, dataWidth))
    a.opcode := 0.U
    a.param := 0.U
    a.size := 0.U
    a.source := 0.U
    a.address := 0.U
    a.mask := 0.U
    a.data := 0.U
    a.corrupt := 0.U
    a.valid := 0.U
    a.ready := 0.U
    a
  }
}

class TLULD(val addrWidth : Int, val dataWidth: Int) extends Bundle{
  val opcode = Output(UInt(TLUL.codeWidth.W))
  val param = Output(UInt(TLUL.dparamWidth.W))
  val size = Output(UInt(TLUL.size.W))
  val source = Output(UInt(TLUL.sourceWidth.W))
  val sink = Output(UInt(TLUL.sinkWidth.W))
  val denied = Output(Bool())
  val data = Output(UInt(dataWidth.W))
  val corrupt = Output(Bool())
  val valid = Output(Bool())
  val ready = Input(Bool())
}

object TLULD {
  def apply(addr : UInt, data : UInt, valid : UInt) : TLULD = {
    val d = Wire(new TLULD(addr.getWidth, data.getWidth))
    d.opcode := 0.U
    d.param := 0.U
    d.size := 0.U
    d.source := 0.U
    d.sink := 0.U
    d.denied := 0.U
    d.data := data
    d.corrupt := 0.U
    d.valid := valid
    d.ready := 0.U
    d
  }
  def tieOff(addrWidth : Int, dataWidth : Int): TLULD = {
    val d = Wire(new TLULD(addrWidth, dataWidth))
    d.opcode := 0.U
    d.param := 0.U
    d.size := 0.U
    d.source := 0.U
    d.sink := 0.U
    d.denied := 0.U
    d.data := 0.U
    d.corrupt := 0.U
    d.valid := 0.U
    d.ready := 0.U
    d
  }
}

class TLULHost (val addrWidth : Int, val dataWidth: Int) extends Bundle{
  val a = new TLULA(addrWidth, dataWidth);
  val d = Flipped(new TLULD(addrWidth, dataWidth));
}

class TLULDevice (val addrWidth : Int, val dataWidth: Int) extends Bundle{
  val a = Flipped(new TLULA(addrWidth, dataWidth));
  val d = new TLULD(addrWidth, dataWidth);
}

object TLUL {
  // Bus constants
  val codeWidth = 3
  val aparamWidth = 3
  val dparamWidth = 3
  val sourceWidth = 10
  val sinkWidth = 1
  val size = 2  // 2^size bytes

}

object TLOp {
  val PutFull = 0.U
  val PutPartial = 1.U
  val Get = 4.U
}

object TLResp {
  val AccessAck = 0.U
  val AccessAckData = 1.U
}
