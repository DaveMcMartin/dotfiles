set nocompatible
set hidden
set mouse=a
set backspace=indent,eol,start

if has('macunix')
  set clipboard=unnamed
else
  set clipboard=unnamedplus
endif

set noswapfile
set undofile
set undodir=~/.cache/vim/undo//
set undolevels=1000
set splitright
set splitbelow

set ignorecase
set smartcase
set incsearch
set hlsearch

set autoindent
set expandtab
set tabstop=2
set shiftwidth=2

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

set path+=**
set wildignore+=*/.git/*,*/node_modules/*,*/target/*,*/dist/*,*/build/*
set grepprg=rg\ --vimgrep\ --smart-case
set grepformat=%f:%l:%c:%m
set tags=./tags;,tags

packadd comment
packadd netrw
let g:netrw_liststyle = 3
let g:netrw_banner = 0
nnoremap - :Explore<CR>

syntax enable
filetype plugin indent on

" half page jumps
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" search jumps
nnoremap n nzzzv
nnoremap N Nzzzv

" move lines
xnoremap <C-j> :move '>+1<CR>gv=gv
xnoremap <C-k> :move '<-2<CR>gv=gv

augroup vimrc
  autocmd!
  autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | execute "normal! g`\"" | endif
augroup END

if !isdirectory(expand('~/.cache/vim/undo'))
  call mkdir(expand('~/.cache/vim/undo'), 'p')
endif
