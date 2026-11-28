# Linux

Configuraciones y apuntes de Linux.

## Estructura

| Carpeta | Qué hay |
|---|---|
| `dotfiles/` | Configuraciones activas (zsh, nvim, git, htop, neofetch), enlazadas al home con `dotfiles/instalar.sh` |
| `SOs/` | Material y notas por sistema operativo |
| `progra/` | Ejercicios y pruebas de programación |
| `historico/` | Configuraciones viejas conservadas como referencia, sin uso activo |

## Empezar en una PC nueva

```sh
git clone git@github.com:F4bian-pacheco/Linux.git ~/Linux
~/Linux/dotfiles/instalar.sh
```

Los prerrequisitos (zsh, oh-my-zsh, nvm, plugins de vim) están en `dotfiles/README.md`.
