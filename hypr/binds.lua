-- sets super key as main mod
local mainMod = "SUPER"


-- window stuff
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun -modi drun -show-icons -theme-str 'entry{placeholder: \"Search Apps\";}'"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(hypr_terminal))
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(hypr_file_manager))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + G", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + Q", hl.dsp.window.fullscreen({mode = "fullscreen", action = "toggle"}))

hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(hypr_notepad))

-- reload waybar
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("~/.config/waybar/launch.sh"))


-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({direction = "left"}))
hl.bind(mainMod .. " + right", hl.dsp.focus({direction = "right"}))
hl.bind(mainMod .. " + up",    hl.dsp.focus({direction = "up"}))
hl.bind(mainMod .. " + down",  hl.dsp.focus({direction = "down"}))

-- move focused window with mainMod + SHIFT + arrow keys
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({direction = "left"}))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({direction = "right"}))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({direction = "up"}))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({direction = "down"}))

-- cycle windows w/ ALT+TAB
hl.bind("ALT + TAB", hl.dsp.window.cycle_next())
hl.bind("ALT + SHIFT + TAB", hl.dsp.focus({workspace = "e-1"}))

-- move focused window smoothly with mainMod + CONTROL + arrow keys
local moveRate = 20
hl.bind(mainMod .. " + CONTROL + left",  hl.dsp.window.move({x = -moveRate, y = 0, relative = true}), {repeating = true})
hl.bind(mainMod .. " + CONTROL + right", hl.dsp.window.move({x =  moveRate, y = 0, relative = true}), {repeating = true})
hl.bind(mainMod .. " + CONTROL + up",    hl.dsp.window.move({x = 0, y = -moveRate, relative = true}), {repeating = true})
hl.bind(mainMod .. " + CONTROL + down",  hl.dsp.window.move({x = 0, y =  moveRate, relative = true}), {repeating = true})

-- resize focused window with mainMid + ALT + arrow keys
local scaleRate = 20
hl.bind(mainMod .. " + ALT + left",  hl.dsp.window.resize({x = -scaleRate, y = 0, relative = true}), {repeating = true})
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.resize({x =  scaleRate, y = 0, relative = true}), {repeating = true})
hl.bind(mainMod .. " + ALT + up",    hl.dsp.window.resize({x = 0, y =  -scaleRate, relative = true}), {repeating = true})
hl.bind(mainMod .. " + ALT + down",  hl.dsp.window.resize({x = 0, y =  scaleRate, relative = true}), {repeating = true})


-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- new workspace
hl.bind(mainMod .. " + TAB", hl.dsp.focus({workspace = "emptynm"}))


-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))


-- scroll workspaces w/ mainMod + something else
hl.bind(mainMod .. " + page_down", hl.dsp.focus({workspace = "e+1"}))
hl.bind(mainMod .. " + page_up", hl.dsp.focus({workspace = "e-1"}))

-- scroll workspaces w/ mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))


-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- screenshot
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m output -z --clipboard-only"))
hl.bind(mainMod .. " + PRINT",         hl.dsp.exec_cmd("hyprshot -m window -z --clipboard-only"))
hl.bind(mainMod .. " + SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot -m region -z --clipboard-only"))


-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })


-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


-- Requires playerctl
hl.bind(mainMod .. " + XF86AudioNext", hl.dsp.exec_cmd("playerctld shift"),   { locked = true })
hl.bind(mainMod .. " + XF86AudioPrev", hl.dsp.exec_cmd("playerctld unshift"), { locked = true })
