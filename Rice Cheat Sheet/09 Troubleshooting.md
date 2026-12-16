# Troubleshooting

| Problem | Fix |
|---|---|
| Windows stopped tiling | `pgrep -il aerospace` → `open -a AeroSpace` → `aerospace reload-config` |
| A window is floating | focus it, ⌥ ⇧ Space |
| Layout is a mess | ⌥ ⇧ ; then R |
| Window peeks through the bar | raise `outer.top` in aerospace.toml |
| ⌘ Space does nothing | open Raycast; turn on Launch at Login |
| Caps Lock acts as Caps Lock | toggle Karabiner in Allow in the Background off/on |
| Icons show as boxes | font isn't a Nerd Font; check `font_family` in kitty.conf |
| Lost a window | `aerospace list-windows --all` |
| brew can't install an app | System Settings → Privacy & Security → App Management → allow kitty |
| Bar items look wrong | `sketchybar --reload`, then check `sketchybar --query <item>` |
