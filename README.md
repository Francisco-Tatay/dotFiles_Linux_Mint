# Dotfiles

Linux Mint + Cinnamon dotfiles for restoring a personalized desktop setup from this repository.

Este repositorio guarda y restaura una configuración completa de Linux Mint con Cinnamon, junto con paquetes, temas, iconos y ajustes del escritorio.

## What this repo does

The main entry point is [install.sh](install.sh). It:

1. Updates the system and installs `nala`.
2. Restores APT packages from [packages.txt](packages.txt).
3. Installs Flatpak apps from [flatpaks.txt](flatpaks.txt).
4. Installs Snap apps from [snaps.txt](snaps.txt).
5. Creates symlinks for the shell and app configs.
6. Copies local icons, themes, and wallpapers into place.
7. Loads Cinnamon settings from [cinnamon_settings.dconf](cinnamon_settings.dconf).

El script principal es [install.sh](install.sh). Actualiza el sistema, instala `nala`, recupera paquetes APT, Flatpak y Snap, enlaza configuraciones, copia temas/iconos/fondos y carga la configuración de Cinnamon.

## Repository layout

- [zshrc](zshrc) - Zsh and Oh My Zsh configuration.
- [config/btop](config/btop) - btop settings and themes.
- [config/htop](config/htop) - htop configuration.
- [config/neofetch](config/neofetch) - neofetch custom info layout.
- [config/plank](config/plank) - Plank dock layout and launchers.
- [config/gtk-3.0](config/gtk-3.0) - GTK 3 bookmarks and styling.
- [config/cinnamon](config/cinnamon) - Cinnamon applets, menu, panel, and related settings.
- [local/share/icons](local/share/icons) - local icon themes copied into `~/.local/share/icons`.
- [local/share/themes](local/share/themes) - local GTK themes copied into `~/.local/share/themes`.
- [wallpapers](wallpapers) - wallpapers copied into `~/Wallpapers`.

## Requirements

This setup is intended for Linux Mint with the Cinnamon desktop.

You will need:

- `git`
- `apt` access with `sudo`
- `dconf`
- `flatpak` if you want Flatpak apps restored
- `snapd` if you want Snap apps restored
- Oh My Zsh installed at `~/.oh-my-zsh`

The installer expects the repository to live at `~/dotfiles`, because the script uses that path directly.

Este proyecto está pensado para Linux Mint con Cinnamon.

Necesitas:

- `git`
- acceso a `apt` con `sudo`
- `dconf`
- `flatpak` para restaurar apps Flatpak
- `snapd` para restaurar apps Snap
- Oh My Zsh instalado en `~/.oh-my-zsh`

El instalador espera que el repositorio esté en `~/dotfiles`, porque usa esa ruta de forma directa.

## Install

```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
bash install.sh
```

If you already have the repo cloned elsewhere, either move it to `~/dotfiles` or update the hardcoded paths in [install.sh](install.sh) before running it.

Si ya clonaste el repositorio en otra ruta, muévelo a `~/dotfiles` o ajusta las rutas fijas en [install.sh](install.sh) antes de ejecutarlo.

## What gets restored

### Shell and terminal

- [zshrc](zshrc) sets up Oh My Zsh, plugins, completion behavior, `PATH`, and NVM loading.
- [config/btop/btop.conf](config/btop/btop.conf) defines the btop layout and display preferences.
- [config/htop/htoprc](config/htop/htoprc) stores the htop interface layout.
- [config/neofetch/config.conf](config/neofetch/config.conf) customizes system info output.

### Desktop and UI

- [config/cinnamon](config/cinnamon) contains Cinnamon applet and panel settings.
- [config/plank](config/plank) contains dock launchers and layout.
- [config/gtk-3.0](config/gtk-3.0) carries GTK 3 desktop settings and bookmarks.
- [local/share/icons](local/share/icons) and [local/share/themes](local/share/themes) restore local appearance assets.

### Wallpapers

- [wallpapers](wallpapers) is copied to `~/Wallpapers` for animated wallpaper use.

## Customization

If you want to adapt the setup, the easiest place to start is the repository itself:

- Edit shell behavior in [zshrc](zshrc).
- Adjust monitor layouts in [config/btop](config/btop) or [config/htop](config/htop).
- Change desktop behavior in [config/cinnamon](config/cinnamon) and then refresh the exported dconf file.
- Add or remove apps by editing [packages.txt](packages.txt), [flatpaks.txt](flatpaks.txt), or [snaps.txt](snaps.txt).
- Replace icons, themes, or wallpapers by updating the corresponding folders under [local/share](local/share) and [wallpapers](wallpapers).

Si quieres adaptar la configuración, normalmente basta con editar el propio repositorio:

- Cambia el shell en [zshrc](zshrc).
- Ajusta btop o htop en [config/btop](config/btop) y [config/htop](config/htop).
- Modifica Cinnamon en [config/cinnamon](config/cinnamon) y vuelve a exportar el archivo dconf.
- Agrega o quita aplicaciones en [packages.txt](packages.txt), [flatpaks.txt](flatpaks.txt) o [snaps.txt](snaps.txt).
- Sustituye iconos, temas o fondos en [local/share](local/share) y [wallpapers](wallpapers).

## Notes

- The installer copies local themes, icons, and wallpapers instead of symlinking them.
- The script installs one external `.deb` for `bottom` directly from GitHub.
- Some parts of the setup assume Cinnamon and its dconf schema are already available.
- The install script is intentionally opinionated and meant to restore one known desktop, not to be a generic bootstrapper.

## Troubleshooting

- If `install.sh` cannot find files, confirm the repo is really at `~/dotfiles`.
- If Cinnamon settings do not apply, make sure `dconf` is installed and that you are running the script in a Cinnamon session.
- If symlinks already exist, remove the old files first or let the script overwrite them.
- If Flatpak or Snap apps do not install, check that the corresponding package manager is available on your system.
- If Oh My Zsh is missing, install it before running the script or update [zshrc](zshrc) to match your setup.

## Maintenance

When you change the live desktop, re-export the settings back into the repo so the backup stays current.

Typical workflow:

1. Edit the config in the running system.
2. Copy or export the updated file back into this repository.
3. Keep the package lists in sync with what you actually use.

Cuando cambies el escritorio real, vuelve a exportar la configuración al repositorio para que la copia de seguridad no quede desactualizada.

Flujo típico:

1. Edita la configuración en el sistema en uso.
2. Copia o exporta el archivo actualizado al repositorio.
3. Mantén las listas de paquetes alineadas con lo que realmente usas.

## License

No license file is included yet. Add one if you want to publish or share this repo more broadly.