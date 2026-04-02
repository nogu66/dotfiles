-- init.lua

-- 行番号を表示
vim.opt.number = true

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  } )
end
vim.opt.rtp:prepend(lazypath)

-- プラグインのリスト
local plugins = {
  -- ここにプラグインを追加していく
  {
    'willothy/wezterm.nvim',
    config = true
  },
}

-- lazy.nvimのセットアップ
require("lazy").setup("plugins")

