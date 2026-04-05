return {
  -- 1. Install and configure Nightfox
  {
    "EdenEast/nightfox.nvim",
    opts = {
      options = {
        transparent = false, -- Keeps your glassy Windows Terminal look!
        styles = {
          comments = "italic",
          keywords = "bold",
          functions = "italic",
        },
      },
    },
  },

  -- 2. Tell LazyVim to use Duskfox as the default theme on startup
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "duskfox",
    },
  },
}
