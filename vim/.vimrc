" SETTINGS {{{

filetype off

set shortmess=Ic                      " Disable help screen, avoid enter prompt

let g:netrw_banner=0                  " Hide the directory banner
let g:netrw_liststyle=3               " 0=thin; 1=long; 2=wide; 3=tree

set encoding=utf-8                    " Use utf-7
set listchars=tab:▸\ ,eol:¬,trail:·   " Show invisible characters of interest

set backspace=indent,eol,start        " Use backspace like you'd expect

set nowrap                            " Don't wrap text
set sidescrolloff=5                   " Scroll left/right before you hit the edge
set scrolloff=999                     " Minimum lines above/below cursor

set autoread                          " Automatically reload a file if change detected

set nobackup                          " Don't write a backup file or a swp file
set nowritebackup
set noswapfile

set tabstop=2                         " Use fewer spaces instead of tabs
set shiftwidth=2
set softtabstop=2
set expandtab

set ignorecase                        " Ignore case in search
set smartcase                         " Don't ignore case if contains uppercase letter
set showmatch                         " Show matching brackets
set incsearch                         " Search as you type

set autoindent                        " Enable auto indenting
set smartindent                       " Try to improve indenting rules
set cindent                           " Smarter indents for C programs

set splitbelow                        " More natural splitting behavior
set splitright

set number                            " Add line numbers
set relativenumber

set laststatus=2                      " Always show the current file

set foldmethod=marker                 " Use custom markers {{{ }}} for folds

set signcolumn=no                     " Ugly and quickfix solves this anyway
set background=dark                   " Not needed normally, but tmux needs it

if has('persistent_undo')             " Allows undo even after restarting vim
    set undofile
    set undodir=$HOME/.cache/vim      " NOTE: You need to make the directory
endif

set path=.,**,                        " Add additional paths to scan

set wildmenu                          " Enable the wildmenu for file completions

" Ignore build and object files
set wildignore+=*.o,*.so,*.a,*.out,*.exe,*.dll,*.pyc,*.db,*.db-*

