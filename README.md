# HP LaserJet M1136 — macOS Compatibility Project

An unofficial compatibility solution for the legacy HP LaserJet Professional M1136 MFP on modern macOS systems, including Apple Silicon Macs.

## Overview

Legacy HP printers may encounter installation and compatibility issues on newer versions of macOS.

This project investigates and resolves these issues using the original HP printer driver, Rosetta translation, CUPS configuration and a modified PPD.

## Features

- Apple Silicon compatibility through Rosetta
- USB printer detection
- Automatic printer registration
- Automatic paper-feed configuration
- A4 default paper size
- Driver permission correction
- Lightweight installer generation
- Native macOS application printing

## Version History

### v1.0 — Full Edition

- Complete HP driver resources
- Custom printer configuration
- Automatic installation script
- Package size exceeding 800 MB

### v2.0 — Lite Edition

- Model-specific driver resources
- Unnecessary HP components excluded
- Significantly reduced package size
- Improved USB detection and installation handling

## Tested Environment

- MacBook Air M5
- macOS 27.0
- HP LaserJet Professional M1136 MFP
- USB connectivity
- Rosetta translation

## Requirements

- Compatible macOS version
- Rosetta on Apple Silicon
- Administrator privileges
- Original HP printer driver resources
- USB connection

## Limitations

- Scanner functionality has not been verified.
- Compatibility with every macOS version is not guaranteed.
- The custom installer is not signed or notarized.
- Bluetooth and standalone wireless printing are planned future improvements.

## Roadmap

- [x] Legacy driver compatibility
- [x] USB printing
- [x] Automatic paper-feed configuration
- [x] Custom PKG installer
- [x] Lightweight installer
- [ ] Extended macOS compatibility testing
- [ ] Scanner support
- [ ] Wi-Fi print server
- [ ] Bluetooth printing adapter

## Developer

**Bhagwat Pandya**

## Disclaimer

This is an independent, unofficial project and is not affiliated with HP or Apple.

Original HP drivers remain the property of their respective copyright holders. The open-source license applies only to original project scripts, documentation and independently authored modifications.

## Building from Source

Download the original HP printer driver from HP's
official support website.

Extract the downloaded package using pkgutil:

    pkgutil --expand-full HewlettPackardPrinterDrivers.pkg HP_Extracted

Locate the extracted Payload directory.

Build the Full Edition:

    bash scripts/build.sh full "/path/to/Payload"

Build the Lite Edition:

    bash scripts/build.sh lite "/path/to/Payload"

The generated installer will appear in the releases directory.

### Redistribution

Proprietary HP driver binaries are not included in this
source repository. Users must obtain them separately from HP.

The project license applies only to original scripts,
documentation and independently authored modifications.
