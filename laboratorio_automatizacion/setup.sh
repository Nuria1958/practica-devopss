#!/bin/bash
# =====================================================
# setup.sh - Automatización de preparación de ambientes
# Práctica de Laboratorio 2 - DevOps con Bash
# =====================================================

set -e

# Variables
USUARIO=${1:-$(whoami)}
FECHA=$(date +"%Y-%m-%d %H:%M:%S")
PROYECTO="proyecto_${USUARIO}"
LOG="registro.log"
REPORTE="reporte.txt"

echo "======================================"
echo " Preparando ambiente de desarrollo"
echo " Usuario: $USUARIO"
echo " Fecha:   $FECHA"
echo "======================================"

# 1. Crear estructura de carpetas
echo "[1/4] Creando estructura de carpetas..."
mkdir -p "$PROYECTO"/{src,docs,tests,logs,config}

# 2. Registrar información
echo "[2/4] Registrando información..."
echo "$FECHA - Ambiente creado para $USUARIO en $(pwd)/$PROYECTO" >> "$LOG"

# 3. Validar espacio de trabajo
echo "[3/4] Validando espacio de trabajo..."
for dir in src docs tests logs config; do
    if [ -d "$PROYECTO/$dir" ]; then
        echo "  OK  -> $PROYECTO/$dir"
    else
        echo "  ERROR -> falta $PROYECTO/$dir"
        exit 1
    fi
done

# 4. Crear reporte
echo "[4/4] Generando reporte..."
{
    echo "===== REPORTE DE AMBIENTE ====="
    echo "Usuario:     $USUARIO"
    echo "Fecha:       $FECHA"
    echo "Host:        $(hostname)"
    echo "Directorio:  $(pwd)/$PROYECTO"
    echo ""
    echo "Estructura creada:"
    ls -l "$PROYECTO"
    echo ""
    echo "Espacio en disco:"
    df -h . | tail -1
} > "$REPORTE"

echo "======================================"
echo " Ambiente listo. Ver $REPORTE y $LOG"
echo "======================================"
