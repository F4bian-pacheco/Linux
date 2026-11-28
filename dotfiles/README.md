# dotfiles

Mis configuraciones, versionadas y replicadas con symlinks.

## Estructura

Cada carpeta de primer nivel es un "paquete": adentro replica la ruta que ocupa en `$HOME`.

    dotfiles/
      nvim/.config/nvim/init.vim     ->  ~/.config/nvim/init.vim

## Instalar en una PC nueva

    git clone <url> ~/dotfiles
    ~/dotfiles/instalar.sh

## Regla

Los archivos reales de `$HOME` son symlinks al repo. Si un archivo deja de ser
enlace, es que algo lo sobrescribio.
