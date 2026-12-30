# PercentShell Bar Designs

PercentShell keeps one bar engine and one set of system services. A design changes the visual language of that bar; it does not replace the modules, workspace state, notifications, media controls, Dynamic Island, or service layer.

## Selection model

- **Design** chooses the visual profile: shape, corner roundness, spacing, border weight, tint, and sheen.
- **Layout** chooses where the left and right groups sit: Grouped, Spread, One island, or Bezel.
- Existing bar module arrangements and per-module settings remain independent of both choices.
- The initial default remains **Percent**, so existing users keep the familiar layout when they upgrade.

The current implementation is a native PercentShell adaptation layer. The design profiles use the existing `BarZone`, `BarChip`, and `DynamicIsland` components, with shared settings and services. They are not separate full-shell installs, and this first pass does not claim pixel-for-pixel parity with every upstream subshell.

## Design catalogue

The names presented in PercentShell are intentionally different from the RyoStore item names. The source mapping below is retained for attribution and future refinement.

| PercentShell design | RyoStore reference |
| --- | --- |
| Acanth | [arcane](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/arcane) |
| Prism | [chroma](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/chroma) |
| Pulse | [dynamic-island](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/dynamic-island) |
| Eon | [end-4-pc](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/end-4-pc) |
| Aether | [eridu](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/eridu) |
| Glassline | [glasspane](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/glasspane) |
| Tally | [gokko](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/gokko) |
| Sable | [hakuspace](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/hakuspace) |
| Mosaic | [ii-p3drovfx](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/ii-p3drovfx) |
| Mica | [imi](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/imi) |
| Halo | [internet-angel](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/internet-angel) |
| Vesper | [iris](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/iris) |
| Vellum | [karuma](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/karuma) |
| Lumen | [lumania](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/lumania) |
| Serein | [minflair](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/minflair) |
| Nomad | [nomarchy](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/nomarchy) |
| Aphelion | [orbit](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/orbit) |
| Slate | [oxta](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/oxta) |
| Tern | [python](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/python) |
| Quill | [qsbar](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/qsbar) |
| Ripple | [ricelin](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/ricelin) |
| Frost | [sparkfrost](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/sparkfrost) |
| Kumo | [sukunabikona](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/sukunabikona) |
| Tandem | [tansu](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/tansu) |
| Rosette | [valentines](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/valentines) |
| Balance | [waage](https://github.com/Ryoku-dev/ryostore/tree/unstable-dev/subshells/waage) |

**Percent** is the native PercentShell design and has no RyoStore source item.

The catalogue contains the 26 RyoStore entries whose manifests identify a standalone bar. Other store entries such as widget packs, launchers, docks, and lock screens are not presented as bar designs.

## Widget direction

Widgets remain the next design phase. The existing desktop widget engine and its saved layouts should remain intact. A future widget design layer can introduce widget-specific profiles for shape, density, typography, material, and motion, with an optional link to the active bar palette. A bar design must not silently change widget layouts or saved widget data.

## Source and licensing notes

This first pass uses original PercentShell QML and design tokens; it does not copy upstream bar QML or artwork. The source mapping is documented so each visual reference remains traceable. Any later direct source or asset port must retain that item's own license, provenance file, copyright notices, and required attributions. The repository's root `LICENSE` remains unchanged.
