# dotfiles

Mis configuraciones de Linux, versionadas y replicadas con symlinks. Viven dentro del repo
[Linux](https://github.com/F4bian-pacheco/Linux), en la carpeta `dotfiles/`.

## Cómo funciona

Cada carpeta de primer nivel es un **paquete**: adentro replica la ruta que ocupa en `$HOME`.

    dotfiles/zsh/.zshrc                  ->  ~/.zshrc
    dotfiles/nvim/.config/nvim/init.vim  ->  ~/.config/nvim/init.vim
    dotfiles/git/.gitconfig              ->  ~/.gitconfig

Los archivos reales del home **no son copias**: son enlaces simbólicos al repo. Editar en el
home es editar en el repo, y `git status` lo detecta al instante. Nada se duplica.

## Instalar en una PC nueva

### 1. Prerrequisitos (se instalan aparte, no están versionados)

```sh
sudo apt install -y zsh git neovim htop neofetch curl
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
# node via nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
```

Los plugins de vim (`~/.vim/bundle`, gestionados con Vundle) tampoco se versionan: se reinstalan
con `nvim +PluginInstall +qa` después de enlazar la configuración.

### 2. Clonar y enlazar

```sh
git clone git@github.com:F4bian-pacheco/Linux.git ~/Linux
~/Linux/dotfiles/instalar.sh
```

El script es idempotente y respalda lo que ya exista como `<archivo>.antes-de-dotfiles`.

### 3. Deshacer

```sh
~/Linux/dotfiles/instalar.sh quitar
```

## Uso diario

```sh
cd ~/Linux
git add dotfiles && git commit -m "zsh: nuevo alias"
```

## Reglas

- Nunca versionar secretos: `.ssh`, tokens, `.env`, credenciales.
- Nunca versionar datos de plugins ni cachés: `~/.vim/bundle`, `~/.local/share/nvim`, `node_modules`.
- Si un archivo del home deja de ser symlink, algo lo sobrescribió: volver a correr `instalar.sh`.
