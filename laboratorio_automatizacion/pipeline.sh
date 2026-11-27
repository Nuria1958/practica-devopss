#!/bin/bash

echo "INICIO PIPELINE"

echo "Paso 1: Preparar ambiente"
mkdir -p build

echo "Paso 2: Validar archivos"

if [ -f reporte.sh ]
then
echo "Validacion correcta"
else
echo "Error"
exit 1
fi

echo "Paso 3: Ejecutar reporte"

./reporte.sh

echo "PIPELINE COMPLETADO"
