// Copyright Google LLC.

// Create simple program to test address translation with MMU.
// NOPs as defined in the spec (addi x0, x0, 0) appear as
// compressed instructions if the C extension is enabled.

#include "simple_system_common.h"
//#include "simple_system_mmu.h"
#include <assert.h>


int main(int argc, char **argv) {
  puts("Exiting main");

  return 0;
}
