-- ~/.config/hypr/hyprland.lua

--
-- Variables
--

local mod = "SUPER"
local terminal = "kitty"

--
-- Monitor
--

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

--
-- General
--

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 3,

        border_size = 1,
        ["col.active_border"] = "rgb(78a9ff)",

        layout = "dwindle",

        allow_tearing = false,
    },

    --
    -- Decoration
    --

    decoration = {
        rounding = 3,

        blur = {
            enabled = false,
            size = 3,
            passes = 2,
        },

        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
        },
    },

    --
    -- Animations
    --

    animations = {
        enabled = true,

        bezier = {
            {
                name = "easeOut",
                points = { 0.05, 0.9, 0.1, 1.0 },
            },
            {
                name = "easeInOut",
                points = { 0.65, 0, 0.35, 1 },
            },
        },

        animation = {
            {
                name = "windows",
                duration = 0.3,
                speed = 6,
                curve = "easeOut",
            },
            {
                name = "windowsIn",
                duration = 0.3,
                speed = 6,
                curve = "easeOut",
                style = "popin 80%",
            },
            {
                name = "windowsOut",
                duration = 0.3,
                speed = 6,
                curve = "easeInOut",
                style = "popin 80%",
            },
            {
                name = "border",
                duration = 0.3,
                speed = 6,
                curve = "easeOut",
            },
            {
                name = "fade",
                duration = 0.3,
                speed = 6,
                curve = "easeOut",
            },
            {
                name = "workspaces",
                duration = 0.3,
                speed = 6,
                curve = "easeInOut",
            },
        },
    },

    --
    -- Dwindle
    --

    dwindle = {
        preserve_split = true,
    },

    --
    -- Input
    --

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = true,
        },
    },

    --
    -- Misc
    --

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
    },
})

--
-- Applications
--

hl.bind(
    mod .. " + RETURN",
    hl.dsp.exec_cmd(terminal)
)

hl.bind(
    mod .. " + SPACE",
    hl.dsp.exec_cmd("wofi --show drun")
)

hl.bind(
    mod .. " + SHIFT + W",
    hl.dsp.exec_cmd("brave")
)

hl.bind(
    mod .. " + E",
    hl.dsp.exec_cmd("nautilus")
)

--
-- Window management
--

hl.bind(
    mod .. " + C",
    hl.dsp.window.close()
)

hl.bind(
    mod .. " + V",
    hl.dsp.window.float()
)


hl.bind(mod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))


hl.bind(
    mod .. " + SHIFT + M",
    hl.dsp.window.close()
)

--
-- Focus
--

hl.bind(
    mod .. " + H",
    hl.dsp.focus({ direction = "l" })
)

hl.bind(
    mod .. " + L",
    hl.dsp.focus({ direction = "r" })
)

hl.bind(
    mod .. " + K",
    hl.dsp.focus({ direction = "u" })
)

hl.bind(
    mod .. " + J",
    hl.dsp.focus({ direction = "d" })
)

--
-- Move windows
--

hl.bind(
    mod .. " + SHIFT + H",
    hl.dsp.window.move({ direction = "l" })
)

hl.bind(
    mod .. " + SHIFT + L",
    hl.dsp.window.move({ direction = "r" })
)

hl.bind(
    mod .. " + SHIFT + K",
    hl.dsp.window.move({ direction = "u" })
)

hl.bind(
    mod .. " + SHIFT + J",
    hl.dsp.window.move({ direction = "d" })
)

--
-- Workspaces
--

hl.bind(
    mod .. " + 1",
    hl.dsp.focus({ workspace = "1" })
)

hl.bind(
    mod .. " + 2",
    hl.dsp.focus({ workspace = "2" })
)

hl.bind(
    mod .. " + 3",
    hl.dsp.focus({ workspace = "3" })
)

hl.bind(
    mod .. " + 4",
    hl.dsp.focus({ workspace = "4" })
)

hl.bind(
    mod .. " + 5",
    hl.dsp.focus({ workspace = "5" })
)

hl.bind(
    mod .. " + 6",
    hl.dsp.focus({ workspace = "6" })
)

hl.bind(
    mod .. " + 7",
    hl.dsp.focus({ workspace = "7" })
)

hl.bind(
    mod .. " + 8",
    hl.dsp.focus({ workspace = "8" })
)

hl.bind(
    mod .. " + 9",
    hl.dsp.focus({ workspace = "9" })
)


--
-- Move focused window to workspace without following it
--

hl.bind(
    mod .. " + SHIFT + 1",
    hl.dsp.window.move({
        workspace = 1,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 2",
    hl.dsp.window.move({
        workspace = 2,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 3",
    hl.dsp.window.move({
        workspace = 3,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 4",
    hl.dsp.window.move({
        workspace = 4,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 5",
    hl.dsp.window.move({
        workspace = 5,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 6",
    hl.dsp.window.move({
        workspace = 6,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 7",
    hl.dsp.window.move({
        workspace = 7,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 8",
    hl.dsp.window.move({
        workspace = 8,
        follow = false,
    })
)

hl.bind(
    mod .. " + SHIFT + 9",
    hl.dsp.window.move({
        workspace = 9,
        follow = false,
    })
)

--
-- Volume
--

hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(
        "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"
    )
)

hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(
        "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
    )
)

hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(
        "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
    )
)

--
-- Brightness
--

hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(
        "brightnessctl set 5%+"
    )
)

hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(
        "brightnessctl set 5%-"
    )
)

--
-- Mouse bindings
--

hl.bind(
    mod .. " + mouse:272",
    hl.dsp.window.drag(),
    {
        mouse = true,
    }
)

hl.bind(
    mod .. " + mouse:273",
    hl.dsp.window.resize(),
    {
        mouse = true,
    }
)

--
-- Startup
--

hl.on(
    "hyprland.start",
    function()
        hl.exec_cmd("wayle panel start")
    end
)

hl.config({
    decoration = {
        blur = {
            enabled = true,
            size = 1,
            passes = 1,
        },
    },
})

hl.config({
    env = {
        "XCURSOR_THEME,Bibata-Modern-Classic",
        "XCURSOR_SIZE,14",
    },
})

hl.bind(mod .. " + W + N", hl.dsp.exec_cmd("wayle wallpaper next"))
hl.bind(mod .. " + W + P", hl.dsp.exec_cmd("wayle wallpaper previous"))

-- Chụp toàn màn hình
hl.bind("Print", hl.dsp.exec_cmd([[mkdir -p ~/Pictures/Screenshots && grim - | tee ~/Pictures/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png | wl-copy && notify-send 'Screenshot' 'Đã lưu và copy toàn màn hình']]))

-- Chụp vùng chọn
hl.bind("SHIFT + Print", hl.dsp.exec_cmd([[mkdir -p ~/Pictures/Screenshots && grim -g "$(slurp)" - | tee ~/Pictures/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png | wl-copy && notify-send 'Screenshot' 'Đã lưu và copy vùng chọn']]))

