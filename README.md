# dotfiles
my basic dotfiles


tmux defult location:
```
~/.tmux.conf
```
Before using this config install tpm from
```
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

```


neovim configs:
```
~/.config/nvim/
```

lazyvim configs:

```
~/.config/lazygit/
```

opencode configs:

```
~/.config/opencode/opencode.json

/etc/opencode/opencode.json
```


formatter defaults (machine-wide, nothing to do with neovim):

```
~/.clang-format        -> dotfiles/.clang-format
~/.cmake-format.yaml   -> dotfiles/.cmake-format.yaml
```

Installed as symlinks, so after a pull on another pc nothing else to do:

```
ln -sfn ~/dotfiles/.clang-format ~/.clang-format
ln -sfn ~/dotfiles/.cmake-format.yaml ~/.cmake-format.yaml
```

clang-format/clangd and cmake-format find these by walking up the parent dirs from
the formatted file, so they only apply to files under ~ that have no config of their
own: a project's own .clang-format / .cmake-format.yaml is always closer and wins.
Outside ~ the tools use their built-in defaults (clangd gets --fallback-style=llvm
from the LazyVim clangd extra, and that flag only accepts predefined style names).
Only keep style keys the installed formatter knows: an unrecognized key makes older
clang-format builds discard the whole file. Check with clang-format --dump-config
and cmake-format --check. Version parity to remember: cpptools' bundled clang-format
and the Mason clangd are both 23.1.0 here, but Mason floats, so compare
"clangd --version" before blaming the config when two machines format differently.
