-- Format C/C++ on save with clang-format (reads the repo's .clang-format)
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      c = { "clang-format" },
      cpp = { "clang-format" },
    },
  },
}
