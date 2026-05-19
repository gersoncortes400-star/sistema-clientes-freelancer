#!/bin/bash
# Limpieza de almacenamiento para Android via ADB
# Requiere: adb instalado y USB debugging activado en el celular

echo "================================"
echo "  LIMPIADOR DE ALMACENAMIENTO"
echo "================================"

# Verificar conexion ADB
if ! adb devices | grep -q "device$"; then
    echo "ERROR: No se detecta el celular."
    echo "Conecta el celular por USB con Depuracion USB activada."
    exit 1
fi

# Mostrar espacio antes de limpiar
echo "Espacio ANTES de limpiar:"
adb shell df /data | tail -1 | awk '{print "  Usado: "$3" | Libre: "$4}'

echo ""
echo "[1/5] Limpiando cache del sistema..."
adb shell rm -rf /data/local/tmp/* 2>/dev/null

echo "[2/5] Limpiando cache de todas las apps instaladas..."
for pkg in $(adb shell pm list packages -3 | sed 's/package://'); do
    adb shell pm clear "$pkg" --cache-only 2>/dev/null
    printf "."
done
echo ""

echo "[3/5] Eliminando archivos temporales de descargas..."
adb shell find /sdcard/Download -name "*.tmp" -delete 2>/dev/null
adb shell find /sdcard/Download -name "*.part" -delete 2>/dev/null

echo "[4/5] Limpiando miniaturas (thumbnails) antiguas..."
adb shell find /sdcard/DCIM/.thumbnails -type f -delete 2>/dev/null
adb shell find /sdcard/.thumbnails -type f -delete 2>/dev/null

echo "[5/5] Buscando archivos grandes (mayores a 100MB)..."
echo "Archivos grandes encontrados:"
adb shell find /sdcard -size +100M -type f 2>/dev/null | while read f; do
    size=$(adb shell stat -c%s "$f" 2>/dev/null)
    mb=$((size / 1024 / 1024))
    echo "  ${mb}MB - $f"
done

# Mostrar espacio despues de limpiar
echo ""
echo "Espacio DESPUES de limpiar:"
adb shell df /data | tail -1 | awk '{print "  Usado: "$3" | Libre: "$4}'

echo ""
echo "================================"
echo "  LIMPIEZA COMPLETADA"
echo "================================"
