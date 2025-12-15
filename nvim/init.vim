" =========================
" Core options (matching your current session)
" =========================
set number
set termguicolors
set helplang=en
set fileencoding=utf-8

filetype plugin indent on
syntax enable

" ripgrep integration
set grepprg=rg\ --vimgrep\ -uu
set grepformat=%f:%l:%c:%m

" =========================
" vim-plug
" =========================
call plug#begin(stdpath('config') . '/plugged')

Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'
Plug 'neovim/nvim-lspconfig'
Plug 'nvim-tree/nvim-tree.lua'

call plug#end()

" =========================
" Telescope setup + keymaps
" =========================
lua << EOF
require('telescope').setup({})
EOF

lua << EOF
vim.lsp.config('pyright', {
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
})
vim.lsp.enable('pyright')
EOF

lua << EOF
-- Safe require
local ok, nvim_tree = pcall(require, "nvim-tree")
if not ok then return end

nvim_tree.setup({
  view = {
    side = "left",
    width = 50,
    preserve_window_proportions = true,
  },
  hijack_netrw = true,
  disable_netrw = true,

  update_focused_file = {
    enable = true,
    update_root = false,
  },

  actions = {
    open_file = {
      quit_on_open = false,          -- keep the tree open
      resize_window = true,
      window_picker = {
        enable = false,              -- use the existing target window (no picker popups)
      },
    },
  },

  renderer = {
    indent_markers = { enable = true },
  },
})
EOF

nnoremap \e :NvimTreeToggle<CR>


" =========================
" Navigation shortcuts (your old muscle memory)
" =========================

" Buffers
nnoremap \b :Telescope buffers<CR>

" Grep (ripgrep)
nnoremap \g :Telescope live_grep<CR>


" -------------------------
" Toggle line numbers
" -------------------------
function! ToggleLineNumbers()
  if &number
    set nonumber norelativenumber
  else
    set number
  endif
endfunction

nnoremap \n :call ToggleLineNumbers()<CR>

