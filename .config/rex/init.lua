-- tmux (~/.tmux.conf), prefix ctrl+a
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>z", "pane.zoom")

-- tmux default prefix keys (punctuation is written unshifted: shift+7 is &)
for _, direction in ipairs({ "left", "down", "up", "right" }) do
  rex.bind("ctrl+a>" .. direction, "pane.focus", { direction = direction })
  rex.bind("ctrl+a>ctrl+" .. direction, "pane.resize", { direction = direction, amount = 1 })
  rex.bind("ctrl+a>alt+" .. direction, "pane.resize", { direction = direction, amount = 5 })
end
for index = 1, 9 do
  rex.bind("ctrl+a>" .. index, "client.tab.goto", { index = index })
end
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>shift+7", "client.tab.close")
rex.bind("ctrl+a>o", "pane.focus_next")
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>shift+1", "pane.move_to_new_tab")
rex.bind("ctrl+a>shift+e", "pane.balance")
rex.bind("ctrl+a>shift+t", "pane.rename")
rex.bind("ctrl+a>shift+8", "pane.new_floating")
rex.bind("ctrl+a>[", "pane.copy_mode.enter")
rex.bind("ctrl+a>]", "pane.paste")
rex.bind("ctrl+a>s", "session.switch")
rex.bind("ctrl+a>shift+9", "session.previous")
rex.bind("ctrl+a>shift+0", "session.next")
rex.bind("ctrl+a>shift+4", "session.rename")
rex.bind("ctrl+a>w", "pane.go_to")
rex.bind("ctrl+a>f", "pane.go_to")
rex.bind("ctrl+a>shift+;", "client.palette.toggle")

-- cmd+k clears the terminal; session picker moves to shift+cmd+k
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- Ghostty (~/.config/ghostty/config), natural text editing; won over WezTerm
rex.bind("alt+left", "pane.send_key", { key = "alt+b" })
rex.bind("alt+right", "pane.send_key", { key = "alt+f" })
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("alt+backspace", "pane.send_key", { key = "ctrl+w" })
rex.bind("alt+delete", "pane.send_key", { key = "alt+d" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("cmd+delete", "pane.send_key", { key = "ctrl+k" })
