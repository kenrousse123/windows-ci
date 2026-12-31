# Windows CI gratis (GitHub Actions) — listo para subir

Repo público de Kevin (kenrousse123) para CI en Windows real con GitHub Actions.

## Qué hace

Cada ejecución corre en una máquina **Windows real** de GitHub
(`windows-latest`, 4 vCPU / 16 GB en repos públicos, gratis e ilimitado en
repos públicos) y:

1. Muestra la versión de Windows y PowerShell.
2. Ejecuta `prueba/prueba.ps1`.
3. Compila y ejecuta una prueba .NET 8 (`prueba/PruebaWindows/`).
4. Sube `resultado.txt` como artefacto descargable.

Sirve legítimamente para: compilar programas Windows, probar scripts
PowerShell/.exe de consola, generar instaladores/artefactos y verificar que
algo funciona en Windows real sin tener Windows.

## Límites claros (ToS de GitHub)

- **CI sí, escritorio no.** Los runners son para integración continua:
  compilar, probar y empaquetar código del repo.
- **Prohibido** usarlos como escritorio remoto, servidor persistente,
  minería, proxy/VPN, o para ejecutar tareas ajenas al repo (p. ej. dejar
  CapCut Desktop abierto o renderizar videos de forma continua). GitHub
  puede suspender la cuenta por ese uso.
- Cada job dura máximo 6 horas (aquí limitado a 15 min) y la máquina se
  borra al terminar: nada persiste entre ejecuciones salvo artefactos.
- Sin GUI interactiva: no se puede operar CapCut Desktop ni ninguna app
  con ventana. Para CapCut seguimos con borradores + Web + HyperFrames.

## Pasos que debe aprobar Kevin (una sola vez)

1. **Elegir el correo** de la cuenta GitHub. Michaela no decide esto:
   Kevin dice con qué Gmail crearla (regla de la casa).
2. Crear la cuenta en https://github.com/signup con ese correo y una
   contraseña que Kevin fije él mismo (nunca por chat). Activar
   verificación en dos pasos.
3. Crear un repo **público** nuevo (p. ej. `windows-ci-michaela`).
   Público = minutos Windows gratis e ilimitados. No subir nada privado
   ni credenciales: todo el contenido será visible.
4. Subir esta carpeta al repo (Michaela puede preparar los comandos
   `git init / add / commit / push`; el primer push pide iniciar sesión
   de Kevin en su navegador o un token que él genere).
5. En la pestaña **Actions** del repo, ejecutar «Windows CI - prueba»
   con el botón *Run workflow* y revisar el artefacto `resultado-windows`.

A partir de ahí, Michaela puede preparar workflows nuevos (compilar,
probar .exe, empaquetar) y Kevin solo aprueba los cambios que se suban.
