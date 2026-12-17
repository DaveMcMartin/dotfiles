" ~/.vimrc — minimal Vim config
" Plugins: native packages in ~/.vim/pack/plugins/{start,opt} (no manager).
" Update: for d in ~/.vim/pack/plugins/start/*; git -C $d pull --ff-only; end

" --- Basics ----------------------------------------------------------------
set nocompatible
set hidden
set mouse=a
set backspace=indent,eol,start
set clipboard=unnamedplus
set noswapfile
set undofile
set undodir=~/.cache/vim/undo//
set undolevels=1000
set splitright
set splitbelow

" --- Search ----------------------------------------------------------------
set ignorecase
set smartcase
set incsearch
set hlsearch

" --- Indentation -----------------------------------------------------------
set autoindent
set expandtab
set tabstop=2
set shiftwidth=2

" --- UI --------------------------------------------------------------------
set termguicolors
set background=dark
colorscheme retrobox
set number
set relativenumber
set nowrap
set signcolumn=yes
set laststatus=2
set statusline=%f%m%r%h%w\ [%{&ff}]\ %y%=\ %p%%\ %l:%c
set wildmenu
set wildmode=longest:full,full
set wildoptions=pum
set completeopt=menuone,noinsert,noselect

" --- Files, grep, tags (Unix tools) ----------------------------------------
set path+=**
set wildignore+=*/.git/*,*/node_modules/*,*/target/*,*/dist/*,*/build/*
set grepprg=rg\ --vimgrep\ --smart-case
set grepformat=%f:%l:%c:%m
set tags=./tags;,tags

" --- Bundled packages (shipped with Vim, not loaded by default) ------------
packadd comment
packadd netrw

let g:netrw_liststyle = 3
let g:netrw_banner = 0
nnoremap - :Explore<CR>

" --- Syntax / filetypes ----------------------------------------------------
syntax enable
filetype plugin indent on

" --- Keymaps ---------------------------------------------------------------
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv
xnoremap <C-j> :move '>+1<CR>gv=gv
xnoremap <C-k> :move '<-2<CR>gv=gv

" --- Autocommands ----------------------------------------------------------
augroup vimrc
  autocmd!
  " Reopen files where you left off
  autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | execute "normal! g`\"" | endif
augroup END

" Create the undo directory if it is missing
if !isdirectory(expand('~/.cache/vim/undo'))
  call mkdir(expand('~/.cache/vim/undo'), 'p')
endif
