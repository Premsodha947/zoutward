@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'LINE ITEM PROJECTION'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define  view entity ZC_ITEM_TAB

as projection on ZI_ITEM_TAB
{
    key GateEntryNo,
        ItemNo,
    Zchalan,
    Material,
    Uom,
    Quantity,
    /* Associations */
    _Header : redirected to parent ZC_HEADER_TAB 
}
