--
-- Tree-sitter functions
--

local M = {}

function M.get_installed(update)
  if update then
    M._installed, M._queries = {}, {}

    for _, lang in ipairs(require("nvim-treesitter").get_installed("parsers")) do
      M._installed[lang] = true
    end
  end

  return M._installed or {}
end

function M.check()
  local have_cc = vim.env.CC ~= nil or vim.fn.executable("cc") == 1 or vim.fn.executable("gcc") == 1

  local ret = {
    ["tree-sitter (CLI)"] = vim.fn.executable("tree-sitter") == 1,
    ["C compiler"] = have_cc,
    tar = vim.fn.executable("tar") == 1,
    curl = vim.fn.executable("curl") == 1,
  }

  local ok = true

  for _, v in pairs(ret) do
    ok = ok and v
  end

  return ok, ret
end

function M.have(what, query)
  what = what or vim.api.nvim_get_current_buf()
  what = type(what) == "number" and vim.bo[what].filetype or what

  local lang = vim.treesitter.language.get_lang(what)

  if lang == nil or M.get_installed()[lang] == nil then
    return false
  end

  if query and not M.have_query(lang, query) then
    return false
  end

  return true
end

function M.have_query(lang, query)
  local key = lang .. ":" .. query

  if M._queries[key] == nil then
    M._queries[key] = vim.treesitter.query.get(lang, query) ~= nil
  end

  return M._queries[key]
end

function M.indentexpr()
  return M.have(nil, "indents") and require("nvim-treesitter").indentexpr() or -1
end

-- function M.foldexpr()
--   return M.have(nil, "folds") and vim.treesitter.foldexpr() or "0"
-- end

function M.build(cb)
  local ok, health = M.check()

  if ok then
    return cb()
  else
    local lines = { "Unmet requirements for **nvim-treesitter** `main`:" }
    local keys = vim.tbl_keys(health)

    table.sort(keys)

    for _, k in pairs(keys) do
      lines[#lines + 1] = ("- %s `%s`"):format(health[k] and "✅" or "❌", k)
    end

    vim.list_extend(lines, {
      "",
      "See the requirements at [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter/tree/main?tab=readme-ov-file#requirements)",
      "Run `:checkhealth nvim-treesitter` for more information.",
    })

    vim.notify(table.concat(lines, "\n"), vim.log.levels.ERROR)
  end
end

return M
