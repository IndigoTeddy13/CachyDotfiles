-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
local colors = require("hyprcolors")
require("environment")
require("monitors")


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "ghostty"
-- local fileManager = "dolphin"
local emojiSelector = "~/.local/bin/emoji-launcher"
local menu = "rofi -show favorites"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function () 
    -- Critical environment:
    hl.exec_cmd("source ~/.profile")
    hl.exec_cmd("~/.local/bin/launch-ssh-agent")
    hl.exec_cmd("sleep 3 && keepassxc") -- "gnome-keyring-daemon --start --components=secrets,ssh,pkcs11"
    -- hl.exec_cmd("gnome-keyring-daemon --start --components=secrets,ssh,pkcs11")
    -- hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    -- hl.exec_cmd("sleep 3 && /usr/lib/goa-daemon --replace")
    -- Essential utilities:
    hl.exec_cmd("~/.local/bin/reload-xdg-portals")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("~/.local/bin/poll-upower")
    -- XWayland setup:
    hl.exec_cmd("xrdb -merge ~/.Xresources")
    hl.exec_cmd("xsettingsd")
    -- Systray applets:
    hl.exec_cmd("sleep 3 && cachy-update --tray")
    hl.exec_cmd("fcitx5 -d")
    hl.exec_cmd("copyq --start-server")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("sleep 3 && flatpak run it.mijorus.gearlever --fetch-updates")
    -- Other utilities
    -- hl.exec_cmd("ollama serve")
    -- Settings to prevent systemd from skipping the XF86PowerOff keybind:
    hl.exec_cmd("~/.local/bin/spawn-inhibitor")
    hl.on(
        "hyprland.shutdown", function()
            hl.exec_cmd("~/.local/bin/kill-inhibitor")
        end
    )
end)

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    xwayland = {
        force_zero_scaling = true
    }
})

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 4,

        col = {
            active_border   = { colors = {colors.on_primary_fixed_variant, colors.tertiary_fixed_dim}, angle = 45 },
            inactive_border = tonumber(colors.surface_variant:sub(1, 6) .. "aa", 16),
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 3,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- shadow = {
        --     enabled      = true,
        --     range        = 4,
        --     render_power = 3,
        --     color        = 0x000000ff,
        -- },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 800, dampening = 75 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
hl.window_rule({
    name  = "no-gaps-wtv1",
    match = { float = false, workspace = "w[tv1]" },
    border_size = 0,
    rounding    = 0,
})
hl.window_rule({
    name  = "no-gaps-f1",
    match = { float = false, workspace = "f[1]" },
    border_size = 0,
    rounding    = 0,
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
        disable_splash_rendering = true, -- disables splash screen entirely
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
        },
    },
    cursor = {
        no_hardware_cursors = 0 -- 0 means hardware cursors, 1 means software cursors, 2 (default) means auto
    }
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
-- hl.device({
--     name        = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })


---------------------
---- KEYBINDINGS ----
---------------------

-- Sets "Windows" key as main modifier
local mainMod = "SUPER"

-- Clipboard via CopyQ
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("copyq show"))

-- KeePassXC
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("keepassxc"))

-- Screenshot region and save to clipboard
hl.bind(mainMod .. "  + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-region")) -- grimblast --notify copy area
hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen pick")) -- grimblast --notify copy screen

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exit())
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Backspace", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(emojiSelector))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("loginctl lock-session"))

-- Sleep on screen close or sleep button press, force lock on screen open
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("noctalia msg panel-toggle session"),  { release = true })
hl.bind("XF86Sleep", hl.dsp.exec_cmd("systemctl suspend"),     { release = true, locked = true })
hl.bind("switch:on:Lid", hl.dsp.exec_cmd("systemctl suspend"), { locked = true })
hl.bind("switch:off:Lid", hl.dsp.exec_cmd("loginctl lock-session"),   { locked = true })

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("noctalia msg volume-up"),     { locked = true, repeating = true }) -- wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("noctalia msg volume-down"),     { locked = true, repeating = true }) -- wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("noctalia msg volume-mute"),   { locked = true, repeating = true }) -- wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("noctalia msg mic-mute"),    { locked = true, repeating = true }) -- wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

-- Laptop multimedia keys for brightness
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("noctalia msg brightness-up"), { locked = true, repeating = true }) -- brightnessctl s 5%+
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"), { locked = true, repeating = true }) -- brightnessctl s 5%-
hl.bind("XF86KbdBrightnessUp",   hl.dsp.exec_cmd("noctalia msg kbd-brightness-up"),   { locked = true, repeating = true }) -- brightnessctl -d '*kbd_backlight' s 1+
hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd("noctalia msg kbd-brightness-down"), { locked = true, repeating = true }) -- brightnessctl -d '*kbd_backlight' s 1-

-- Requires playerctl
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("noctalia msg media toggle"), { locked = true }) -- playerctl play-pause
hl.bind("XF86AudioStop",  hl.dsp.exec_cmd("noctalia msg media stop"),   { locked = true }) -- playerctl stop
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("noctalia msg media previous"),  { locked = true }) -- playerctl previous
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("noctalia msg media next"),      { locked = true }) -- playerctl next

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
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

-- Float dialog and splash windows
hl.window_rule({
    name = "float-dialog",
    match = { class = "^(dialog)$" },
    float = true,
})
hl.window_rule({
    name = "float-splash",
    match = { class = "^(splash)$" },
    float = true,
})

-- Float xeyes
hl.window_rule({
    name = "xeyes-fixes",
    match = { class = "XEyes" },
    float = true,
    center = true,
    size = { 150, 100 },
    pin = true,
})

-- Window rules for picture-in-picture (case insensitive to capture both Firefox and Chromium browsers)
hl.window_rule({
    name = "pip-fixes",
    match = { title = "(?i)^(picture-in-picture).*" },
    float = true,
    center = true,
    size = { 480, 270 },
    pin = true,
})

-- Window rules for CopyQ
hl.window_rule({
    name = "copyq-fixes",
    match = { class = "(com.github.hluk.copyq)"},
    float = true,
    center = true,
    size = {720, 450},
    workspace = "unset",
})

-- Window rules for Noctalia settings
hl.window_rule({
    name = "noctalia-fix",
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = { 1080, 920 },
})
hl.layer_rule({
  name = "noctalia",
    match = {
        namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
    },
    no_anim = true,
    ignore_alpha = 0.5,
    blur = true,
    blur_popups = true,
})

-- Window rules for KeePassXC
hl.window_rule({
    name = "keepassxc-fix",
    match = { class = "(org.keepassxc.KeePassXC)" },
    float = true,
    center = true,
    size = {1080, 750},
    workspace = "unset",
})

-- Window rules for other apps/utilities
hl.window_rule({
    name = "pavucontrol-fix",
    match = { class = "org.pulseaudio.pavucontrol" },
    workspace = "unset",
})
hl.window_rule({
    name = "fcitx5-config-fix",
    match = { class = "org.fcitx.fcitx5-config-qt" },
    workspace = "unset",
})
hl.window_rule({
    name = "xdg-desktop-portal-gtk-fix",
    match = { class = "xdg-desktop-portal-gtk" },
    workspace = "unset"
})
