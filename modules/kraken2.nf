process KRAKEN2 {
    tag "${meta.id}"

    conda "bioconda::kraken2=2.0.8_beta"
    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/kraken2:2.0.8_beta--pl526hc9558a2_2' :
        'biocontainers/kraken2:2.0.8_beta--pl526hc9558a2_2' }"
    
    input:
    tuple val(meta), path(reads)
    
    output:
    tuple val(meta), path("*.report"), emit: out
    path("*.txt"), optional: true
    
    script:
    def (read1, read2) = reads
    def single_end = read2 ? "" : "--single-end"
    
    """
    kraken2 --db $params.kraken2_db \
            --paired $single_end \
            --report ${meta.id}.kraken2.report \
            --output ${meta.id}.kraken2.txt \
            $read1 $read2
    """
}