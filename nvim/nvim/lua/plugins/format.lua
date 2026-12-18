-- Make formatters end files with exactly one empty line instead of none.
-- stylua/shfmt/cmake-format/clangd all drop the trailing empty line and have no
-- option for it, so it is re-added here after the real formatter has run.
local util = require("conform.util")

return {
  {
    "stevearc/conform.nvim",
    ---@module "conform"
    ---@type conform.setupOpts
    opts = {
      -- conform merges these with its built-in formatter definitions, so the
      -- cmake_format entry below only adds an option, it does not replace it.
      formatters = {
        cmake_format = {
          -- cmake-format looks up its config file from the process working directory
          -- and conform normally runs formatters in nvim's cwd. Anchor it to the
          -- repository that holds the file so .cmake-format.yaml is always found.
          cwd = util.root_file({ ".cmake-format.yaml", ".cmake-format.py", ".cmake-format.json" }),
        },
        eof_blank = {
          -- Skipped for range formatting (gq, visual <leader>cf), otherwise a blank
          -- line would be inserted in the middle of the formatted range.
          format = function(_, ctx, lines, callback)
            if ctx.range then
              return callback(nil, lines)
            end
            local out = vim.deepcopy(lines)
            while #out > 0 and out[#out] == "" do
              table.remove(out)
            end
            table.insert(out, "")
            callback(nil, out)
          end,
        },
      },
      -- These lists replace the LazyVim ones, so keep the real formatter first.
      formatters_by_ft = {
        lua = { "stylua", "eof_blank" },
        sh = { "shfmt", "eof_blank" },
        cmake = { "cmake_format", "eof_blank" },
        -- No clang-format binary is installed, so formatting comes from clangd.
        -- lsp_format="first" runs clangd before eof_blank; without it conform would
        -- see a formatter and stop using clangd at all.
        cpp = { "eof_blank", lsp_format = "first" },
        c = { "eof_blank", lsp_format = "first" },
        -- These three have no formatter installed, so eof_blank runs on its own and
        -- only guarantees the trailing empty line (nothing else is reformatted).
        jsonc = { "eof_blank" },
        cfg = { "eof_blank" },
        markdown = { "eof_blank" },
      },
    },
  },
}

