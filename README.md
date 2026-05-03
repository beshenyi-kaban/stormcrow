# stormcrow

Mission computer flight software components for tactical airborne platforms.
Written in JOVIAL J73 (MIL-STD-1589C). Targets the legacy MCE-440 mission
computer family (1750A ISA) and is cross-built with the TLD JOVIAL J73
compiler (`tldj73`) under a hosted build harness.

`stormcrow` is a re-host of subsystems that were originally fielded on the
F/A-X Block 30 OFP. It packages those subsystems as a reusable library so
downstream programs (mid-life upgrade kits, ground simulators, hardware-in-the-
loop rigs) can link against a single, audited code base.

## Subsystems

| Path                  | Purpose                                                  |
|-----------------------|----------------------------------------------------------|
| `src/compool/`        | Global COMPOOL declarations (telemetry, state vectors).  |
| `src/exec/`           | Minor/major cycle executive, rate-monotonic dispatcher.  |
| `src/bus/`            | MIL-STD-1553B bus controller scheduler, RT command list. |
| `src/sensors/`        | Track fusion, INS/GPS blending, radar/IRST correlation.  |
| `src/nav/`            | Geodetic / great-circle / magnetic variation routines.   |
| `src/weapon/`         | CCIP / CCRP ballistic delivery, time-of-fall integrator. |
| `src/bit/`            | Built-in test (PBIT / CBIT / IBIT) and fault logging.    |
| `src/test/`           | Host-side unit harness (compiled with `tldj73 -host`).   |

## Build

```sh
make TARGET=mce440      # cross-build for 1750A target
make TARGET=host CHECK=1 # host build with unit harness
```

The harness loads canned ARINC-429 / 1553 traces from `src/test/vectors/` and
replays them against the COMPOOL.

## Coordinate / unit conventions

* All angles stored as IEEE-754 single precision **radians** unless the item
  name ends in `_DEG`.
* Body frame: X forward, Y right, Z down (NED-aligned at zero attitude).
* Earth model: WGS-84. Geodetic latitude. Altitude is height above ellipsoid
  in metres.
* Time: TAI seconds since midnight UTC of the current OFP epoch
  (`COMPOOL_EPOCH_DAY`, refreshed at power-up alignment).

## Status

Flight clearance: SIL-3 partition only. Components in `src/weapon/` are
release-cleared for training stores (BDU-33, captive AIM-9X). Live release
clearance pending DT/OT-II.
