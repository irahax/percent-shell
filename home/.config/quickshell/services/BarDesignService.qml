// PercentShell bar design profiles.
//
// These profiles adapt the visual language of RyoStore standalone bars to
// PercentShell's shared BarZone, BarChip and DynamicIsland components.
// They intentionally do not load a second shell or replace system services.

pragma Singleton

import QtQuick

QtObject {
    id: root

    // Keep sourceId for attribution and future one-to-one refinements. The
    // names exposed to users are PercentShell names, not upstream style names.
    readonly property var catalog: [
        { id: "percent", label: "Percent", sourceId: "native", note: "The original PercentShell design, refined with shared surfaces and spacing.", capsuleRoundness: 0.50, chipRoundness: 0.50, islandRoundness: 0.48, gap: 8, border: 1, sheen: true, tint: 0.00, rimTint: 0.00 },
        { id: "acanth", label: "Acanth", sourceId: "arcane", note: "Restrained corners and an illustrated, crafted surface.", capsuleRoundness: 0.20, chipRoundness: 0.18, islandRoundness: 0.24, gap: 5, border: 1, sheen: false, tint: 0.04, rimTint: 0.12 },
        { id: "prism", label: "Prism", sourceId: "chroma", note: "Colour-forward glass with crisp, separated modules.", capsuleRoundness: 0.50, chipRoundness: 0.46, islandRoundness: 0.50, gap: 9, border: 1, sheen: true, tint: 0.12, rimTint: 0.32 },
        { id: "pulse", label: "Pulse", sourceId: "dynamic-island", note: "A compact centre capsule with soft, quick transitions.", capsuleRoundness: 0.50, chipRoundness: 0.44, islandRoundness: 0.50, gap: 6, border: 0, sheen: true, tint: 0.04, rimTint: 0.08 },
        { id: "eon", label: "Eon", sourceId: "end-4-pc", note: "A balanced, layered bar with a clear visual hierarchy.", capsuleRoundness: 0.50, chipRoundness: 0.34, islandRoundness: 0.42, gap: 7, border: 1, sheen: true, tint: 0.07, rimTint: 0.14 },
        { id: "aether", label: "Aether", sourceId: "eridu", note: "Airy surfaces, wide breathing room and gentle highlights.", capsuleRoundness: 0.45, chipRoundness: 0.42, islandRoundness: 0.45, gap: 10, border: 0, sheen: true, tint: 0.10, rimTint: 0.22 },
        { id: "glassline", label: "Glassline", sourceId: "glasspane", note: "Translucent panels with a subtle luminous edge.", capsuleRoundness: 0.36, chipRoundness: 0.38, islandRoundness: 0.36, gap: 7, border: 1, sheen: true, tint: 0.16, rimTint: 0.30 },
        { id: "tally", label: "Tally", sourceId: "gokko", note: "Dense, compact modules with minimal visual separation.", capsuleRoundness: 0.50, chipRoundness: 0.50, islandRoundness: 0.50, gap: 5, border: 0, sheen: false, tint: 0.08, rimTint: 0.12 },
        { id: "sable", label: "Sable", sourceId: "hakuspace", note: "Quiet monochrome geometry and low-profile surfaces.", capsuleRoundness: 0.22, chipRoundness: 0.24, islandRoundness: 0.22, gap: 8, border: 1, sheen: false, tint: 0.03, rimTint: 0.08 },
        { id: "mosaic", label: "Mosaic", sourceId: "ii-p3drovfx", note: "Geometric blocks, tight joins and deliberate contrast.", capsuleRoundness: 0.20, chipRoundness: 0.14, islandRoundness: 0.24, gap: 10, border: 0, sheen: true, tint: 0.12, rimTint: 0.16 },
        { id: "mica", label: "Mica", sourceId: "imi", note: "Softly layered surfaces with compact, rounded controls.", capsuleRoundness: 0.28, chipRoundness: 0.28, islandRoundness: 0.30, gap: 6, border: 1, sheen: true, tint: 0.06, rimTint: 0.14 },
        { id: "halo", label: "Halo", sourceId: "internet-angel", note: "Bright translucent material and generous separation.", capsuleRoundness: 0.50, chipRoundness: 0.50, islandRoundness: 0.50, gap: 12, border: 1, sheen: true, tint: 0.16, rimTint: 0.35 },
        { id: "vesper", label: "Vesper", sourceId: "iris", note: "Elegant rounded modules with a vivid, controlled accent.", capsuleRoundness: 0.40, chipRoundness: 0.40, islandRoundness: 0.42, gap: 8, border: 1, sheen: true, tint: 0.10, rimTint: 0.24 },
        { id: "vellum", label: "Vellum", sourceId: "karuma", note: "Paper-like, squared shapes with quiet borders.", capsuleRoundness: 0.12, chipRoundness: 0.10, islandRoundness: 0.12, gap: 9, border: 1, sheen: false, tint: 0.02, rimTint: 0.05 },
        { id: "lumen", label: "Lumen", sourceId: "lumania", note: "Lightweight capsules with a soft glowing edge.", capsuleRoundness: 0.46, chipRoundness: 0.42, islandRoundness: 0.50, gap: 8, border: 0, sheen: true, tint: 0.14, rimTint: 0.32 },
        { id: "serein", label: "Serein", sourceId: "minflair", note: "Fluid, pill-shaped groups with a compact floating centre.", capsuleRoundness: 0.50, chipRoundness: 0.32, islandRoundness: 0.50, gap: 5, border: 0, sheen: true, tint: 0.06, rimTint: 0.16 },
        { id: "nomad", label: "Nomad", sourceId: "nomarchy", note: "Utility-first spacing and understated, robust shapes.", capsuleRoundness: 0.32, chipRoundness: 0.30, islandRoundness: 0.30, gap: 12, border: 1, sheen: false, tint: 0.04, rimTint: 0.08 },
        { id: "aphelion", label: "Aphelion", sourceId: "orbit", note: "A floating, circular rhythm around the central island.", capsuleRoundness: 0.50, chipRoundness: 0.40, islandRoundness: 0.50, gap: 7, border: 0, sheen: true, tint: 0.10, rimTint: 0.24 },
        { id: "slate", label: "Slate", sourceId: "oxta", note: "Angular, compact modules with a measured outline.", capsuleRoundness: 0.18, chipRoundness: 0.18, islandRoundness: 0.20, gap: 6, border: 1, sheen: false, tint: 0.03, rimTint: 0.08 },
        { id: "tern", label: "Tern", sourceId: "python", note: "Dense rounded components with a clean, practical finish.", capsuleRoundness: 0.50, chipRoundness: 0.50, islandRoundness: 0.50, gap: 4, border: 0, sheen: true, tint: 0.05, rimTint: 0.10 },
        { id: "quill", label: "Quill", sourceId: "qsbar", note: "Modular spacing and deliberately shaped groups.", capsuleRoundness: 0.28, chipRoundness: 0.25, islandRoundness: 0.30, gap: 10, border: 1, sheen: false, tint: 0.02, rimTint: 0.12 },
        { id: "ripple", label: "Ripple", sourceId: "ricelin", note: "Fluid pills, softened highlights and closely related shapes.", capsuleRoundness: 0.50, chipRoundness: 0.42, islandRoundness: 0.50, gap: 8, border: 0, sheen: true, tint: 0.12, rimTint: 0.25 },
        { id: "frost", label: "Frost", sourceId: "sparkfrost", note: "Frosted translucent surfaces with cool, bright edges.", capsuleRoundness: 0.42, chipRoundness: 0.40, islandRoundness: 0.45, gap: 9, border: 1, sheen: true, tint: 0.18, rimTint: 0.32 },
        { id: "kumo", label: "Kumo", sourceId: "sukunabikona", note: "Cloud-like capsules with generous spacing and soft material.", capsuleRoundness: 0.50, chipRoundness: 0.50, islandRoundness: 0.50, gap: 12, border: 0, sheen: true, tint: 0.06, rimTint: 0.20 },
        { id: "tandem", label: "Tandem", sourceId: "tansu", note: "Linked sections with a consistent rhythm and medium corners.", capsuleRoundness: 0.35, chipRoundness: 0.35, islandRoundness: 0.35, gap: 7, border: 1, sheen: true, tint: 0.07, rimTint: 0.18 },
        { id: "rosette", label: "Rosette", sourceId: "valentines", note: "Soft, rounded shapes with a warmer accent tint.", capsuleRoundness: 0.50, chipRoundness: 0.42, islandRoundness: 0.50, gap: 8, border: 1, sheen: true, tint: 0.12, rimTint: 0.25 },
        { id: "balance", label: "Balance", sourceId: "waage", note: "Symmetric, precise geometry with restrained surfaces.", capsuleRoundness: 0.24, chipRoundness: 0.24, islandRoundness: 0.24, gap: 11, border: 1, sheen: false, tint: 0.02, rimTint: 0.07 }
    ]

    function item(id: string): var {
        const match = root.catalog.find(entry => entry.id === id)
        return match ?? root.catalog[0]
    }

    readonly property var current: root.item(SettingsService.barDesign)

    function select(id: string): void {
        if (root.catalog.some(entry => entry.id === id))
            SettingsService.set("barDesign", id)
    }
}
