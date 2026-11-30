process PDFGENERATION {
    tag "$meta.id"
    label 'process_single'

        conda "${moduleDir}/environment.yml"
    container "${ workflow.containerEngine in ['singularity', 'apptainer'] && !task.ext.singularity_pull_docker_container ?
        'oras://community.wave.seqera.io/library/img2pdf:0.6.3--2be3aecfa2d8ba62' :
        'community.wave.seqera.io/library/img2pdf:0.6.3--25f74a0d55b1c636' }"


    input:
    tuple val(meta), path(pngs)

    output:
    
    tuple val(meta), path("*.pdf"), emit: btk_reports_pdf
    tuple val("${task.process}"), val('img2pdf'), eval("img2pdf --version | sed 's/^img2pdf //'"), topic: versions, emit: versions_img2pdf

    when:
    task.ext.when == null || task.ext.when

    script:
    def args = task.ext.args ?: ''
    def prefix = task.ext.prefix ?: "${meta.id}"
    

    """
    img2pdf *.png -o ${prefix}_btk_reports.pdf
    """

    stub:
    def args = task.ext.args ?: ''
    def prefix = task.ext.prefix ?: "${meta.id}"
    """
    echo $args
    
    touch ${prefix}_btk_reports.pdf
    """
}
