process CENTRIFUGE {
    tag "${meta.id}-${db_name}"
    
    conda "bioconda::centrifuge=1.0.4_beta"
    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/centrifuge:1.0.4_beta--he513fc3_5' :
        'biocontainers/centrifuge:1.0.4_beta--he513fc3_5' }"

    input:
    tuple val(meta), path(reads)
    
    output:
    tuple val(meta), path("*.report"), path("*.txt"), emit: out
    
    script:
    def (read1, read2) = reads
    def paired_flag = read2 ? "-1 $read1 -2 $read2" : "-U $read1"
    
    """
    centrifuge -x $params.centrifuge_db \\
               $paired_flag \\
               --report-file ${meta.id}.centrifuge.report \\
               -S ${meta.id}.centrifuge.txt \\
               --threads $task.cpus
    
    # Generate Krona-compatible report
    centrifuge-kreport -x $params.centrifuge_db \\
                      ${meta.id}.centrifuge.txt > ${meta.id}.centrifuge.kreport
    """
}