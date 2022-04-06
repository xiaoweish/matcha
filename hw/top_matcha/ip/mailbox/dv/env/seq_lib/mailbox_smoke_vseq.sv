// Copyright 2022 Google LLC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

// smoke test vseq
class mailbox_smoke_vseq extends mailbox_base_vseq;
  `uvm_object_utils(mailbox_smoke_vseq)

  `uvm_object_new

  task body();
    `uvm_error(`gfn, "FIXME")
  endtask : body

endclass : mailbox_smoke_vseq
