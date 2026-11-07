#!/bin/bash
# Arranca n8n para el agente de rotación de la librería.
#
# Desde n8n 2.0, el nodo "Read/Write Files from Disk" sólo escribe dentro de
# ~/.n8n-files salvo que se le diga otra cosa. Sin esta variable el nodo
# "Guardar el informe" falla con «Access to the file is not allowed».
# Las variables de entorno se leen al arrancar: si n8n ya está abierto hay
# que cerrarlo (Ctrl+C) y volver a lanzarlo con este script.

export NODES_EXCLUDE='[]'
export N8N_BLOCK_ENV_ACCESS_IN_NODE=false
export N8N_RESTRICT_FILE_ACCESS_TO="$HOME/arenales"

echo "Carpeta permitida para escribir: $N8N_RESTRICT_FILE_ACCESS_TO"
npx n8n
