# terminal-proyectos

Atajos de PowerShell para abrir tus proyectos en una ventana nueva de Windows Terminal, con Claude Code, lazygit y una consola listos.

## Qué abre cada comando

Cada comando `p<nombre>` abre una ventana nueva de Windows Terminal en la ruta configurada. Por ejemplo, `pweb` abre:

```text
Pestaña 1                    Pestaña 2
┌──────────┬──────────┐      ┌─────────────────┐
│  claude  │ lazygit  │      │   PowerShell    │
└──────────┴──────────┘      └─────────────────┘
```

La pestaña 1 arranca enfocada. `claude` y `lazygit` se ejecutan en paneles lado a lado; la pestaña 2 es una consola de PowerShell en la misma ruta.

## Requisitos

- Windows con PowerShell 5.1 o superior
- [Windows Terminal](https://aka.ms/terminal) (`wt`)
- [Claude Code](https://claude.com/claude-code) (`claude`)
- [lazygit](https://github.com/jesseduffield/lazygit) (`lazygit`)

## Instalación

1. Cloná el repositorio, por ejemplo en `$HOME\terminal-proyectos`, y entrá a la carpeta:

   ```powershell
   git clone https://github.com/gianfrancoropel/terminal-proyectos.git "$HOME\terminal-proyectos"
   Set-Location "$HOME\terminal-proyectos"
   ```

2. Creá el archivo local de proyectos copiando el ejemplo y editándolo:

   ```powershell
   Copy-Item .\proyectos.example.ps1 "$HOME\.proyectos.ps1"
   notepad "$HOME\.proyectos.ps1"
   ```

3. Agregá una línea al perfil de PowerShell para cargar el script:

   ```powershell
   if (!(Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force }
   Add-Content $PROFILE '. "$HOME\terminal-proyectos\proyectos.ps1"'
   ```

4. Abrí una ventana nueva de terminal.

## Uso

Escribí `pweb`, `papi` u otro comando creado a partir de tus claves. Para agregar un proyecto, sumá una línea a `$HOME\.proyectos.ps1`, por ejemplo `docs = "C:\proyectos\mi-docs"`, y abrí una terminal nueva.

## Personalización

En `proyectos.ps1`, cambiá `focus-tab -t 0` por `focus-tab -t 1` para que arranque enfocada en la consola. Cambiá `-V` por `-H` para dividir los paneles de la pestaña 1 arriba y abajo.

## Solución de problemas

- Si PowerShell dice que la ejecución de scripts está deshabilitada, ejecutá `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.
- Si el comando `p<nombre>` no existe, revisá que la clave esté en `$HOME\.proyectos.ps1` y abrí una terminal nueva.
- Si no se abre una ventana, comprobá que `wt` funciona escribiéndolo en PowerShell.

## Licencia

Este proyecto se distribuye bajo la licencia MIT. Consultá [`LICENSE`](LICENSE).
