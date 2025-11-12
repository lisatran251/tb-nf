#!/usr/bin/env nextflow
nextflow.enable.dsl = 2

params.samplesheet   = "/mnt/data/TB_Zymo/in5060/samplesheet.csv"
params.centrifuge_db = "/mnt/data/ltran/tb_prj/p_compressed"
params.outdir        = "results"

include { CENTRIFUGE } from './modules/centrifuge'
include { KRONA }      from './modules/krona'

//
// Parse samplesheet (CSV with: id,r1,r2)
//
Channel
    .fromPath(params.samplesheet)
    .splitCsv(header:true)
    .map { row ->
        tuple([id: row.id], file(row.r1), file(row.r2))
    }
    .set { read_pairs }

//
// Run Centrifuge
//
centrifuge_results = CENTRIFUGE(read_pairs, params.centrifuge_db)

//
// Run Krona after classification
//
KRONA(centrifuge_results.out)
