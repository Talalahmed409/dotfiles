-- Startup page / dashboard (folke/snacks.nvim)
--
-- This file overrides LazyVim's defaults, so everything you see on the
-- start screen is editable here.
--
--   * header   -> ASCII art shown on top
--   * keys     -> the shortcut list (add, remove or reorder entries)
--   * sections -> what gets rendered, top to bottom
--
-- Available sections:
--   header, keys, startup, session, recent_files, projects, terminal
--
-- Examples:
--   { section = "recent_files", limit = 5 }        -- last opened files
--   { section = "recent_files", cwd = true, limit = 8 }
--   { section = "projects", limit = 4 }
--   { section = "terminal", cmd = "fortune -s", height = 5, padding = 1 }
--
-- Full reference:
--   ~/.local/share/nvim/lazy/snacks.nvim/lua/snacks/dashboard.lua
return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      -- Layout
      width = 60, -- max width of the dashboard content
      row = nil, -- nil = center vertically
      col = nil, -- nil = center horizontally
      pane_gap = 4, -- space between side-by-side panes

      preset = {
        -- Replace this with your own ASCII art, or set to nil to hide it.
        header = [[
          ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z
          ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z    
          ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z       
          ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z         
          ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║           
          ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝           
   ]],

        -- Shortcuts. `key` is the letter you press.
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "p", desc = "Projects", action = ":lua Snacks.picker.projects()" },
          { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "l", desc = "Lazy", action = ":Lazy" },
        },
      },

      -- What is rendered, top to bottom.
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      },
    },
  },
}
