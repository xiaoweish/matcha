# A modified hw Makefile to build top level HW and pull the related support from
# Opentitan repository

CUR_DIR := $(shell dirname $(realpath $(lastword $(MAKEFILE_LIST))))
PRJ_DIR := $(realpath ${CUR_DIR}/../)
ROOTDIR ?= $(CUR_DIR)/../../..
OUT     ?= $(ROOTDIR)/out
OPENTITAN_SRC_DIR  ?= ${ROOTDIR}/hw/opentitan-upstream
OPENTITAN_UTIL_DIR ?= $(OPENTITAN_SRC_DIR)/util
REG_OUTPUT_DIR     ?= ${OUT}/matcha/hw/regs-generated
REG_OUTPUT_DV_DIR  ?= ${REG_OUTPUT_DIR}/dv

# Still collect the list IP here for the generated reg output.
IPS ?= aes           \
       adc_ctrl      \
       aon_timer     \
       clkmgr        \
       entropy_src   \
       csrng         \
       edn           \
       flash_ctrl    \
       gpio          \
       hmac          \
       kmac          \
       i2c           \
       keymgr        \
       lc_ctrl       \
       otp_ctrl      \
       pattgen       \
       pinmux        \
       pwm           \
       pwrmgr        \
       rom_ctrl      \
       rstmgr        \
       rv_core_ibex  \
       rv_dm         \
       rv_timer      \
       sensor_ctrl   \
       spi_device    \
       spi_host      \
       sram_ctrl     \
       sysrst_ctrl   \
       trial1        \
       otbn          \
       uart          \
       usbdev        \
       usbuart

TOPS ?= top_matcha

# conditional flags
VERBOSE ?= 0
toolflags ?=
ifeq ($(VERBOSE),1)
  toolflags      += -v
endif

dir_hjson = data

hjson_for_ip = ${OPENTITAN_SRC_DIR}/hw/ip/$(1)/$(dir_hjson)/$(1).hjson

# IPs that have a directory in hw/ip
local_ips := \
  $(foreach i,$(IPS),$(if $(wildcard $(call hjson_for_ip,$(i))),$(i)))

# Per-IP targets (all phonies)
ips_reg        = $(addsuffix _reg, $(local_ips))
# Per-top targets (all phonies)
tops_gen = $(addsuffix _gen,$(TOPS))
tops_reg = $(addsuffix _reg,$(TOPS))


.PHONY: $(ips_reg) $(tops_gen) $(tops_reg)

all: $(ips_reg) $(tops_gen) $(tops_reg)

regs: $(ips_reg) $(tops_reg)

$(REG_OUTPUT_DV_DIR): %:
	mkdir -p $@

blk-hjson      = $(OPENTITAN_SRC_DIR)/hw/ip/$*/$(dir_hjson)/$*.hjson

# Only generates ip regs here. This should be hooked
# into ipgen (see #5636) for completeness.
$(ips_reg): %_reg: | $(REG_OUTPUT_DV_DIR)
	${OPENTITAN_SRC_DIR}/util/regtool.py ${toolflags} -r $(blk-hjson)
	${OPENTITAN_SRC_DIR}/util/regtool.py -s -t $(REG_OUTPUT_DV_DIR) $(blk-hjson)

top-hjson = $(PRJ_DIR)/hw/$*/data/$*.hjson

top: $(tops_gen) $(tops_reg)
$(tops_gen): %_gen:
	PYTHONPATH=$(OPENTITAN_UTIL_DIR) ${PRJ_DIR}/util/topgen_matcha.py -t $(top-hjson) -o ${PRJ_DIR}/hw/$*/ ${toolflags}

$(tops_reg): %_reg:
	mkdir -p ${REG_OUTPUT_DV_DIR}/$*
	PYTHONPATH=$(OPENTITAN_UTIL_DIR) ${PRJ_DIR}/util/topgen_matcha.py -t $(top-hjson) -r -o ${REG_OUTPUT_DV_DIR}/$* ${toolflags}

.PHONY: all
