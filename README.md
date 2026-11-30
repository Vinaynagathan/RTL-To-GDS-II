# 32-bit ALU RTL-to-GDSII Implementation

> **Physical design implementation of a 32-bit ALU using Cadence EDA tools, with implementation evidence from floorplanning through routing, extraction, physical checks, and GDSII output.**

## Project Overview

This project documents the physical implementation of the `alu32_top` design through an RTL-to-GDSII workflow. The implementation stages covered in the available project artifacts include floorplanning, I/O pin placement, power planning, placement and optimization, clock-tree synthesis (CTS), routing, parasitic extraction, timing analysis, physical verification, and GDSII generation.

## RTL-to-GDSII Flow

```mermaid
flowchart TD
    A[RTL] --> B[Logic Synthesis and Mapping]
    B --> C[Floorplanning]
    C --> D[I/O Pin Placement]
    D --> E[Power Planning]
    E --> F[Placement and Optimization]
    F --> G[Clock Tree Synthesis]
    G --> H[Routing]
    H --> I[Parasitic Extraction]
    I --> J[Post-Route Timing Analysis]
    J --> K[Physical Checks: DRC and Connectivity]
    K --> L[GDSII Generation]
```

## Physical Design Implementation

### 1. Floorplanning

Defined the core and floorplan region and established the standard-cell row structure.

![Floorplanning](./Floorplanning.png)

### 2. I/O Pin Placement

Placed the design's I/O pins around the core boundary to establish the physical interface locations.

![I/O Pin Placement](./IO%20Pin%20Placement.png)

### 3. Power Planning

Established power and ground connectivity for the physical design and reviewed the connectivity results.

![Power and Ground Connections](./Power%20%20Ground%20Logical%20Connections.png)

### 4. Placement and Optimization

Placed standard cells within the core and performed placement optimization.

<!-- Upload place_opt_design.png to the repository root before uncommenting. -->
<!-- ![Placement Optimization](./place_opt_design.png) -->

### 5. Placement View

Physical placement view from the implementation flow.

![Placement](./Placement.png)

### 6. Clock Tree Synthesis (CTS)

Clock-tree synthesis was performed as part of the implementation flow. CTS and CTS-optimization timing reports/checkpoints are included among the project artifacts.

<!-- Add a CTS screenshot here if available. -->

### 7. Routing

Routing was completed and routed-design artifacts were generated. The project includes post-route netlist, DEF, SDF, and SPEF outputs.

<!-- Add a routing screenshot here if available. -->

### 8. Parasitic Extraction and Timing Analysis

Parasitic extraction and post-route setup/hold analyses were performed. RC annotation reports show **99.81% annotation** for the reported setup and hold contexts.

## Implementation Results

| Metric | Result | Source / context |
|---|---:|---|
| Design | `alu32_top` | Implementation reports |
| Standard-cell instances | 1,292 | `design_check.rpt` |
| Standard-cell area | 7,490.61 µm² | `design_check.rpt` |
| Placement density | 69.93% | `design_check.rpt` |
| Primary I/O ports | 108 | `design_check.rpt` |
| Input ports | 71 | `design_check.rpt` |
| Output ports | 37 | `design_check.rpt` |
| Routed setup slack | +1.343 ns | Routed setup report |
| Optimized-routed setup slack | +0.805 ns | Optimized-routed setup report |
| Optimized-routed hold slack | +0.789 ns | Optimized-routed hold report |
| DRC violations | 0 | `drc.rpt` |
| Connectivity report | No problems or warnings reported | `connectivity.rpt` |
| Power connectivity report | No problems or warnings reported | `power_connectivity.rpt` |
| RC annotation | 99.81% | RC annotation reports |
| GDSII output | `alu32_top.gds` | Generated artifact |

**Timing context:** The +1.343 ns routed setup slack and +0.805 ns optimized-routed setup slack are from different report stages and should not be treated as the same result. The +0.789 ns hold slack is from the optimized-routed hold report. Refer to the detailed reports for constraints and analysis context.

**Physical-check context:** The DRC report records zero violations. Connectivity and power-connectivity reports indicate no problems or warnings. The design-check report also contains warnings, including a floating instance terminal, tie-high connectivity warning, high-fanout nets, and other implementation checks; these are not represented by the zero-violation DRC result and should be reviewed independently.

**Extraction context:** RC annotation was reported as 99.81%, not 100%.

## Key Files

| File | Description |
|---|---|
| `alu32_top_mapped.v` | Technology-mapped netlist |
| `alu32_top_mapped.sdc` | Mapped design constraints |
| `alu32_top_postroute.v` | Post-route netlist |
| `alu32_top_postroute.def` | Post-route physical design data |
| `alu32_top_postroute.spef` | Extracted parasitic data |
| `alu32_top_postroute.sdf` | Delay annotation data |
| `alu32_top_postroute_setup.sdc` | Post-route setup constraints |
| `alu32_top_postroute_hold.sdc` | Post-route hold constraints |
| `mmmc.tcl` | Multi-mode, multi-corner setup configuration |
| `alu32_top.gds` | GDSII layout output |

## Report Categories

- **Timing:** setup, hold, detailed timing paths, CTS and post-route optimization reports
- **Physical verification:** DRC and design-check reports
- **Connectivity:** signal connectivity and power connectivity reports
- **Extraction:** RC annotation reports
- **Area:** area report and design statistics

## Tools

- Cadence Innovus Implementation System — physical design implementation
- Cadence Genus — synthesis, if used in the documented synthesis stage
- Verilog / SystemVerilog — RTL description (specify the exact RTL language/version used)

## Learning Outcomes

- Understanding the RTL-to-GDSII implementation sequence
- Floorplanning and I/O pin placement
- Power and ground connectivity
- Placement and placement optimization
- Clock-tree synthesis
- Routing and parasitic extraction
- Setup and hold timing analysis
- DRC and connectivity report review
- GDSII generation and output handling

## Disclaimer

This is an educational implementation. The included reports and artifacts document the project configuration and analyses performed. They should not be interpreted as foundry sign-off unless the required sign-off procedures, technology files, and checks have been completed.
