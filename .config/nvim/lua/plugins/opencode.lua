local opencode_cmd = "opencode"

---@return snacks.terminal.Opts
local function opencode_terminal_opts()
   return {
      cwd = vim.fn.getcwd(),
      win = {
         position = "right",
         width = 0.30,
         enter = true,
      },
   }
end

local function toggle_opencode()
   require("snacks.terminal").toggle(opencode_cmd, opencode_terminal_opts())
end

return {
   "nickjvandyke/opencode.nvim", -- main supports OpenCode v2; don't set `version` here.
   dependencies = {
      -- Already present in LazyVim. Enables nicer ask/select UIs and the terminal server.
      { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
   },
   keys = {
      {
         "<C-.>",
         toggle_opencode,
         mode = { "n", "t" },
         desc = "OpenCode: toggle chat",
      },
      {
         "<leader>aa",
         function()
            require("opencode").ask("@this: ")
         end,
         mode = { "n", "x" },
         desc = "OpenCode: ask with context",
      },
      {
         "<leader>aA",
         function()
            require("opencode").ask()
         end,
         mode = { "n", "x" },
         desc = "OpenCode: ask",
      },
      {
         "<leader>as",
         function()
            require("opencode").select()
         end,
         mode = { "n", "x" },
         desc = "OpenCode: select action",
      },
      {
         "go",
         function()
            return require("opencode").operator("@this ")
         end,
         mode = { "n", "x" },
         expr = true,
         desc = "OpenCode: send range",
      },
      {
         "goo",
         function()
            return require("opencode").operator("@this ") .. "_"
         end,
         desc = "OpenCode: send line",
      },
   },
   config = function()
      ---@type opencode.Opts
      vim.g.opencode_opts = {
         server = {
            -- The CLI connects to, or starts, the background service in Neovim's cwd.
            start = function()
               require("snacks.terminal").open(opencode_cmd, opencode_terminal_opts())
            end,
         },
         -- Other optional overrides:
         -- url = "http://127.0.0.1:4096", -- or a remote server URL
         -- connect = false, -- disable automatic event/permission handling
         -- ask = { prompt = "Ask OpenCode: " },
         -- select = { prompts = { review = "Review @this for correctness" } },
         -- events = { reload = { enabled = true }, permissions = { enabled = true } },
      }
   end,
}
