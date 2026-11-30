local name = vim.env.NVIM_PROFILE

if not name then
  local path = vim.fn.stdpath "config" .. "/profile.local"

  if vim.fn.filereadable(path) == 1 then
    name = vim.trim(vim.fn.readfile(path)[1] or "")
  end
end

name = name or "base"

assert(name:match "^[%w_-]+$", "Invalid profile name")

local base = require "profiles.base"

if name == "base" then
  return base
end

return vim.tbl_deep_extend("force", {}, base, require("profiles." .. name))
