#!/bin/bash

# Configuración
SORTED_DIR="00_sorted_genomes"
mkdir -p "$SORTED_DIR"

# Array con los archivos de genoma
GENOMES=(
    "GCA_004123355.1_A_nigrospora_JS1675.fasta"
    "GCA_048127505.1_X_escharoidea_SCLS2.fasta"
    "GCA_048127525.1_X_rogersionigripes_YNWS1.fasta"
    "GCA_051529095.1_X_digitata_DSM914.fasta"
    "GCA_051622775.1_Xfeejeensis_Xyl2.fasta"
)

echo "=========================================="
echo "Ejecutando funannotate sort"
echo "=========================================="

# Loop para ordenar cada genoma
for GENOME in "${GENOMES[@]}"; do
    BASE=$(basename "$GENOME" .fasta)
    OUTPUT_FILE="${SORTED_DIR}/${BASE}_sorted.fasta"

    echo "-> Ordenando $GENOME..."

    funannotate sort -i "$GENOME" -o "$OUTPUT_FILE" --minlen "500"

    if [ $? -eq 0 ] && [ -s "$OUTPUT_FILE" ]; then
        echo "   ✓ Finalizado: $OUTPUT_FILE"
    else
        echo "   ✗ Error al ordenar $BASE"
    fi
    echo "----------------------------------------------------------"
done

echo ""
echo "=========================================="
echo "Proceso finalizado"
echo "Los genomas ordenados están en $SORTED_DIR"
echo "=========================================="
