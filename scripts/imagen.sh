#!/usr/bin/env bash
set -euo pipefail
[[ ${#PMOS_PASSWORD} -ge 12 ]] || { echo "::error::Configura PMOS_PASSWORD como secreto de Actions de 12 caracteres o más."; exit 1; }
password="$PMOS_PASSWORD"
unset PMOS_PASSWORD
case "$MODE" in
  consola) ;;
  cheip) sh cheip/scripts/pmaports-cheip.sh "$(pmbootstrap config aports)" ;;
  *) exit 2 ;;
esac
sudo modprobe loop || test -e /dev/loop-control
pmbootstrap -y install --zap --password "$password"
unset password
work=$(pmbootstrap config work)
root="$work/chroot_rootfs_qcom-msm8916"
sudo test -d "$root/boot"
sudo find "$root/boot" -type f > informe/boot.txt
dtb=$(sudo find "$root/boot" -type f -name '*msm8916-motorola-surnia.dtb' -print -quit)
[[ -n "$dtb" ]] || { echo "::error::Falta DTB de surnia en boot. No se exporta la imagen."; exit 1; }
sudo fdtget "$dtb" / compatible | tee informe/compatible.txt
grep -qw 'motorola,surnia' informe/compatible.txt
pmbootstrap export "$PWD/exportado"
mkdir -p salida
img="$PWD/exportado/qcom-msm8916.img"
test -s "$img"
xz -T2 -3 -c "$img" > "salida/surnia-$MODE.img.xz"
(cd salida && sha256sum *.xz > SHA256SUMS)
echo "DTB presente. Imagen sin prueba de arranque ni de selección del DTB por lk2nd." >> informe/estado.txt
