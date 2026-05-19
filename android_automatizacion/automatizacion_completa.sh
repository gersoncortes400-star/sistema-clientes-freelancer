#!/bin/bash
# Script maestro: ejecuta limpieza y optimizacion de bateria juntos

echo "========================================"
echo "  AUTOMATIZACION COMPLETA DEL CELULAR"
echo "========================================"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Verificar conexion ADB una sola vez
if ! adb devices | grep -q "device$"; then
    echo "ERROR: No se detecta el celular."
    echo ""
    echo "Pasos para conectar:"
    echo "  1. Conecta el celular al PC por USB"
    echo "  2. Ve a Ajustes > Acerca del telefono"
    echo "  3. Toca 'Numero de compilacion' 7 veces"
    echo "  4. Ve a Ajustes > Opciones de desarrollador"
    echo "  5. Activa 'Depuracion USB'"
    echo "  6. Acepta el permiso en el celular y corre este script de nuevo"
    exit 1
fi

echo "Celular detectado."
echo ""

# Mostrar nivel de bateria actual
NIVEL=$(adb shell dumpsys battery | grep level | awk '{print $2}')
echo "Nivel de bateria actual: ${NIVEL}%"
echo ""

read -p "Ejecutar limpieza de almacenamiento? (s/n): " resp_limpieza
if [[ "$resp_limpieza" =~ ^[Ss]$ ]]; then
    bash "$SCRIPT_DIR/limpiar_almacenamiento.sh"
    echo ""
fi

read -p "Activar modo ahorro de bateria? (s/n): " resp_bateria
if [[ "$resp_bateria" =~ ^[Ss]$ ]]; then
    bash "$SCRIPT_DIR/optimizar_bateria.sh"
    echo ""
fi

echo "========================================"
echo "  AUTOMATIZACION FINALIZADA"
echo "========================================"
echo ""
echo "Para restaurar todo a normal:"
echo "  bash restaurar_normal.sh"
