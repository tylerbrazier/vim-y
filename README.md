# vim-y

- `gY` to yank the current filename
- `gyy` to yank the current filename and current line number e.g. `~/.vimrc:7`
- visual `gy` to yank the current filename and selected line numbers

These repeat the last `:[range]Y %:{mods}` command,
where `{mods}` are any [filename-modifiers].
For example `:7Y %:t` yanks `README.md:7`.

## TODO

- rewrite in lua, rename to nvim-gy?
- always yank current file, take arg `:...` instead of `%:...` (like `fnamemodify()`)
- `gy{motion}` to yank the current filename including line numbers in `{motion}`

[filename-modifiers]: https://neovim.io/doc/user/cmdline/#filename-modifiers
