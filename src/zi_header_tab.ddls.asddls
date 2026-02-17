@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'HEADER TABLE INTERFACE'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_HEADER_TAB 
as select from zsd_header_tab
composition [1..*] of ZI_ITEM_TAB as _Item

{
    key gate_entry_no as GateEntryNo,
    plant as Plant,
    transporter_code as TransporterCode,
    vehicle_no as VehicleNo,
    vehicle_type as VehicleType,
    vehicle_capacity as VehicleCapacity,
    invoice_no as InvoiceNo,
//    gateout as Gateout,
    _Item
}
