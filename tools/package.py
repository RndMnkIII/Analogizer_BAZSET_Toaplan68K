#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Make the SD card ZIP: dist plus the two bit-reversed bitstreams. No ROMs.

Usage: package.py toaplan.rbf snowbros.rbf out_directory
The version is the one in core.json (the original author's release number);
date_release is the day the package is made (UTC).
"""
import datetime
import json
import sys
import zipfile
from pathlib import Path

REV = bytes(int(f"{n:08b}"[::-1], 2) for n in range(256))
DIST = Path(__file__).resolve().parent.parent / "dist"
CORE = "RndMnkIII.Toaplan68K_Analogizer"


def main(toaplan, snowbros, outdir):
    for f in DIST.rglob("*.json"):
        json.loads(f.read_text(encoding="utf-8"))
    core_json = json.loads((DIST / "Cores" / CORE / "core.json").read_text())
    md = core_json["core"]["metadata"]
    md["date_release"] = datetime.datetime.now(datetime.timezone.utc).date().isoformat()

    out = Path(outdir) / f"Toaplan68K_Analogizer_{md['version']}.zip"
    out.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
        for f in sorted(DIST.rglob("*")):
            if not f.is_file():
                continue
            if f.suffix.lower() in (".rom", ".zip", ".rbf", ".exe"):
                sys.exit(f"forbidden file in dist: {f}")
            name = f.relative_to(DIST).as_posix()
            if name != f"Cores/{CORE}/core.json":
                z.write(f, name)
        z.writestr(f"Cores/{CORE}/core.json", json.dumps(core_json, indent=2) + "\n")
        # file names are the ones listed in core.json "cores"
        for name, path in (("toaplan.rbf_r", toaplan), ("snowbros.rbf_r", snowbros)):
            bits = Path(path).read_bytes().translate(REV)
            if not 256 * 1024 < len(bits) < 8 * 1024 * 1024:
                sys.exit(f"unexpected bitstream size in {path}: {len(bits)}")
            z.writestr(f"Cores/{CORE}/{name}", bits)
    print("wrote", out)


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
