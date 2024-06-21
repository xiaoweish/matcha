---
title: "CAM_CTRL HWIP Technical Specification"
---

## Overview

This document specifies CAM_CTRL hardware IP functionality. This
module conforms to the [Comportable guideline for peripheral device
functionality]({{< relref "doc/rm/comportability_specification" >}})
See that document for integration overview within the broader top
level system.

## Features

- CAM_TRIG output is sw controlled through CAM_TRIG_CTRL9[0]
- Detect interrupt input CAM_INT and relay to CPU.

## Description
