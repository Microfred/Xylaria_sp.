# Xylaria_sp.

## funannotate Xylaria_sp
Para reaalizar el anotado de las diferentes especies de Xylaria sp se empleo el siguiente comando
```
for genome in 00_sorted_genomes/*_sorted.fasta; do
    # Extraer el nombre base del archivo para usar como directorio de salida
    base=$(basename "$genome" _sorted.fasta)
    
    echo "Procesando: $base"
    
    funannotate predict \
        -i "$genome" \
        -o "07_funannotate_output_${base}" \
        -s "Xylaria_sp" \
        --busco_db pezizomycotina \
        --cpus 12
        
    echo "Completado: $base"
    echo "------------------------"
done
```
