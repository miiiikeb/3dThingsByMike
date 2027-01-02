#!/usr/bin/env python3
"""Keep the PrusaSlicer presets in this repo and in PrusaSlicer the same.

The repo is the master copy.

  python sync_presets.py                    compare only, changes nothing
  python sync_presets.py --install [NAME]   repo -> PrusaSlicer
  python sync_presets.py --import NAME      PrusaSlicer -> repo

An overwritten PrusaSlicer preset is first copied to <name>.ini.bak beside it.
Restart PrusaSlicer after --install. Exit codes: 0 in step, 1 usage, 2 they differ.
"""
import argparse, os, shutil, sys
from pathlib import Path

KINDS = ("filament", "print", "printer")
REPO = Path(__file__).resolve().parent / "presets"
SECRET = ("printhost_apikey", "printhost_password", "printhost_user")  # this repo is public


def slicer_dir():
    if os.environ.get("PRUSASLICER_DIR"):
        return Path(os.environ["PRUSASLICER_DIR"])
    if os.environ.get("APPDATA"):
        return Path(os.environ["APPDATA"]) / "PrusaSlicer"
    wsl = Path("/mnt/c/Users/Bench/AppData/Roaming/PrusaSlicer")
    if wsl.is_dir():
        return wsl
    sys.exit("PrusaSlicer folder not found: set PRUSASLICER_DIR")


def load(path):
    out = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if " =" in line and not line.startswith("#"):
            k, v = line.split(" =", 1)
            out[k.strip()] = v.strip()
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.exit_on_error = True
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--install", nargs="?", const="*", metavar="NAME")
    g.add_argument("--import", dest="imp", metavar="NAME")
    try:
        a = ap.parse_args()
    except SystemExit as e:
        sys.exit(1 if e.code else 0)
    slicer = slicer_dir()
    pairs = {}
    for kind in KINDS:
        for base in (REPO, slicer):
            for p in (base / kind).glob("*.ini"):
                pairs[(kind, p.stem)] = (REPO / kind / p.name, slicer / kind / p.name)
    wanted = a.imp or (a.install if a.install != "*" else None)
    if wanted and not any(n == wanted for _, n in pairs):
        print(f"no preset called {wanted!r}", file=sys.stderr)
        sys.exit(1)

    differs = False
    for (kind, name), (repo, slic) in sorted(pairs.items()):
        label = f"{kind}/{name}"
        if a.imp == name:
            if not slic.exists():
                print(f"{label}: not in PrusaSlicer", file=sys.stderr); sys.exit(1)
            if any(load(slic).get(k) for k in SECRET):
                print(f"{label}: holds a print host login, not imported", file=sys.stderr); sys.exit(1)
            shutil.copyfile(slic, repo)
            print(f"{label}: imported. Review with git diff")
            continue
        if a.install and a.install in ("*", name) and repo.exists():
            if slic.exists() and load(slic) != load(repo):
                shutil.copyfile(slic, slic.with_name(slic.name + ".bak"))
            slic.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(repo, slic)
            print(f"{label}: installed")
            continue
        if not slic.exists():
            print(f"{label}: only in the repo (--install)"); differs = True
        elif not repo.exists():
            print(f"{label}: only in PrusaSlicer (--import)"); differs = True
        else:
            r, s = load(repo), load(slic)
            keys = [k for k in sorted(r.keys() | s.keys()) if r.get(k) != s.get(k)]
            print(f"{label}: " + ("same" if not keys else "DIFFERS"))
            for k in keys:
                print(f"    {k}: repo {str(r.get(k))[:60]} | slicer {str(s.get(k))[:60]}")
            differs |= bool(keys)
    sys.exit(2 if differs and not (a.install or a.imp) else 0)


if __name__ == "__main__":
    main()
