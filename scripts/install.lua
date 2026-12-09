-- Headless install step driven by scripts/install.sh.
-- Installs the Mason packages from M.mason.pkgs and the treesitter parsers
-- used by this config. Safe to re-run: installed packages are skipped.

-- Comma-separated override, e.g. NVIM_CONFIG_INSTALL_PARSERS=bash,lua
local PARSERS = vim.split(
  vim.env.NVIM_CONFIG_INSTALL_PARSERS
    or "c,go,gomod,gosum,gowork,cmake,make,json,yaml,toml,bash,lua,python",
  ",",
  { trimempty = true }
)

local function fail(msg)
  vim.api.nvim_echo({ { "install: " .. msg, "ErrorMsg" } }, true, {})
  vim.cmd "cq"
end

-- ---------------------------------------------------------------- Mason ----

local ok, registry = pcall(require, "mason-registry")
if not ok then
  fail "mason-registry is not available (did the lazy install step succeed?)"
end

local ok_pkgs, pkgs = pcall(function()
  return require("nvchad.mason").get_pkgs()
end)
if not ok_pkgs then
  fail("could not read the Mason package list: " .. tostring(pkgs))
end

-- Comma-separated override, e.g. NVIM_CONFIG_INSTALL_PKGS=stylua,black
if vim.env.NVIM_CONFIG_INSTALL_PKGS and vim.env.NVIM_CONFIG_INSTALL_PKGS ~= "" then
  pkgs = vim.split(vim.env.NVIM_CONFIG_INSTALL_PKGS, ",", { trimempty = true })
end

local refreshed = false
registry.refresh(function()
  refreshed = true
end)
if not vim.wait(120000, function()
  return refreshed
end) then
  fail "timed out refreshing the Mason registry"
end

local pending, failed, seen = 0, {}, {}

for _, name in ipairs(pkgs) do
  if not seen[name] then
    seen[name] = true
    local ok_pkg, pkg = pcall(registry.get_package, name)
    if not ok_pkg then
      failed[#failed + 1] = name .. " (unknown)"
    elseif not pkg:is_installed() then
      pending = pending + 1
      print("mason: installing " .. name)
      pkg:install({}, function(success)
        vim.schedule(function()
          pending = pending - 1
          if not success then
            failed[#failed + 1] = name
          end
        end)
      end)
    end
  end
end

if pending > 0 then
  print(("mason: waiting for %d package(s)..."):format(pending))
  if not vim.wait(30 * 60 * 1000, function()
    return pending == 0
  end) then
    fail "timed out installing Mason packages"
  end
end

if #failed > 0 then
  fail("Mason failed for: " .. table.concat(failed, ", "))
end
print "mason: all packages installed"

-- ----------------------------------------------------------- Treesitter ----

local ts_config = require "nvim-treesitter.config"
local installed = ts_config.get_installed()
local missing = vim.tbl_filter(function(parser)
  return not vim.tbl_contains(installed, parser)
end, PARSERS)

if #missing > 0 then
  print("treesitter: installing " .. table.concat(missing, ", "))
  local task = require("nvim-treesitter.install").install(missing, { summary = true })
  local ok_task, err = pcall(function()
    task:wait(15 * 60 * 1000)
  end)
  if not ok_task then
    fail("treesitter install failed: " .. tostring(err))
  end
end
print "treesitter: all parsers installed"
