@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'HEADER TABLE PROJECTION'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZC_HEADER_TAB 
 provider contract transactional_query
as projection on ZI_HEADER_TAB
{
    key GateEntryNo,
    Plant,
    TransporterCode,
    VehicleNo,
    VehicleType,
    VehicleCapacity,
    InvoiceNo,
//    Gateout,
    /* Associations */
    _Item : redirected to composition child ZC_ITEM_TAB
}
