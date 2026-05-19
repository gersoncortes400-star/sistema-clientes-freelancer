#!/bin/bash
# Optimizacion de bateria para Android via ADB
# Requiere: adb instalado y USB debugging activado en el celular

echo "================================"
echo "  OPTIMIZADOR DE BATERIA"
echo "================================"

# Verificar conexion ADB
if ! adb devices | grep -q "device$"; then
    echo "ERROR: No se detecta el celular."
    echo "Asegurate de:"
    echo "  1. Conectar el celular por USB"
    echo "  2. Activar 'Depuracion USB' en Opciones de desarrollador"
    echo "  3. Aceptar el permiso en el celular"
    exit 1
fi

echo "[1/6] Activando modo ahorro de bateria..."
adb shell settings put global low_power 1

echo "[2/6] Reduciendo brillo de pantalla..."
adb shell settings put system screen_brightness 50

echo "[3/6] Reduciendo tiempo de apagado de pantalla a 30 segundos..."
adb shell settings put system screen_off_timeout 30000

echo "[4/6] Desactivando animaciones del sistema..."
adb shell settings put global window_animation_scale 0
adb shell settings put global transition_animation_scale 0
adb shell settings put global animator_duration_scale 0

echo "[5/6] Desactivando sincronizacion automatica..."
adb shell content insert --uri content://settings/global \
    --bind name:s:auto_sync_disabled --bind value:i:1 2>/dev/null || \
adb shell settings put global auto_sync_disabled 1

echo "[6/6] Cerrando apps en segundo plano..."
adb shell am kill-all

echo ""
echo "================================"
echo "  BATERIA OPTIMIZADA"
echo "================================"
echo "Para restaurar configuracion normal:"
echo "  bash restaurar_normal.sh"
