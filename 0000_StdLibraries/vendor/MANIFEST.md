# Vendored libraries

Third-party code, vendored verbatim. **Nothing in `vendor/` is ever edited.**

**One copy of each library, and this is it.** Designs include third-party code from here
and nowhere else. Do not add copies to project folders, `mine/` or `downloads/`.

If a library lacks something, add it to `0000_StdLibraries/mine/` and include both.
If the change must live inside the library, send it upstream as a pull request.
Editing a file here means the next update becomes a merge instead of a drop-in,
which is the situation this layout exists to prevent.

To update a library: delete its folder, drop in the new upstream tree, re-apply
any exclusion noted below, update the row here, re-render every consuming design,
and commit as a single `vendor <name> at <revision>` commit.

## BOSL2

| | |
|---|---|
| Upstream | https://github.com/BelfrySCAD/BOSL2 |
| Revision | `c031658d3e873c00229a23cfdc4c03624b020acf`, 01 June 2025. All 149 files verified against it on 29 December 2026. |
| Version number | 2.0.716. Not enough to identify a revision: upstream left it unchanged from February 2024 to at least June 2025. |
| Vendored | June 2025 |
| Exclusions | None — full tree |

Consumed by `2308_12V_Surround`, `2403_SailBattenStay`, `2505_N30_Pro_Cover`,
`2612_Sink_Nut_Wrench`.

Previously declared as a git submodule in `.gitmodules` at the path
`0000_StdLibraries/StdLibraries/BOSL2`, which never existed. The library has
always been plain committed files. That orphaned declaration has been removed.

## gridfinity-rebuilt

| | |
|---|---|
| Upstream | https://github.com/kennetek/gridfinity-rebuilt-openscad |
| Revision | `5906ee0d0af4b80bc1d4f7e2b43310a41d2ee328` — "Tab style inconsistency fixed", 28 April 2025 |
| Vendored | 02 August 2026 |
| Exclusions | `docs/` and `images/` removed — 14.4 MB of documentation GIFs, versus 220 KB for the code. Read them upstream. |

Consumed by `2508_My_Gridfinity`.

**Deliberately pinned behind upstream.** On 31 August 2025 upstream merged PR #305,
"Gridfinity rebuilt 2", which restructured `src/core/` and removed `pattern_linear`
and `pattern_circular` entirely. The designs in this repo call `pattern_linear`, and
the rewrite also changes bin geometry. Moving to current upstream is a deliberate
follow-up that needs each design re-rendered and eyeballed, not a routine bump.

This revision replaces three divergent copies that previously coexisted: a
hand-edited older vintage at `Gridfinity/kennetek/`, and a submodule pointing at
`miiiikeb/gridfinity-rebuilt-openscad` — a fork whose only purpose was to
re-declare `pattern_linear` so it survived an OpenSCAD `use <>` scope boundary.
That fork is no longer referenced; `mine/patterns.scad` does the same job without
touching vendored code.

## gridfinity-jamie

| | |
|---|---|
| Upstream | https://github.com/vector76/gridfinity_openscad (Jamie's Gridfinity OpenSCAD Model) |
| Revision | `5a836c1b7a8da6297ec1441491e7c0116b71aa01`, 30 November 2022. All 7 `.scad` files verified against it on 29 December 2026. |
| Vendored | Date unknown; folder was `Gridfinity/jamie/` |
| Exclusions | Partial copy: 7 `.scad` files and `LICENSE` (MIT). Upstream also has other designs, images, renders, scripts and `README.md`. |

Consumed by `2508_My_Gridfinity/myBin-jamie.scad` and `mine/gridfinity_screw_baseplate.scad`.

`gridfinity_baseplate.scad` used to carry a local edit for a screw-only baseplate. That now
lives in `mine/gridfinity_screw_baseplate.scad`, and the vendored file is back to upstream.
