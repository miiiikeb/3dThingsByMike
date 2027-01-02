# SUNLU PETG-CF (carbon fibre), black

**Status:** not tested. **Needs a hardened nozzle.** The MK3S has a brass one, which carbon fibre wears out quickly.

## Current settings

Starting points only, from [`SUNLU_PETG-CF_filament.ini`](../../2403_SailBattenStay/SUNLU_PETG-CF_filament.ini).

| Setting | Value | Why |
|---|---|---|
| Nozzle, first layer / rest | 250 / 250 °C | Top of the label range |
| Bed | 70 °C | Top of the label range |
| Retraction | 1 mm | From the PETG profile |
| Maximum flow | 6 mm³/s | Starting guess |
| Fan | 20–30%, bridges 50% | Starting guess |
| Linear advance | K0.05 | From Prusa's Kimya PETG Carbon profile |

Label range: nozzle 240–250 °C, bed 50–70 °C. Density is assumed, so gram figures are estimates.

## Spools

None recorded yet.

## History

- **30 December 2026:** config made for the sail batten stay, then set aside for plain PETG because the nozzle is brass.
