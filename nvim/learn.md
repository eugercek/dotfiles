## markdown

- `]]` / `[[` jump between headings, `gO` opens the outline (builtin ftplugin)
- `,=` / `,>` / `,<` insert a heading at the same level / one deeper / one up (min `##`)

## writing (markdown, text, gitcommit)

- `,b` / `,i` bold / italic, `` ,` `` backticks: word, or selection in visual
- `,u` uppercase word
- `foo-bar` counts as one word, `.` repeats with the dash

## mini-surround

Grammar is like `diw`: `s` + action + what + with what. In visual, skip "what".

- `saiw)` add: `foo` -> `(foo)`, `saiw(` -> `( foo )` (opening bracket adds spaces)
- `sd"` delete: `"foo"` -> `foo`
- `sr"'` replace: `"foo"` -> `'foo'`
- `sf"` / `sF"` jump to next / previous surrounding, `sh"` highlight it
- cursor not inside? add `n` / `l` for next / last: `sdn"`
- special chars: `f` function call (`saiwf` -> `print(foo)`), `t` tag, `q` any quote, `b` any bracket (`(` `[` `{`)
- `8` is `**`, `sd8` unbolds, `sr*8` italic -> bold
- `.` repeats: `saiw"` once, then `.` on other words
- faster than `saiw`: `sae"` from word start, or `viw` + `sa"` (see before wrapping)
- builtin `s` is gone, use `cl` (and `S` is still `cc`)

## git

- `<leader>gc` commit in this nvim (mini.git, `git commit --verbose`): `:wq` commits, `:q!` aborts. Nothing staged -> git refuses

## diffview

- `<Tab>` / `<S-Tab>` next / previous file, `[F` / `]F` first / last file (works from diff too, not just the panel)

Review progress in the file panel (big PRs):

- `w` mark file as reviewed (also on a visual selection), `C` clear all marks
- `H` hide / show reviewed files
- marks survive nvim restarts (`persist_selections`), so a big PR can be reviewed over days
- `<leader>gm` branch vs `origin/master`: right side is the real file (`--imply-local`), so LSP / `gd` work and `:w` saves fixes
- `<leader>gD` like `<leader>gd` but hides untracked files
- `<leader>r` rotate layout, `<leader>b` toggle file panel, `<leader>p` move file panel left / bottom

## tabs

A tab is a window layout, not a file. Diffview opens in its own tab (`q` closes it, cleans its buffers too).

- `gt` / `gT` next / previous tab, `{N}gt` go to tab N (`1gt`, `2gt`)
- `g<Tab>` toggle to last used tab
- `:tabs` list tabs and their windows
- `:tabnew` / `:tabnew file` open new tab
- `<C-w>T` move current window to a new tab
- `:tabclose` (`:tabc`) close current tab, `:tabonly` (`:tabo`) close all others

## Insert Mode

- `C-r 0` pastes from register

## Nvim 0.13

- Now undo also restores cursor position
- Huge huge wrap conceal aware wrap
- No read for autocmd for catching file changes, really good now
- `q:`
- `:log` command
- `q:` and `q/` (also `q?`):
    - Normal buffer select previous command or seraches
    - `Enter` to run that
    - Can use normal bindings to edit that, for example add a character then press enter


### Multi Cursors

Edit many places at once, what I'd use a macro for in the past.

- `Q` put / remove a cursor where I am. `Q j Q j` = 3 cursors, the one I'm on counts
- `Vjj` + `Q` cursor on every selected line
- Mouse: `Control` and click to add cursor
- `zq{motion}` place cursors based on a motion: `zq*` every match of the word under cursor, then `gvc` to change them all. Rename without `:s`
- `vipzq*` same but only inside the selection, really useful to reduce blast radius :D
- after `V` + `Q` motions (`w`, `e`, `f,`) move every cursor on its own line: `VjjQ` `w` `cw` changes the 2nd word of each line
- after manual `Q` only my cursor moves, `q=` makes the others follow
- `g<C-a>` writes 1, 2, 3 at the cursors (`5g<C-a>` starts at 5)
- registers are per cursor: `yiw`, then `<C-r>0` in insert pastes each line's own word
- `Control-l` to remove cursors, `gQ` brings them back, `]C` / `[C` jump between them
- undo is intuitive, all multicusor action undo-ed at the same time.
- `zq` doesn't take text objects (`zqiw` no)
- `Q` used to replay the last macro, now it's `@q`

### New text objects

- `al`: all buffer
- `il`: Line stripped prefix and postfix spaces

### `vim.pack` commands

- `:packupdate`: instead of `= vim.pack.update()`
- `:packdell ++all`: remove ununsed plugin

### netrw replacement

`:e .` or any dir to open

- `Enter`: open
- `-` upper dir
- `-R` refresh
