-- Start screen: personal logo in a Catppuccin Mocha gradient, plus a time-of-day greeting.
local logo = {
  "███╗   ██╗██╗   ██╗██╗███╗   ███╗          Z",
  "████╗  ██║██║   ██║██║████╗ ████║      Z    ",
  "██╔██╗ ██║██║   ██║██║██╔████╔██║   z       ",
  "██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║ z         ",
  "██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║           ",
  "╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝           ",
}

-- one Mocha color per logo line, top to bottom
local gradient = { "mauve", "pink", "flamingo", "maroon", "peach", "yellow" }

local function header()
  local text = {}
  for i, line in ipairs(logo) do
    text[i] = { line .. (i < #logo and "\n" or ""), hl = "DashboardLogo" .. i }
  end
  return { text = text, align = "center", padding = 1 }
end

local function greeting()
  local hour = tonumber(os.date("%H"))
  local hello = hour < 5 and "Up late"
    or hour < 12 and "Good morning"
    or hour < 18 and "Good afternoon"
    or "Good evening"
  return {
    text = { ("%s · %s"):format(hello, os.date("%a %d %b")), hl = "DashboardGreeting" },
    align = "center",
    padding = 2,
  }
end

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      custom_highlights = function(colors)
        local hls = { DashboardGreeting = { fg = colors.overlay2, style = { "italic" } } }
        for i, name in ipairs(gradient) do
          hls["DashboardLogo" .. i] = { fg = colors[name] }
        end
        return hls
      end,
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        sections = {
          header,
          greeting,
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup" },
        },
      },
    },
  },
}
