# Cyber-Deck

A custom Raspberry Pi cyberdeck enclosure featuring an OpenSCAD parametric design, a printable STL model, and hardware-focused documentation.

## Preview

<img width="638" height="541" alt="image" src="https://github.com/user-attachments/assets/827f7722-1778-4ed2-9f4d-6e165c0e1437" />
Cyber-deck preview image

> **Coming soon:** rendered enclosure preview.

## Included Files

- [`Cyberdeck stl.stl`](Cyberdeck%20stl.stl) — STL mesh ready for a slicer.
- [`cyberdeck (1).scad`](cyberdeck%20%281%29.scad) — editable parametric 3D model.
- [`raspberry-pi-cyberdeck-system-wiring-schematic.pdf`](raspberry-pi-cyberdeck-system-wiring-schematic.pdf) — Raspberry Pi cyberdeck system wiring schematic.

## Overview

This repository contains the hardware enclosure design for a Raspberry Pi cyberdeck project. The OpenSCAD source allows dimensions and features to be adjusted before export, while the STL file provides a ready-to-print output.

## 3D Printing

1. Open `Cyberdeck stl.stl` in your preferred slicer.
2. Review print orientation and add supports where needed.
3. Slice using the material and machine profile appropriate for your enclosure.
4. Print and test-fit the components before final assembly.

## Customizing the Enclosure

Open `cyberdeck (1).scad` in [OpenSCAD](https://openscad.org/) to modify the model. You can then render it and export an updated STL for printing.

## Assembly and Wiring

Review [`raspberry-pi-cyberdeck-system-wiring-schematic.pdf`](raspberry-pi-cyberdeck-system-wiring-schematic.pdf) for the Raspberry Pi mounting and wiring layout.

## Contributing

Suggestions, design improvements, and hardware measurements are welcome through issues or pull requests.
