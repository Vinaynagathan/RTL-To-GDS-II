# 32-bit ALU RTL-to-GDSII Implementation

A digital design and physical-design implementation of a 32-bit Arithmetic Logic Unit (ALU), carried through the RTL-to-GDSII flow using Cadence EDA tools, including synthesis and physical implementation in Cadence Innovus.

> **Project status:** Physical implementation artifacts and GDSII output are available. Reported checks include zero DRC violations and clean connectivity reports. Timing values below are identified by report stage.

## Overview

This project explores the implementation of a 32-bit ALU from RTL through physical design. The flow covers synthesis, floorplanning, I/O pin placement, power planning, placement optimization, clock-tree synthesis, routing, parasitic extraction, timing analysis, physical verification, and GDSII generation.

## RTL-to-GDSII Flow

```mermaid
flowchart TD
 A[RTL Design] --> B[Logic Synthesis and Mapping]
 B --> C[Floorplanning]
 C --> D[I/O Pin Placement]
 D --> E[Power Planning]
 E --> F[Placement and Optimization]
 F --> G[Clock Tree Synthesis]
 G --> H[Routing]
 H --> I[Parasitic Extraction]
 I --> J[Post-Route Timing Analysis]
 J --> K[Physical Verification: DRC and Connectivity]
 K --> L[GDSII Generation]
```

## Physical Design Stages

### 1. Floorplanning

Defined the core and floorplan region and established the standard-cell row structure.

![Floorplanning](images/Floorplanning.png)

### 2. I/O Pin Placement

Placed the design's I/O pins around the core boundary to establish the physical interface locations.

![I/O Pin Placement](images/IO_Pin_Placement.png)

### 3. Power Planning

Established power and ground connectivity for the physical design. Power connectivity was checked using the submitted Innovus connectivity report.

![Power and Ground Connections](images/Power_Ground_Logical_Connections.png)

### 4. Placement and Optimization

Placed standard cells within the core and performed placement optimization.

![Placement Optimization](images/place_opt_design.png)

### 5. Placement View

Physical placement view from the implementation flow.

![Placement](images/Placement.png)

### 6. Clock Tree Synthesis

Clock-tree synthesis stage artifacts are included in the repository. Add a CTS screenshot here if available:

<!-- ![CTS](images/CTS.png) -->

### 7. Routing and Post-Route Implementation

The design was routed and post-route implementation artifacts were generated. Add a routing screenshot here if available:

<!-- ![Routing](images/Routing.png) -->

### 8. Parasitic Extraction and Timing Analysis

Post-route parasitic extraction was performed and setup/hold timing reports were generated. The RC annotation reports indicate 99.81% annotation for the reported nets.

## Results

| Metric / Check | Result | Report context |
|---|---:|---|
| Design | `alu32_top` | Implementation reports |
| Standard-cell instances | 1,292 | `design_check.rpt` |
| Placement density | 69.93% | `design_check.rpt` |
| Primary I/O ports | 108 | `design_check.rpt` |
| Input ports | 71 | `design_check.rpt` |
| Output ports | 37 | `design_check.rpt` |
| Setup slack | +1.343 ns | `routed_setup_detailed.rpt` |
| Setup slack (optimized routed) | +0.805 ns | `optimizedRouted_setup_detailed.rpt` |
| Hold slack (optimized routed) | +0.789 ns | `optimizedRouted_hold_detailed.rpt` |
| DRC violations | 0 | `drc.rpt` |
| Connectivity | No problems or warnings reported | `connectivity.rpt` |
| Power connectivity | No problems or warnings reported | `power_connectivity.rpt` |
| RC annotation | 99.81% | `rc_annotation_setup.rpt`, `rc_annotation_hold.rpt` |
| GDSII output | `alu32_top.gds` | Generated artifact |

> **Timing note:** Timing values are from distinct report stages and are not interchangeable. The +1.343 ns value is from the routed timing report, while +0.805 ns is from the optimized-routed setup report. The +0.789 ns hold value is from the optimized-routed hold report. Consult the original reports for the full analysis context and constraints.
>
> **Extraction note:** The RC annotation reports show 99.81% annotated nets, not 100%.
>
> **Area note:** Area values should be added only after confirming the appropriate final-stage area report and its units/context.

## Repository Structure

```text
.
├── rtl/                         # RTL sources (add files here)
├── constraints/                  # SDC and MMMC constraints
├── scripts/                     # Genus / Innovus Tcl scripts (add scripts here)
├── reports/
│   ├── timing/                  # Setup, hold, and detailed timing reports
│   ├── physical/                 # DRC, connectivity, power connectivity, design checks
│   └── extraction/               # RC annotation reports
├── checkpoints/                  # Innovus checkpoints (optional; large files)
├── images/                       # README screenshots
├── outputs/                      # Netlists, DEF, SPEF, SDF, GDSII
└── README.md
```

## Key Files

| File | Description |
|---|---|
| `alu32_top_mapped.v` | Mapped netlist |
| `alu32_top_mapped.sdc` | Mapped design constraints |
| `alu32_top_postroute.v` | Post-route netlist |
| `alu32_top_postroute.def` | Post-route physical design information |
| `alu32_top_postroute.spef` | Extracted parasitic information |
| `alu32_top_postroute.sdf` | Delay annotation data |
| `alu32_top_postroute_setup.sdc` | Post-route setup constraints |
| `alu32_top_postroute_hold.sdc` | Post-route hold constraints |
| `mmmc.tcl` | Multi-mode/multi-corner setup configuration |
| `alu32_top.gds` | GDSII output |

## Reports

The repository contains reports related to:

- Placement checks and design statistics
- Setup and hold timing
- Detailed timing paths
- RC annotation
- DRC
- Signal connectivity
- Power and ground connectivity
- Area

## Tools

- Cadence Genus — logic synthesis (include only if used for this ALU32 flow)
- Cadence Innovus Implementation System — physical implementation
- SystemVerilog / Verilog — RTL (specify the exact language used in the design)

## Learning Outcomes

- Understanding the RTL-to-GDSII implementation sequence
- Working with floorplanning and I/O pin placement
- Understanding power and ground connectivity
- Exploring placement and placement optimization
- Learning clock-tree synthesis and routing stages
- Reviewing setup and hold timing reports
- Working with extracted parasitics and RC annotation
- Performing physical checks and reviewing DRC/connectivity reports
- Generating and handling GDSII output

## Disclaimer

This is an educational implementation. The provided reports and artifacts reflect the configuration and analysis performed in the project environment. They should not be interpreted as foundry sign-off unless the required sign-off processes, technology files, and checks have been completed.
