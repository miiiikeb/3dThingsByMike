# Stringing test

Two towers 30 mm apart. The nozzle crosses the gap about twice a layer, and each 8 mm band prints 10 °C cooler than the one below: 230, 220, 210, 200, 190 °C.

![Model](preview.png)

- **Config:** `Stringing_Test_PLA_MK3S.ini` (stock Generic PLA on the MK3S, 0.2 mm layers). About 1 hour, 8 g.
- **The temperature steps are in the config's layer change G-code, not in the model.** They assume 0.2 mm layers, so changing the layer height moves them off the labels.
- **Start:** it flushes 100 mm at 250 °C, cools to 230 °C, flushes 15 mm more, then waits. Pull the plastic away with pliers, check it is clean, and press the knob.
- **For PLA only.** PETG needs hotter bands: change `temps` in the model and the temperatures in the config.

| Result | Likely cause |
|---|---|
| Strings in the hot bands only | Too hot. Use the cleanest band that does not snap easily |
| Fine hairs in every band, popping, rough surface | Damp filament. Dry it and run the test again |
| Strings in every band after drying | Retraction, or a worn or dirty nozzle |
| Gaps or weak layers at the top | Too cold |

Record the result on the spool's page. Change the material's settings only if the spool was dried and stored sealed since, or mark the change provisional.

**To check for damp:** run the test, dry the spool, and run it again with the same file. Clearly fewer strings means it was damp. No real change means it was dry enough.
