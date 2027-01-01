# Cheip OS para Motorola Moto E 2015 LTE (surnia)
Proyecto experimental de kiev12. No corresponde a otus ni a scout.
Se propone el perfil común qcom-msm8916 (aarch64) y microSD. Ninguna función de hardware se ha validado. El perfil JSON declara objetivos, no compatibilidad probada.

## GitHub Actions
1. En un repositorio dedicado, coloca devices/, scripts/ y .github/ en la raíz, sin carpeta envolvente. Si usas la web, sube primero devices y scripts, y crea .github/workflows/surnia.yml al final copiando el YAML. No subas el ZIP como único archivo.
2. El primer push del YAML inicia diagnóstico. También puedes elegir Actions → Surnia - postmarketOS y Cheip OS → Run workflow → diagnostico en la rama predeterminada. No necesita secretos. Descarga diagnostico-surnia y revisa estado, deviceinfo, paquete y candidatos. No se selecciona otro teléfono automáticamente.
3. Si pasa, configura Settings → Secrets and variables → Actions → New repository secret → PMOS_PASSWORD. Usa una contraseña aleatoria exclusiva de al menos 12 caracteres. No la incluyas en el código ni la envíes por chat. La imagen contiene un hash de esa contraseña. Es preferible trabajar en un repositorio privado. Ejecuta el modo consola. El usuario propuesto es user.
4. Comprueba boot.txt y compatible.txt. La comprobación del DTB no demuestra que el cargador lo seleccione, que el kernel arranque ni que funcione la pantalla. Si hay imagen, verifica SHA256SUMS y revisa el esquema de arranque antes de usarla. No es una ROM para TWRP. El flujo solo construye archivos en el servidor, sin escribir en el teléfono ni en la tarjeta.
5. Solo tras probar postmarketOS y SSH por USB en el equipo físico, ejecuta cheip. Este modo añade los paquetes del proyecto original. No aplica los parches específicos de Lumia. La imagen local no recibe OTA oficiales.

## Identificación desde Windows
Conecta únicamente el Moto E con depuración USB autorizada. En PowerShell dentro de platform-tools:
```powershell
.\adb.exe shell getprop ro.product.device
.\adb.exe shell getprop ro.boot.hardware.sku
.\adb.exe shell getprop ro.board.platform
.\adb.exe shell uname -m
```
Una ROM Android de 32 bits puede informar armv7l. No cambies de arquitectura solo por ese dato. Anota el modelo XT y si lk2nd está instalado. No compartas IMEI, números de serie ni contraseñas.

## Referencias
- https://github.com/cheipstudio-cmyk/cheip-os/blob/main/docs/PORTING.md
- https://github.com/torvalds/linux/blob/master/arch/arm64/boot/dts/qcom/msm8916-motorola-surnia.dts
- https://github.com/msm8916-mainline/lk2nd/blob/main/Documentation/devices.md

Cheip OS se fija a una revisión en el YAML. pmbootstrap y pmaports siguen sus ramas actuales y sus revisiones se registran en el diagnóstico. Si cambian las herramientas o el perfil de plataforma, puede ser necesario adaptar el flujo.
