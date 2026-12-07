#!/usr/bin/env python3

import sys
from pathlib import Path

source = Path(sys.argv[1])
target = Path(sys.argv[2])

data = source.read_text(encoding="latin-1")

if "*DefaultInputSlot: Manual" not in data:
    sys.exit("Unsupported or already modified PPD")

data = data.replace(
    "*DefaultInputSlot: Manual",
    "*DefaultInputSlot: Auto"
)

data = data.replace(
    "*CloseUI: *InputSlot",
    '*InputSlot Auto/Automatic: '
    '"<</MediaPosition 0 /ManualFeed false>>setpagedevice"\n'
    '*CloseUI: *InputSlot'
)

target.write_text(data, encoding="latin-1")

print("Patched PPD created:", target)
