# Matcha


## About the project

[Matcha] is an open source SOC(system on chip) project.

## About this repository

This repository contains hardware, software and utilities written as part of the
Matcha project. It is structured as monolithic repository, or "monorepo",
where all components live in one repository. It exists to enable collaboration
across partners participating in the Matcha project.

## Documentation

The project contains comprehensive documentation of all IPs and tools. You can
access it  [TODO(pbf)].

## How to contribute

Have a look at [CONTRIBUTING] and our [GettingStart Guide about
project organization and processes]
for guidelines on how to contribute code to this repository.

## Licensing

Unless otherwise noted, everything in this repository is covered by the Apache
License, Version 2.0 (see [LICENSE](./LICENSE) for full text).

## Prerequisites (Following GettingStart.md)

Development for matcha requires that the necessary tools and prerequisites be
installed.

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


## Quick start guide and cheat sheet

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

## To-Be-Added:
 FPGA flow
 DV flow
