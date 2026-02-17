@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS FOR SUBCON CHALLAN'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSD_JSN_SCREEN
  as select from I_BillingDocument     as header
    inner join   I_BillingDocumentItem as item on header.BillingDocument = item.BillingDocument
left outer join I_BillingDocumentPartner as c on ( c.BillingDocument = header.BillingDocument
                                                  and c.PartnerFunction = 'ZF' )
{
      @Consumption.filter: { selectionType: #SINGLE }
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'zI_BillingDocumentBasicStdVH', element: 'BillingDocument' }
      }]
  key header.BillingDocument       as InvoiceNumber,
      c.ReferenceBusinessPartner as TransporterCode,
      header.YY1_VehicleNumber_BDH as vehicleNumber,
      header.YY1_Vehicletype_BDH   as vehicleType,
      header.YY1_Vehiclecap_BDH    as vehicleCapacity,
      item.BillingDocumentItem     as LineItem,
      item.Material                as Material,
      item.BaseUnit                as UoM,
      item.BillingQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      item.BillingQuantity         as InvoiceQuantity
//      cast( '' as abap.char(1) ) as Gateout


}
where
  item.BillingDocumentType = 'JSN'
//  and dup.InvoiceNo is null
