#!/usr/bin/env bash
set -eu
mkdir -p informe
# yes termina con SIGPIPE cuando pmbootstrap cierra la entrada.
yes '' | timeout 15m pmbootstrap init > informe/init.txt 2>&1 || {
  tail -40 informe/init.txt
  pmbootstrap config aports >/dev/null || exit 1
}
A=$(pmbootstrap config aports)
test -d "$A/device"
git -C "$A" rev-parse HEAD > informe/pmaports.txt
find "$A/device" -iname '*msm8916*' -o -iname '*surnia*' > informe/candidatos.txt
cat informe/candidatos.txt
p=$(find "$A/device" -path '*/device-qcom-msm8916/deviceinfo' -print -quit)
if [[ -z "$p" || "$p" == */archive/* || "$p" == */archived/* ]]; then
  echo "::error::No se encontró un perfil qcom-msm8916 activo. Revisar candidatos.txt."
  exit 1
fi
cp "$p" informe/deviceinfo.txt
cp "$(dirname "$p")/APKBUILD" informe/paquete.txt
grep -Eq '^deviceinfo_arch=.*aarch64' "$p" || { echo "::error::Revisar arquitectura"; exit 1; }
pmbootstrap config device qcom-msm8916
pmbootstrap config ui console

pmbootstrap config device qcom-msm8916
pmbootstrap config kernel extlinux
echo "=== KERNEL DISPONIBLE ==="
cat "$(dirname "$p")/APKBUILD"
echo "=== DEVICEINFO ==="
cat "$p"
echo "=== KERNEL CONFIGURADO ==="
pmbootstrap config kernel

pmbootstrap config ui console
pmbootstrap config user user
pmbootstrap config hostname surnia
pmbootstrap config timezone America/Lima

pmbootstrap config user user
pmbootstrap config hostname surnia
pmbootstrap config timezone America/Lima
echo "Perfil genérico seleccionado. Falta verificar el DTB en la imagen y el arranque físico." | tee informe/estado.txt
