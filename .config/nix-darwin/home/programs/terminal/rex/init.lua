-- Migrated from tmux (~/.config/tmux/tmux.conf) and Ghostty.

-- tmux prefix: ctrl+space
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+j", "pane.send_key", { key = "ctrl+j" }) -- pi newline, as in tmux

-- vim-tmux-navigator: ctrl+h/k/l move between panes, but go to (n)vim/fzf
-- so smart-splits handles its own splits. ctrl+j stays with pi, as in tmux.
local function navigate(direction)
  return function(ctx)
    local sid = ctx.session_id or rex.session_id
    local ok, p = pcall(rex.call, "block.method", { session_id = sid, block_id = ctx.block_id, method = "process" })
    local name = ok and p and p.foreground and p.foreground.name or ""
    if name:match("^%.?g?n?vim") or name:match("^view") or name == "fzf" then
      return false -- send the key to the program
    end
    rex.session.focus_direction({ session_id = sid, direction = direction })
    return true
  end
end
rex.bind("ctrl+h", navigate("left"))
rex.bind("ctrl+k", navigate("up"))
rex.bind("ctrl+l", navigate("right"))
rex.bind("ctrl+space>r", "client.config.reload")

rex.bind("ctrl+space>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>l", "pane.focus", { direction = "right" })

rex.bind("ctrl+space>alt+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+space>alt+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+space>alt+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+space>alt+l", "pane.resize", { amount = 5, direction = "right" })

-- Repeat mode for tmux "bind -r" bindings
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+space>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/alt+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/alt+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/alt+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/alt+l", "pane.resize", { amount = 5, direction = "right" })

rex.bind("shift+left", "client.tab.previous")
rex.bind("shift+right", "client.tab.next")
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")
rex.bind("ctrl+space>n", "client.tab.next")
rex.bind("ctrl+space>p", "client.tab.previous")

rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("alt+shift+left", "client.tab.move.backward") -- shift+arrows switch tabs, alt+shift+arrows move them
rex.bind("alt+shift+right", "client.tab.move.forward")
rex.bind("ctrl+space>-", "pane.split", { direction = "down" })
rex.bind("ctrl+space>shift+\\", "pane.split", { direction = "right" })

-- Sessions: picker like tmux prefix+s; prev/next mirror the tab keys above
rex.bind("ctrl+space>s", "session.switch")
rex.bind("ctrl+space>,", "client.tab.rename") -- tmux prefix+,
rex.bind("ctrl+space>shift+4", "session.rename") -- $, as in tmux
rex.bind("shift+up", "session.previous")
rex.bind("shift+down", "session.next")
rex.bind("alt+shift+k", "session.previous")
rex.bind("alt+shift+j", "session.next")

-- tmux defaults: zoom, close pane, close tab, go to tab N
rex.bind("ctrl+space>z", "pane.zoom")
rex.bind("ctrl+space>x", "pane.close")
rex.bind("ctrl+space>shift+7", "client.tab.close") -- &
for i = 1, 9 do
  rex.bind("ctrl+space>" .. i, "client.tab.goto", { index = i })
end
