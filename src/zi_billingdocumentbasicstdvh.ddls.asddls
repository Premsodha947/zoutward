@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'I_BillingDocumentBasicStdVH'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zI_BillingDocumentBasicStdVH as select from I_BillingDocumentBasicStdVH
{
    key BillingDocument,
        BillingDocumentType
}
