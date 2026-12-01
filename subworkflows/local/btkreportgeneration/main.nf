include { PDFGENERATION} from '../../../modules/local/pdfgeneration/main'


workflow BTKREPORTGENERATION {

    take:
    samplesheet_btk_plots 

    main:
    
    BTKREPORTGENERATION (samplesheet_btk_plots)
    emit:

    btk_report = BTKREPORTGENERATION.out.pdf
}
