-- Switch between terminal agents (Pi on local Qwen, Claude Code).
-- claudecode.nvim keeps <leader>aa/af/as/ad, so sidekick's versions move.
return {
  "folke/sidekick.nvim",
  opts = { nes = { enabled = false } }, -- no Copilot edit suggestions
  keys = {
    { "<leader>aa", false },
    { "<leader>af", false },
    { "<leader>as", false },
    { "<leader>ad", false },
    { "<leader>al", function() require("sidekick.cli").select() end, desc = "Select CLI" },
    { "<leader>ao", function() require("sidekick.cli").toggle() end, desc = "Sidekick Toggle CLI" },
    { "<leader>ae", function() require("sidekick.cli").send({ msg = "{file}" }) end, desc = "Send File" },
    { "<leader>ax", function() require("sidekick.cli").close() end, desc = "Detach a CLI Session" },
  },
}
