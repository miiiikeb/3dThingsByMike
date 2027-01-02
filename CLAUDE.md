# 3dThingsByMike

OpenSCAD designs for 3D printing. Setup and project index: `README.md`.

**This repository is public.** Keep network addresses, logins, and personal details out of it.

## Printing records

`0000_Printing/` holds the machine settings, material settings, and their history. Its `readme.md` has the rules.

- **Before slicing or recommending settings,** read the pages for that material, its spool, and the machine.
- **After a test, a print problem, a change of setting, drying, or maintenance,** update the records in the same piece of work: a dated line on the spool's page (or the machine's), the spool's drying record, and the index tables in `0000_Printing/readme.md`.
- Change a material's shared settings only on evidence from a spool recorded as dried and stored sealed since, or mark the change provisional. A damp spool is recorded on its own page.
- When the owner shows a new spool, make its page from the label with `spools/_template.md`.
- Record only what was measured, seen, or said by the owner. Mark estimates as estimates, and gaps as "not recorded".
- The repo is the master copy for presets. Run `python 0000_Printing/sync_presets.py` to compare before changing one.
