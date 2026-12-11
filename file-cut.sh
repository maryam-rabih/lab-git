#!/bin/bash

#Nombre del fichero FASTC como argumento
fichero=$1

#Contar las lineas del fichero
lineas=$(wc -l < "$fichero")

#Calcular el numero de lineas que quermeos conservar
corte=$((lineas/13))

#Guardar las primeras lineas en un fichero temporal
head -n "$corte" "$fichero" > "$fichero.tmp"

#Reemplazar el fichero original por el fichero recortado
mv "$fichero.tmp" "$fichero"

