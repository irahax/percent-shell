# RyoStore bar integration

## Runtime status

The 26 package trees under `vendor/ryostore/subshells/` remain verbatim vendor
sources. They are not all runnable as isolated QML components: package entry
points, shell ownership, shared services and dependency graphs differ.

Two original entries are integrated: **Waage** and **Orbit**. PercentShell
loads `waage/qml/components/bar/waage/Main.qml` as its own `PanelWindow`, and
`orbit/qml/components/bar/orbit/Main.qml` as its native Quickshell `Scope`.
Neither is rendered through `BarPreview`, `BarZone` or `BarChip`.

## Hosting

- `BarPackageHost.qml` creates the original package component with its
  required `modelData` screen property and destroys it when the host closes.
- The installer links
  `~/.local/share/percentshell/ryostore` to this checkout's
  `vendor/ryostore` directory. The vendor source remains unmodified.
- Hyprland exports the compatibility module paths before Quickshell starts.
- The `compat/Ryoku/Ui/Singletons`, `compat/shell/services` and
  `compat/shell/barkit` modules adapt the small API surface Waage currently
  reads, using PercentShell's own Hyprland, statistics, battery, media, theme
  and power-profile services.

The bridge does not start another compositor daemon or WM service. Surface
requests are routed to PercentShell's own `percentshell open` command.

## Known differences and validation

- AI-usage providers are not configured by this bridge, so Waage's optional
  AI-usage pill stays hidden.
- The public `StyleRect` API is currently backed by QtQuick Rectangle; the
  upstream Lithic cut-shape renderer has not been imported.
- Orbit uses PercentShell audio and network services through adapters. VPN
  detection is not exposed by the current bridge and is reported inactive.
- Source wiring is implemented, but graphical runtime validation still has
  to be performed on Debian 13 / Quickshell 0.3.0.
- Remaining packages are vendored only; they are not in the user-facing
  selector until their own dependency/runtime adapters are complete.

## Package inventory

| Source package | Source status | Runtime status |
|---|---|---|
| arcane | Vendored | Not integrated |
| chroma | Vendored | Not integrated |
| dynamic-island | Vendored | Not integrated |
| end-4-pc | Vendored | Not integrated |
| eridu | Vendored | Not integrated |
| glasspane | Vendored | Not integrated |
| gokko | Vendored | Not integrated |
| hakuspace | Vendored | Not integrated |
| ii-p3drovfx | Vendored | Not integrated |
| imi | Vendored | Not integrated |
| internet-angel | Vendored | Not integrated |
| iris | Vendored | Not integrated |
| karuma | Vendored | Not integrated |
| lumania | Vendored | Not integrated |
| minflair | Vendored | Not integrated |
| nomarchy | Vendored | Not integrated |
| orbit | Vendored | Not integrated |
| oxta | Vendored | Not integrated |
| python | Vendored | Not integrated |
| qsbar | Vendored | Not integrated |
| ricelin | Vendored | Not integrated |
| sparkfrost | Vendored | Not integrated |
| sukunabikona | Vendored | Not integrated |
| tansu | Vendored | Not integrated |
| valentines | Vendored | Not integrated |
| waage | Vendored | Integrated; runtime test pending |
| orbit | Vendored | Integrated; runtime test pending |

“Integrated” means the original entry point is connected to the PercentShell
runtime through the declared compatibility surface. It does not mean every
optional feature is available or that graphical runtime testing has passed.
