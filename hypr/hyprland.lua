-- Variables

local mainMod     = "SUPER"
local scripts     = "~/.config/hypr"
local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "fuzzel"
local browser     = "firefox"
local messenger   = "Telegram"

local awww        = "awww-daemon"
local wallpapper  = scripts .. "/wallpapper.sh"
local waybar      = "waybar"
local hypridle    = "hypridle"
local hyprsun     = "hyprsunset"
local workspace   = scripts .. "/workspace5.sh"

-- Monitor

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@100",
    bitdepth = 8,
    position = "0x0",
    scale    = "1",
})


-- Autostart

hl.on("hyprland.start", function()
    hl.exec_cmd(awww)
    hl.exec_cmd(waybar)
    hl.exec_cmd(wallpapper)
    hl.exec_cmd(workspace)
    hl.exec_cmd(hypridle)
    hl.exec_cmd(hyprsun)
end)


-- Environment

hl.env("XCURSOR_SIZE", "18")
hl.env("HYPRCURSOR_SIZE", "18")


-- Look and feel

hl.config({
    general = {
        layout           = "scrolling",
        gaps_in          = 2,
        gaps_out         = 2,
        border_size      = 0,
        resize_on_border = true,
        allow_tearing    = false,
    },

    decoration = {
        rounding         = 10,
        rounding_power   = 4,
        active_opacity   = 0.85,
        inactive_opacity = 0.66,

        shadow = {
            enabled = false,
        },

        blur = {
            enabled  = true,
            size     = 2,
            passes   = 4,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})


-- Animation curves

hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1},   {0.32, 1} } })
hl.curve("linear",       { type = "bezier", points = { {0, 0},      {1, 1}    } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.5},  {0.75, 1} } })
hl.curve("quick",        { type = "bezier", points = { {0.15, 0},   {0.1, 1}  } })
hl.curve("easy",         { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })


-- Animations

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })

-- Workspace switch: soft slide with fade
hl.animation({ leaf = "workspaces",    enabled = true, speed = 4,    bezier = "easeOutQuint", style = "slidefade 20%" })


-- Layouts

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },
})
hl.workspace_rule({ workspace = "5", layout = "dwinidle" })


-- Misc

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        vrr                     = 2,
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})


-- Input

hl.config({
    input = {
        kb_layout    = "us,ru",
        kb_options   = "grp:alt_shift_toggle",
        follow_mouse = 1,
        sensitivity  = 0,
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})


-- Binds: programs

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + space",  hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + F",      hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + T",      hl.dsp.exec_cmd(messenger))
hl.bind(mainMod .. " + F1",     hl.dsp.exec_cmd(terminal .. " nano " .. scripts .. "/hyprland.lua"))
hl.bind(mainMod .. " + V",      hl.dsp.exec_cmd(terminal .. " nvim '+Explore ~/'"))
hl.bind(mainMod .. " + O",      hl.dsp.exec_cmd("obs"))

-- Binds: windows

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
--hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen())


-- Binds: focus and scrolling layout

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + J", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + P", hl.dsp.layout("promote"))


-- Binds: workspaces

hl.bind(mainMod .. " + TAB",         hl.dsp.exec_cmd(scripts .. "/cycle-ws.sh"))
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.exec_cmd(scripts .. "/cycle-ws.sh prev"))

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))


-- Binds: mouse

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Binds: media keys

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


-- Window rules

hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})
