" ── Basics ─────────────────────────────────────────────────
set encoding=utf-8 nobomb
let mapleader=","
set clipboard=unnamed           " use the macOS clipboard
set hidden                      " switch buffers without saving
set mouse=                      " let Ghostty own the mouse: drag selects
                                " text natively (Cmd+C), no visual mode
set backspace=indent,eol,start
set noerrorbells
set shortmess+=I                " no intro screen
set nostartofline
set scrolloff=3

" ── Look ───────────────────────────────────────────────────
if has('termguicolors') | set termguicolors | endif
set background=dark
colorscheme habamax
syntax on
set number relativenumber
set cursorline
set nowrap
set laststatus=2 ruler showcmd showmode title
set wildmenu
set splitright splitbelow
set list listchars=tab:▸\ ,trail:·,nbsp:_

" Bar cursor in insert mode, underline in replace, block otherwise
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"

" ── Indentation ────────────────────────────────────────────
set expandtab tabstop=2 shiftwidth=2 softtabstop=2
set autoindent

" ── Search ─────────────────────────────────────────────────
set hlsearch incsearch ignorecase smartcase

" ── Backups, swap, persistent undo ─────────────────────────
" Trailing // = full-path file names, so same-named files don't collide
set backupdir=~/.vim/backups//
set directory=~/.vim/swaps//
set undodir=~/.vim/undo//
set undofile
set backupskip=/tmp/*,/private/tmp/*

" ── Built-in packages (Vim 9.1) ────────────────────────────
packadd! editorconfig           " respect .editorconfig
packadd! matchit                " % jumps between if/endif, tags…
packadd! nohlsearch             " clear highlight after moving

" ── Filetypes ──────────────────────────────────────────────
filetype plugin indent on
augroup vimrc
  autocmd!
  autocmd FileType php setlocal tabstop=4 shiftwidth=4 softtabstop=4
  autocmd FileType make setlocal noexpandtab
augroup END

" ── Mappings ───────────────────────────────────────────────
" Changing text must not clobber the clipboard: c/C/s/S/x send what they
" remove to the black-hole register. Yank (y) and delete (d) still copy.
for s:key in ['c', 'C', 's', 'S', 'x', 'X']
  execute 'nnoremap' s:key '"_' . s:key
  execute 'xnoremap' s:key '"_' . s:key
endfor
" Pasting over a selection keeps the clipboard (P doesn't yank the old text)
xnoremap p P

" Strip trailing whitespace (,ss)
function! StripWhitespace() abort
  let l:save = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:save)
endfunction
noremap <leader>ss :call StripWhitespace()<CR>
" Save a file as root (,W)
noremap <leader>W :w !sudo tee % > /dev/null<CR>
