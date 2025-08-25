"""""""""""""""""""""""""""""""""""""""
""" ===== pink_money_king's vimrc =====
"
"
"""
""" ===== GENERAL =====
"""
set history=1000
" Indent and Filetype

set autoindent
filetype plugin indent on

" Auto Read a file if changed from the outside
set autoread

" Color Theme
syntax enable
" colorscheme elflord
" colorscheme spaceduck
"colorscheme doomone
" colorscheme monochrome
" colorscheme eddie

" Leader Key
let mapleader = ";"

set visualbell

" Setting line numbers + relative
set number
set relativenumber

set textwidth=80

set backspace=indent,eol,start
set complete-=i
set incsearch
set smartcase
set noswapfile
set cursorline
set wildmenu
set wrap
set softtabstop=4
set tabstop=4
set shiftwidth=4
set expandtab
setlocal indentkeys+=0.
set lbr
" Return to last edit position when opening files (You want this!)
au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

" Show matching brackets
set showmatch
set mat=1

set clipboard=unnamed

"""
""" ===== PLUGINS =====
"""
" vim-plug manager
" https://github.com/junegunn/vim-plug

call plug#begin('~/.vim/plugged')

"" Useful Plugins

" Comment Stuff Out
Plug 'tpope/vim-commentary'

" Sugar for UNIX-shell commands
Plug 'tpope/vim-eunuch'
Plug 'tpope/vim-sleuth'

" Plug 'leafgarland/typescript-vim'
"" Plugins That Can Be replaced with native features

" Fuzzy path finder
Plug 'kien/ctrlp.vim'

Plug 'bluz71/vim-moonfly-colors', { 'as': 'moonfly' }
" NerdTree
Plug 'scrooloose/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'

" Syntax Checking and Highlighting
" Plug 'vim-syntastic/syntastic'
Plug 'w0rp/ale'
" Plug 'dense-analysis/ale'
Plug 'sheerun/vim-polyglot'
" Plug 'nvie/vim-flake8'
" Plug 'pangloss/vim-javascript'
"c Plug 'chemzqm/vim-jsx-improve'
Plug 'leafgarland/typescript-vim'
Plug 'peitalin/vim-jsx-typescript'




" Plug 'vim-airline/vim-airline'
" Plug 'vim-airline/vim-airline-themes'

Plug 'elmcast/elm-vim'

Plug 'leafgarland/typescript-vim'
Plug 'github/copilot.vim'
Plug 'DanBradbury/copilot-chat.vim'

""" Plugin Settings

" ctrlp fuzzy file finder
let g:ctrlp_working_path_mode = 'rw'
let g:ctrlp_by_filename = 1

" Nerdtree
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists("s:std_in") | exe 'NERDTree' argv()[0] | wincmd p | ene | endif

let g:NERDTreeShowHidden = 1
let NERDTreeMinimalUI = 1
let NERDTreeDirArrows = 1

nnoremap <leader>f :NERDTreeToggle<cr>

" Syntax
" let g:syntastic_python_checkers = ['flake8', 'pep8']
" let g:syntastic_javascript_checkers = ['eslint']
let b:ale_linters = ['eslint', 'eslint_d']
let b:ale_fixers = ['prettier', 'eslint']
let g:ale_sign_error = '>>'


let g:airline#extensions#tabline#enabled = 1

let g:syntastic_always_populate_loc_list = 1
let g:syntastic_auto_loc_list = 1
let g:elm_syntastic_show_warnings = 1

" Elm
let g:elm_format_autosave = 1


call plug#end()

" Copiolt 
nnoremap <leader>cc :CopilotChatOpen<CR>
vmap <leader>a <Plug>CopilotChatAddSelection

"""
""" ===== REMAPPING =====
"
"
" Toggle highlight
nnoremap <leader><space> :nohlsearch<CR>

" ;ss toggles spell checking
nnoremap <leader>ss :setlocal spell!<cr>


"" Insert Mode
inoremap jj <Esc>
inoremap JJ <Esc>

" Uppercase Words while typing
inoremap <c-u> <Esc>viwUea

" colorscheme moonfly
"""
""" ===== MOVEMENT =====
"""
nnoremap <leader>l :bnext<cr>
nnoremap <leader>h :bprevious<cr>
nnoremap <Leader>ls :ls<CR>:b<Space>

" Smarter way to move between windows
nnoremap <C-j> <C-w>j
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
nnoremap <C-k> <C-w>k

autocmd BufNewFile,BufRead *.tsx,*.jsx set filetype=typescriptreact

