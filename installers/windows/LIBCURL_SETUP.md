# Configuración de libcurl-4.dll

## Problema

El instalador de Ninacatcoin GUI requiere `libcurl-4.dll` para descargar puntos de control mediante HTTPS. Este archivo no estava incluido en el instalador.

## Solución

### Para usuarios finales

Si le falta `libcurl-4.dll`, puede obtenerlo de:

1. **Opción 1: Descargar directamente**
   - Descargar desde un repositorio de libcurl para Windows
   - Copiar a: `C:\Program Files\Ninacatcoin GUI Wallet\libcurl-4.dll`

2. **Opción 2: Instalar MSYS2**
   - Instalar MSYS2 desde https://www.msys2.org/
   - En MSYS2 MinGW64, ejecutar: `pacman -S mingw-w64-x86_64-curl`
   - Copiar `mingw64\bin\libcurl-4.dll` a la carpeta de instalación de Ninacatcoin

3. **Opción 3: Reinstalar con el nuevo instalador**
   - Se ha actualizado el instalador para incluir `libcurl-4.dll`
   - Desinstale completamente y reinstale

### Para desarrolladores/compiladores

Si está compilando desde fuente:

1. Asegúrese de tener MSYS2 MinGW64 instalado
2. Instale libcurl:
   ```bash
   pacman -S mingw-w64-x86_64-curl
   ```

3. Copie el DLL a la carpeta `bin` del instalador:
   ```bash
   cp /mingw64/bin/libcurl-4.dll ./installers/windows/bin/libcurl-4.dll
   ```

4. Compile el instalador con Inno Setup (v6.0 o superior):
   ```bash
   iscc installers/windows/Ninacatcoin.iss
   ```

## Cambios realizados

Se ha actualizado el archivo `installers/windows/Ninacatcoin.iss` para:

1. Incluir `libcurl-4.dll` en la lista de archivos del instalador:
   ```
   Source: "bin\libcurl-4.dll"; DestDir: "{app}"; Flags: ignoreversion
   ```

2. Agregar limpieza de versiones antiguas del instalador:
   ```
   Type: files; Name: "{app}\libcurl-4.dll"
   ```

## Verificación

Para verificar que `libcurl-4.dll` se encuentra correctamente instalado:

1. Abra el Administrador de tareas (Ctrl+Mayús+Esc)
2. Ejecute ninacatcoin-wallet-gui.exe
3. Si no hay error de "The program can't start because libcurl-4.dll is missing", la instalación es correcta

## Referencias

- Página de libcurl: https://curl.se/
- MSYS2: https://www.msys2.org/
- Inno Setup: https://jrsoftware.org/isinfo.php
