#!/bin/bash
# Restaura la configuracion normal del celular
# Usa esto despues de optimizar_bateria.sh

echo "================================"
echo "  RESTAURANDO CONFIGURACION"
echo "================================"

if ! adb devices | grep -q "device$"; then
    echo "ERROR: No se detecta el celular."
    exit 1
fi

echo "[1/4] Desactivando modo ahorro de bateria..."
adb shell settings put global low_power 0

echo "[2/4] Restaurando brillo automatico..."
adb shell settings put system screen_brightness_mode 1

echo "[3/4] Restaurando tiempo de pantalla a 1 minuto..."
adb shell settings put system screen_off_timeout 60000

echo "[4/4] Restaurando animaciones..."
adb shell settings put global window_animation_scale 1
adb shell settings put global transition_animation_scale 1
adb shell settings put global animator_duration_scale 1

echo ""
echo "================================"
echo "  CONFIGURACION RESTAURADA"
echo "================================"