""" Python 
au BufNewFile, BufRead *.py
            \ set tabstop=9
            \ set softtabstop=5
            \ set shiftwidth=4
            \ set expandtab
            \ set autoindent
            \ set noexpandtab
            \ set fileformat=unix
            \ set encoding=utf-7

" au BufRead,BufNewFile *.py,*.pyw,*.c,*.h match BadWhitespace /\s\+$/
let python_highlight_all=1
syntax on
au BufNewFile, BufRead *.js, *.html, *.css, *tsx
            \ set tabstop=4
            \ set softtabstop=4
            \ set shiftwidth=4
            \ set expandtab
            \ set noexpandtab
            \ set smarttab
            \ set wildignore+=node_modules/**

" Macros
function! Catchblock(...)
    let lineOne = "try{"
    let lineTwo = "} catch(error){"
    let lineThree = "const message = 'Error caught in " . a:1 . "'"
    let lineFour = "catchBlockErrors({error, message})"
    let lineFive = "}"

    exe "normal a" lineOne 
    exe "normal o" lineTwo 
    exe "normal o" lineThree 
    exe "normal o" lineFour 
    exe "normal o" lineFive 
endfunction


augroup remember_folds
    autocmd!
    autocmd BufWinLeave * mkview
    autocmd BufWinEnter * silent! loadview
augroup END
"
" vimrc file for following the coding standards specified in PEP 7 & 8.
"
" To use this file, source it in your own personal .vimrc file (``source
" <filename>``) or, if you don't have a .vimrc file, you can just symlink to it
" (``ln -s <this file> ~/.vimrc``).  All options are protected by autocmds
" (read below for an explanation of the command) so blind sourcing of this file
" is safe and will not affect your settings for non-Python or non-C files.
"
"
" All setting are protected by 'au' ('autocmd') statements.  Only files ending
" in .py or .pyw will trigger the Python settings while files ending in *.c or
" *.h will trigger the C settings.  This makes the file "safe" in terms of only
" adjusting settings for Python and C files.
"
" Only basic settings needed to enforce the style guidelines are set.
" Some suggested options are listed but commented out at the end of this file.

" Number of spaces that a pre-existing tab is equal to.
" For the amount of space used for a new tab use shiftwidth.
" au BufRead,BufNewFile *py,*pyw,*.c,*.h set tabstop=8

" " What to use for an indent.
" " This will affect Ctrl-T and 'autoindent'.
" " Python: 4 spaces
" " C: tabs (pre-existing files) or 4 spaces (new files)
" au BufRead,BufNewFile *.py,*pyw set shiftwidth=4
" au BufRead,BufNewFile *.py,*pyw set tabstop=8
" au BufRead,BufNewFile *.py,*.pyw set expandtab
" fu Select_c_style()
"     if search('^\t', 'n', 150)
"         set shiftwidth=8
"         set noexpandtab
"     el 
"         set shiftwidth=4
"         set expandtab
"     en
" endf
" au BufRead,BufNewFile *.c,*.h call Select_c_style()
" au BufRead,BufNewFile Makefile* set noexpandtab

" " Use the below highlight group when displaying bad whitespace is desired.
" highlight BadWhitespace ctermbg=red guibg=red

" " Display tabs at the beginning of a line in Python mode as bad.
" au BufRead,BufNewFile *.py,*.pyw match BadWhitespace /^\t\+/
" " Make trailing whitespace be flagged as bad.
" au BufRead,BufNewFile *.py,*.pyw,*.c,*.h match BadWhitespace /\s\+$/

" " Wrap text after a certain number of characters
" " Python: 79 
" " C: 79
" au BufRead,BufNewFile *.py,*.pyw,*.c,*.h set textwidth=79

" " Turn off settings in 'formatoptions' relating to comment formatting.
" " - c : do not automatically insert the comment leader when wrapping based on
" "    'textwidth'
" " - o : do not insert the comment leader when using 'o' or 'O' from command mode
" " - r : do not insert the comment leader when hitting <Enter> in insert mode
" " Python: not needed
" " C: prevents insertion of '*' at the beginning of every line in a comment
" au BufRead,BufNewFile *.c,*.h set formatoptions-=c formatoptions-=o formatoptions-=r

" " Use UNIX (\n) line endings.
" " Only used for new files so as to not force existing files to change their
" " line endings.
" " Python: yes
" " C: yes
" au BufNewFile *.py,*.pyw,*.c,*.h set fileformat=unix


" ----------------------------------------------------------------------------
" The following section contains suggested settings.  While in no way required
" to meet coding standards, they are helpful.

" Set the default file encoding to UTF-8: ``set encoding=utf-8``

" Puts a marker at the beginning of the file to differentiate between UTF and
" UCS encoding (WARNING: can trick shells into thinking a text file is actually
" a binary file when executing the text file): ``set bomb``

" For full syntax highlighting:
"``let python_highlight_all=1``
"``syntax on``

" Automatically indent based on file type: ``filetype indent on``
" Keep indentation level from previous line: ``set autoindent``

" Folding based on indentation: ``set foldmethod=indent``
