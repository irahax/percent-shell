-- ╭──────────────────────────────────────────────────────────────────────────╮
-- │                                                                          │
-- │   E N V                                                                  │
-- │   environment variables                                                  │
-- │                                                                          │
-- │   github.com/andreumassanet/impasto                                      │
-- │                                                                          │
-- ╰──────────────────────────────────────────────────────────────────────────╯

hl.env("XCURSOR_SIZE",    "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- · cursor theme: a vector hyprcursor so shake-to-find (input.lua) magnifies
-- · it cleanly. The shell rebuilds it in the chosen colour; Bibata is the
-- · XCursor fallback. `./setup cursors` fetches both.
hl.env("HYPRCURSOR_THEME", "percentshell-cursor")
hl.env("XCURSOR_THEME",    "Bibata-Modern-Classic")

-- · Qt platform theme; the palette push writes qt6ct's colour scheme.
-- · Quickshell draws from its own Theme.qml and is unaffected.
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- · user folders from user-dirs.dirs, since their names are localised. Parsed
-- · directly because `xdg-user-dir` returns $HOME for an unset key.
local home   = os.getenv("HOME")
local config = os.getenv("XDG_CONFIG_HOME") or home .. "/.config"

-- Original RyoStore package module URIs and PercentShell adapters.
local qmlRoot = config .. "/quickshell"
local compatRoot = qmlRoot .. "/compat"
local dataRoot = os.getenv("XDG_DATA_HOME") or home .. "/.local/share"
local importPaths = { compatRoot, qmlRoot }
local inheritedImports = os.getenv("QML_IMPORT_PATH")
if inheritedImports and inheritedImports ~= "" then
    table.insert(importPaths, inheritedImports)
end
local qmlImports = table.concat(importPaths, ":")
hl.env("QML_IMPORT_PATH", qmlImports)
hl.env("QML2_IMPORT_PATH", qmlImports)
hl.env("PERCENTSHELL_RYOSTORE", dataRoot .. "/percentshell/ryostore")


local function user_dirs()
    local dirs = {}
    local file = io.open(config .. "/user-dirs.dirs")
    if not file then return dirs end
    for line in file:lines() do
        local name, value = line:match('^XDG_(%u+)_DIR="(.*)"$')
        if name then
            local rest = value:match("^%$HOME(.*)$")
            dirs[name] = (rest and home .. rest or value):gsub("\\(.)", "%1")
        end
    end
    file:close()
    return dirs
end

-- · capture folders, shared by the shell and hyprshot. XDG_SCREENSHOTS_DIR,
-- · XDG_SCREENCASTS_DIR and XDG_CAMERA_DIR in user-dirs.dirs override the
-- · defaults; the camera's is where GNOME's camera puts its photos.
local dirs       = user_dirs()
local captures   = dirs.SCREENSHOTS or (dirs.PICTURES or home) .. "/Screenshots"
local recordings = dirs.SCREENCASTS or (dirs.VIDEOS or home) .. "/Screencasts"
local camera     = dirs.CAMERA or (dirs.PICTURES or home) .. "/Camera"
hl.env("PERCENTSHELL_CAPTURES",   captures)
hl.env("HYPRSHOT_DIR",       captures)
hl.env("PERCENTSHELL_RECORDINGS", recordings)
hl.env("PERCENTSHELL_CAMERA",     camera)
