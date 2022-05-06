# Matcha


## About the project

[Matcha] will be an open source SOC(system on chip) project.
<!-- TODO(pbf): Will add more project description when ready.-->

## About this repository

This repository contains hardware, software and utilities written as part of the
Matcha project. Plus it leverages the Opentitan Repository for its HW IPs,
templates and utilities.

## Documentation

The project contains comprehensive documentation of all IPs and tools. You can
access it.
<!-- TODO(pbf): Add link to documents -->.

## How to contribute

Have a look at our [GettingStarted Guide](https://spacebeaker.googlesource.com/shodan/docs/+/refs/heads/master/GettingStarted.md#developing-in-this-codebase)
for guidelines on how to contribute code to this repository.

## Licensing

Unless otherwise noted, everything in this repository is covered by the Apache
License, Version 2.0 (see [LICENSE](./LICENSE) for full text).

## Prerequisites

Development for matcha requires that the necessary tools and prerequisites be
installed.  See [GettingStarted Guide](https://spacebeaker.googlesource.com/shodan/docs/+/refs/heads/master/GettingStarted.md#developing-in-this-codebase)

To setup the build system, run following steps at root of repo:

```bash
source build/setup.sh
```

Install the prerequisites:

```bash
m prereqs
```

Install the tools used for development:

```bash
m tools
```

## Code/Repo Structure

```
<root_dir>/hw/matcha/
    hw/top_matcha/
        data/
        dv/
        formal/
        ip/
        ip_autogen/
        ip_templates/
        lint/
        rtl/
        sw/
        syn/
        util/
    hw/Makefile
    sw/
        hw_tests/
        Maefile
    util/
        topgen/
        topgen_util
        topgen_matcha.py

<root_dir>/hw/opentitan_upstream/
<root_dir>/build/
<root_dir>/Manifest/
<root_dir>/Makefile
<root_dir>/GettingStarted.md
<toot_dir>/...
```

## Quick start guide and cheat sheet

For following steps, make sure the above "Prerequisites" steps have been run if
the repo is been checked out at the first time.

Build RTL top Level and generate registers, interrupt and address map:

```bash
m matcha_hw_generate_all
```

Build verilator simulation target:

```bash
m matcha_hw_verilator_sim
```

Build original Opentitan ROM image and "hello world" flash image:

```bash
m opentitan_sw_all
```

Run verilator simulation using above build image:

```bash
m matcha_hw_verilator_sim_run
```

Run FPGA compilation flow for Nexus FPGA board:

```bash
m matcha_hw_fpga_nexus
```

## The FPGA compiled bitstream and reports (resource utilization, pin assignment, etc) can be found in following directory:
<root_dir>/out/matcha/hw/synth-vivado/google_systems_chip_matcha_nexus_0.1.runs/impl_1/chip_matcha_nexus.bit
<root_dir>/out/matcha/hw/synth-vivado/google_systems_chip_matcha_nexus_0.1.runs/impl_1/*.rpt
<root_dir>/out/matcha/hw/synth-vivado/google_systems_chip_matcha_nexus_0.1.runs/synth_1/*.rpt


## To-Be-Added:

 DV flow
