# terminal-proyectos

Abrí un proyecto con Claude Code, lazygit y una consola con un solo comando: `pweb`.

```
Pestaña 1                    Pestaña 2
┌──────────┬──────────┐      ┌─────────────────┐
│  claude  │ lazygit  │      │   PowerShell    │
└──────────┴──────────┘      └─────────────────┘
```

## Requisitos

[Windows Terminal](https://aka.ms/terminal), [Claude Code](https://claude.com/claude-code) y [lazygit](https://github.com/jesseduffield/lazygit).

## Instalación

**Paso 1.** Pegá este bloque en PowerShell. Agrega el script a tu perfil, sin borrar lo que ya tengas:

```powershell
if (!(Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force | Out-Null }
Add-Content $PROFILE @'

# Proyectos: nombre corto = ruta
$proyectos = @{
    web = "C:\proyectos\mi-web"
    api = "C:\proyectos\mi-api"
}

function Abrir-Proyecto($ruta) {
    # Pestaña 1: Claude + lazygit | Pestaña 2: consola en la ruta
    Start-Process wt -ArgumentList "-w new -d `"$ruta`" claude ; split-pane -V -d `"$ruta`" lazygit ; new-tab -d `"$ruta`" ; focus-tab -t 0"
}

foreach ($p in $proyectos.GetEnumerator()) {
    Set-Item "function:global:p$($p.Key)" ([scriptblock]::Create("Abrir-Proyecto '$($p.Value)'"))
}
'@
```

**Paso 2.** Abrí el perfil y cambiá las rutas de ejemplo por las tuyas:

```powershell
notepad $PROFILE
```

**Paso 3.** Cerrá la terminal y abrila de nuevo. Listo: `pweb` y `papi` ya funcionan.

## Agregar más proyectos

Alcanza con sumar una línea a la lista (`notepad $PROFILE`) y abrir una terminal nueva. Por ejemplo, `blog = "C:\proyectos\mi-blog"` crea el comando `pblog`.

## Ideas para mejorarlo

Estas ideas son ejercicios opcionales para personalizar tu configuración a tu gusto:

1. **Mover la lista a su propio archivo `proyectos.ps1`.** Así el perfil queda limpio y la lista de proyectos (con rutas personales) se puede mantener aparte y no subir a ningún repo. Se carga desde el perfil con `. "$HOME\proyectos.ps1"`.
2. **Arrancar en la consola en vez de en Claude.** Cambiá `focus-tab -t 0` por `focus-tab -t 1`.
3. **Dividir los paneles arriba y abajo.** Cambiá `split-pane -V` por `split-pane -H`.
4. **Usar otras herramientas.** Reemplazá `lazygit` por `nvim`, `lazydocker` o `npm run dev`, o `claude` por otro programa.
5. **Sumar un tercer panel.** Agregá otro `split-pane` al final para, por ejemplo, un servidor de desarrollo:

   ```powershell
   ... lazygit ; split-pane -H -d `"$ruta`" npm run dev ; new-tab ...
   ```

6. **Abrir también el editor.** Agregá `code $ruta` dentro de `Abrir-Proyecto` para abrir VS Code en el mismo proyecto.
7. **Un comando que liste los proyectos.** Probá con `function proyectos { $proyectos.Keys | Sort-Object | ForEach-Object { "p$_" } }`.

## ¿No funciona?

Si PowerShell dice que la ejecución de scripts está deshabilitada, corré `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.

## Licencia

MIT.
