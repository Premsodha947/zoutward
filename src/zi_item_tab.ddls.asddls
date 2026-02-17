@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'LINE ITEM INTERFACE'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define   view entity ZI_ITEM_TAB 
as select from zsd_item_tab
 association to parent ZI_HEADER_TAB as _Header on $projection.GateEntryNo = _Header.GateEntryNo
{
    key gate_entry_no as GateEntryNo,
        item_no as ItemNo,
    zchalan as Zchalan,
    material as Material,
    uom as Uom,
    quantity as Quantity,
    _Header
}
