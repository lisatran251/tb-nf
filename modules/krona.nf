process KRONA {
    tag "Krona_plots"
    
    tag "${meta.classifier}-${meta.id}"

    conda "bioconda::krona=2.7.1"
    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/krona:2.7.1--pl526_5' :
        'biocontainers/krona:2.7.1--pl526_5' }"

    input:
    tuple val(meta_k), path(kraken_reports)
    tuple val(meta_c), path(centrifuge_reports, centrifuge_txts)
    
    output:
    path("*.html"), emit: html
    
    script:
    """
    # Convert Kraken2 reports to Krona format
    kraken2-translate --db $params.kraken2_db ${meta_k}.kraken2.txt > ${meta_k}.kraken2.krona
    
    # Convert Centrifuge reports to Krona format  
    awk 'BEGIN{OFS="\\t"}{print \$2,\$3}' ${meta_c}.centrifuge.kreport > ${meta_c}.centrifuge.krona
    
    # Create Krona charts
    ktImportText -o krona_comparison.html \\
                 ${meta_k}.kraken2.krona,${meta_c}.centrifuge.krona
    """
}