// Copyright 2022 Google LLC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class mailbox_base_test extends cip_base_test #(
    .CFG_T(mailbox_env_cfg),
    .ENV_T(mailbox_env)
  );

  `uvm_component_utils(mailbox_base_test)
  `uvm_component_new

  // the base class dv_base_test creates the following instances:
  // mailbox_env_cfg: cfg
  // mailbox_env:     env

  // the base class also looks up UVM_TEST_SEQ plusarg to create and run that seq in
  // the run_phase; as such, nothing more needs to be done

endclass : mailbox_base_test
