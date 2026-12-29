" -- copied and modified from Purdue's CS240 standard --

set number
set relativenumber
set ruler
set tabstop=4
set shiftwidth=4
set autoindent
set expandtab
set hlsearch
set incsearch
set mouse=a

" keep 7 lines visible at the top and bottom of the screen when scrolling
set so=7

" use n and N to center the next search result on the screen
nmap n nzz
nmap N Nzz

" show whitespace
set list
set listchars=tab:>.,trail:.

" flash on the screen instead of making the bell sound
set noerrorbells
set visualbell

filetype on
syntax on