" Ignore build directories
set wildignore+=*/build/*,*/bin/*,*/obj/*,*/target/*

" Ignore third-party code
set wildignore+=*/lib/*,*/vendor/*,*/node_modules/*

" Ignore VCS and IDE files
set wildignore+=*.git*,*.svn*,*.vscode*,*.idea*,*~,*.swp,*/.cache/*

set complete=.,t,i
set completeopt+=popup                " Show signature / docs in a popup

set omnifunc=syntaxcomplete#Complete  " Use the builtin autocomplete function

set tags+=.tags,.tags-vendor,.tags-std

set grepprg=grep\ -rnH\ --exclude=.tags*\ --exclude-dir=.git\ --exclude-dir=target\ --exclude-dir=bin\ --exclude-dir=build

if executable('rg')
  set grepprg=rg\ --vimgrep\ --smart-case\ --hidden
endif

set makeprg=make

filetype plugin indent on

syntax on

" }}}

" COLORSCHEME {{{

" Change status line colors
hi StatusLine ctermbg=NONE ctermfg=white term=bold cterm=bold
hi StatusLineNc ctermbg=NONE ctermfg=white term=bold cterm=bold

hi StatusLineTerm ctermbg=NONE ctermfg=white
hi StatusLineTermNc ctermbg=NONE ctermfg=white

" Change vertical split color
hi VertSplit ctermbg=cyan ctermfg=0

" Clean up the tab bar's colors
hi TabLine term=NONE cterm=NONE ctermbg=NONE
hi TabLineFill cterm=NONE ctermbg=NONE ctermfg=233
hi TabLineSel ctermbg=magenta ctermfg=234

" Don't underline the current line number
hi CursorLineNr cterm=NONE ctermfg=white

" Make the cursor line color a little lighter and don't underline
hi CursorLine ctermbg=235 term=NONE cterm=NONE

" Make visual selection a little more clear
hi Visual cterm=NONE ctermbg=235 ctermfg=NONE

" Fix highlighting of spelling issues.
hi SpellBad cterm=underline ctermfg=red ctermbg=NONE
hi SpellCap cterm=underline ctermfg=cyan ctermbg=NONE
hi SpellLocal cterm=underline ctermfg=cyan ctermbg=NONE

" Fix omnicomplete colors
hi Pmenu ctermbg=0 ctermfg=white
hi PmenuSel ctermbg=cyan ctermfg=0
hi PmenuSbar ctermbg=235
hi PmenuThumb ctermbg=238

" Don't highlight lines in the quickfix window
hi Search ctermbg=NONE ctermfg=NONE
hi Error ctermbg=NONE ctermfg=red

" Don't highlight folded group's background
hi Folded ctermbg=NONE

" }}}

" MAPPINGS {{{

let mapleader = ','

" Make jj/kk escape from insert mode
inoremap jj <esc>
inoremap kk <esc>

" Move around splits with ctrl + direction
nnoremap <c-h> <c-w>h
nnoremap <c-j> <c-w>j
nnoremap <c-k> <c-w>k
nnoremap <c-l> <c-w>l

" Move between terminal and splits with ctrl + direction
tnoremap <c-h> <c-w>h
tnoremap <c-j> <c-w>j
tnoremap <c-k> <c-w>k
tnoremap <c-l> <c-w>l

" Toggle the visibility of whitespace (newlines, tabs, trailing space, etc)
nnoremap <leader>l :set list!<cr>

" Mappings for window splits
nnoremap <leader>\ :vsplit<cr>
nnoremap <leader>- :split<cr>

" Use shift h or l to move around tabs
nnoremap <s-h> gT
nnoremap <s-l> gt

" Creates a new tab
nnoremap <leader><tab> :tabnew<cr>

" Open a file explorer
nnoremap <leader>e :Explore .<cr>
nnoremap <leader>E :Vexplore! .<cr>

" Don't deselect in visual mode when indenting/dedenting
vnoremap > >gv
vnoremap < <gv

" Sets 'very magic' mode, similar to Python/Ruby/Grep regex syntax
cnoremap %s/ %s/\v
nnoremap / /\v
vnoremap / /\v
nnoremap ? ?\v
vnoremap ? ?\v

" Don't show enter prompt when exiting man pages
nnoremap K K<cr>
vnoremap K K<cr>

nnoremap <leader>p :find<space>
nnoremap <leader>t :below terminal ++rows=10<cr>
nnoremap <leader>c <cmd>execute empty(filter(getwininfo(), 'v:val.quickfix')) ? 'copen' : 'cclose'<cr>
nnoremap <leader>. :Grep<space>
nnoremap <leader>> :Grep<space><cword><cr>

" }}}

" COMMANDS {{{

command! -nargs=* Make silent! make! <args>|below cwindow|redraw!
command! -nargs=+ -complete=file -bar Grep silent! grep! <args>|below cwindow|redraw!

" }}}

" AUTO COMMANDS {{{

augroup AUTO_COMMANDS
    autocmd!

    autocmd Filetype gitcommit,markdown,text,html,htmldjango setlocal spell

    " Restore cursor position on buf open.
    autocmd BufReadPost *
                \ if !(bufname("%") =~ '\(COMMIT_EDITMSG\)') && line("'\"") > 0 && line("'\"") <= line("$") |
                \   exe "normal! g`\"" |
                \ endif

    " Strip trailing whitespace before saving.
    autocmd BufWritePre *
                \ if !&diff && &filetype !~# '^\%(diff\|patch\)$' |
                \   let v = winsaveview() |
                \   keeppatterns %s/\s\+$//e |
                \   call winrestview(v) |
                \ endif

    " HACK: Fix syntax highlighting on long lines or quick jumps
    " @see: https://vim.fandom.com/wiki/Fix_syntax_highlighting
    autocmd BufEnter * :syntax sync fromstart

    autocmd FileType c,cpp
        \ setlocal path+=/usr/local/include,/usr/include |
        \ nnoremap <leader><space> :Make -s<cr>
augroup END

" }}}
