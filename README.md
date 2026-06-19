# My Zsh Configuration

Este repositorio contiene mi configuración genérica de Zsh, junto con un script de instalación automatizado y mi tema personalizado (`bernatqi.zsh-theme`).

## Instalación rápida

Para instalar esta configuración en una máquina nueva, simplemente ejecuta el siguiente comando en tu terminal:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/BernatQI/zsh-conf/main/install.sh)"
```

### ¿Qué hace este script?
1. **Instala Zsh** si no está presente en el sistema (compatible con `apt`, `dnf`, `yum`, `pacman` y `brew`).
2. Establece `zsh` como tu shell por defecto.
3. **Instala Oh My Zsh** si no lo tienes instalado.
4. **Descarga e instala los plugins necesarios** (`zsh-autosuggestions` y `zsh-syntax-highlighting`).
5. Añade la configuración genérica (`zshrc-generic`) al final de tu `~/.zshrc`.
6. Instala el tema personalizado `bernatqi.zsh-theme` que incluye iconos visuales y un acortador automático de rutas.
