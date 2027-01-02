# PercentShell Bar Designs

PercentShell keeps one bar engine and one set of system services. A design changes the visual language of that bar; it does not replace the modules, workspace state, notifications, media controls, Dynamic Island, or service layer.

## Selection model

- **Design** chooses the visual profile: shape, corner roundness, spacing, border weight, tint, and sheen.
- **Layout** chooses where the left and right groups sit: Grouped, Spread, One island, or Bezel.
- Existing bar module arrangements and per-module settings remain independent of both choices.
- The initial default remains **Percent**, so existing users keep the familiar layout when they upgrade.

The current picker still drives PercentShell's shared `BarZone`, `BarChip`, and `DynamicIsland` components. Separately, the complete source packages for all 26 standalone-bar entries have now been copied verbatim into `vendor/ryostore/subshells/`. The package source, QML, assets, manifests, tests, previews, metadata and original license/provenance files are retained. The vendored source is not yet wired into the live bar runtime: the next integration phase must bridge each package's shell services, imports, settings and compositor APIs before a design can run as its original implementation.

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

The original RyoStore package trees are vendored under `vendor/ryostore/subshells/`, pinned to commit `a422d7cd630705451f51762745e1fccdef5cd8e5`. The importer copies package directories without rewriting QML, assets, manifests, IDs or package metadata, and verifies every manifest-listed file size and SHA-256 digest before copying. The resulting source inventory is recorded in `vendor/ryostore/UPSTREAM.md`.

Each package retains its own `LICENSE`, `NOTICE`, `PROVENANCE.txt`, `README.md`, manifest, QML, data, assets, tests and screenshots. Those per-package licensing terms differ; review the exact package files before making changes or redistributing it. The vendoring step does not grant PercentShell ownership of upstream code. Visible product labels can be mapped to PercentShell names in the native UI, but copyright, provenance and legally required attribution must remain. The repository's root `LICENSE` remains unchanged.
