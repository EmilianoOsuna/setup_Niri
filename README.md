# dotfiles: niri + noctalia

Escritorio Wayland con [niri](https://github.com/YaLTeR/niri) (tiling con scroll) y la shell [Noctalia](https://github.com/noctalia-dev/noctalia-shell): look glassy y paleta que se saca del wallpaper.

## Instalar

Funciona en cualquier distro basada en Arch, pero **CachyOS es la más fácil**:

| Distro | Qué cambia |
|---|---|
| **CachyOS** (recomendada) | `noctalia` y `niri` vienen en sus repos y ya trae `paru`. Funciona tal cual. |
| **EndeavourOS** | Ya trae `yay`. `noctalia` se instala desde el AUR como `noctalia-git` y se compila, así que tarda más. |
| **Arch puro** | Primero hay que instalar `paru` o `yay` a mano. Fuera de eso, es igual que EndeavourOS. |

- `noctalia-git` es la versión en desarrollo. La config se probó con la de CachyOS; en la de desarrollo quizá alguna opción cambie y haya que ajustarla.
- No necesitas ningún escritorio previo: basta una instalación base con un usuario que tenga `sudo`. Si ya tienes GNOME o KDE, niri aparece como una sesión más en el login.
- Con NVIDIA, CachyOS instala el driver solo.

```sh
git clone https://github.com/EmilianoOsuna/setup_Niri.git ~/setup_Niri
cd ~/setup_Niri
./install.sh
```

Después cierra sesión y entra a **niri**.

## Qué hace `install.sh`

1. Instala los paquetes de `packages.txt`: los de los repos con pacman y el resto del AUR.
2. Copia `config/` a `~/.config/` y `home/.zshrc` a `~/.zshrc`. Si ya tenías alguno de esos archivos, lo renombra a `archivo.bak.<fecha>` en vez de borrarlo.
3. Copia los wallpapers a `~/Pictures/Wallpapers`.
4. Te pregunta si quieres cambiar tu shell a zsh.
5. Te pregunta si quieres la pantalla de login (sddm con el tema Silent). Esto usa sudo y reemplaza tu login manager.

## Después de instalar

- **Monitores**: en `~/.config/niri/config.kdl` hay un bloque `output` de ejemplo comentado. Corre `niri msg outputs` para ver los nombres de tus pantallas.
- **Teclado**: está en `latam`. Lo cambias en `input { keyboard { xkb { layout ... } } }`.
- **Brillo "OLED"**: `gammastep` oscurece los medios tonos. Si te queda muy oscuro, borra su línea `spawn-at-startup`.
- **Wallpaper y colores**: cambia el wallpaper desde la barra (o con `Mod+Shift+W`) y toda la paleta se adapta.
- Si ya habías usado Noctalia antes, borra `~/.local/state/noctalia/settings.toml`: ese archivo tiene prioridad sobre `config.toml`.

## Atajos principales

| Atajo | Acción |
|---|---|
| `Mod+Return` | Terminal (kitty) |
| `Mod+Space` / `Mod+D` | Lanzador de apps |
| `Mod+Q` | Cerrar ventana |
| `Mod+H/L`, `Mod+←/→` | Moverte entre columnas |
| `Mod+J/K` | Cambiar de workspace |
| `Mod+R` / `Mod+F` | Cambiar ancho / maximizar columna |
| `Mod+V` | Ventana flotante |
| `Mod+Tab` | Vista general |
| `Mod+E` | Archivos (yazi) |
| `Mod+Escape` | Menú de apagado |
| `Mod+Shift+/` | Ver todos los atajos |
