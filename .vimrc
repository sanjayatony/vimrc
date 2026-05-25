syntax on

set noerrorbells
set tabstop=2 softtabstop=2
set shiftwidth=2
set expandtab
autocmd FileType text,markdown setlocal noautoindent nosmartindent
set linebreak
set number
set relativenumber
set showmatch
set showbreak=+++

set smartcase
set noswapfile
set undodir=~/.vim/undodir
set undofile
set incsearch
set hlsearch
set confirm
set ruler
set autowriteall
set undolevels=1000
set backspace=indent,eol,start
set encoding=utf-8

set mouse=a
set clipboard=unnamed

set guicursor=n-v-c:block,i-ci-ve:ver25

let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"

set wrap
set textwidth=80

call plug#begin('~/.vim/plugged')

Plug 'flazz/vim-colorschemes'
Plug 'chriskempson/base16-vim'
Plug 'tpope/vim-sensible'
Plug 'junegunn/seoul256.vim'

Plug 'vim-airline/vim-airline'

Plug 'jceb/vim-orgmode'
Plug 'tpope/vim-vinegar'
Plug 'junegunn/goyo.vim'
Plug 'junegunn/limelight.vim'


call plug#end()

colo seoul256

autocmd! User GoyoEnter Limelight
autocmd! User GoyoLeave Limelight!

let mapleader = " "

" navigate wrapped lines naturally
nnoremap j gj
nnoremap k gk

" clear search highlight
nnoremap <leader>h :nohlsearch<CR>

" toggle Goyo
nnoremap <leader>z :Goyo<CR>

" quick save
nnoremap <leader>w :w<CR>

" quick quit
nnoremap <leader>q :q<CR>

" move between buffers
nnoremap <leader>] :bnext<CR>
nnoremap <leader>[ :bprev<CR>

" reformat paragraph (hard wrap)
nnoremap <leader>f gqip

