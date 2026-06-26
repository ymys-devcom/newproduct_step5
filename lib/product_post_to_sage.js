function populateSites() {
  let sites = [];
  var site = "";
  for (var i in draft.value.Sites) {
    site = `<FLD NAME="PRODUCT_SITE" type="Char">` + draft.value.Sites[i].site_code + `</FLD>
<FLD NAME="ABCCLASS" type="Integer">` + draft.value.Sites[i].abc_class + `</FLD>
<FLD NAME="PRODUCTBUYER" type="Char">` + draft.value.Sites[i].buyer + `</FLD>
<FLD NAME="SUGGESTIONTYPE" type="Integer">` + draft.value.Sites[i].suggestion_type + `</FLD>
<FLD NAME="SAFETYSTOCK" type="Decimal">` + (draft.value.Sites[i].safety_stock != null ? draft.value.Sites[i].safety_stock : "") + `</FLD>
<FLD NAME="REORDERTHRESH" type="Decimal">` + (draft.value.Sites[i].reorder_threshold != null ? draft.value.Sites[i].reorder_threshold : "") + `</FLD>
<FLD NAME="MAXIMUMSTOCK" type="Decimal">` + (draft.value.Sites[i].max_stock != null ? draft.value.Sites[i].max_stock : "") + `</FLD>
<FLD NAME="EOQ" type="Decimal">` + (draft.value.Sites[i].eoq != null ? draft.value.Sites[i].eoq : "") + `</FLD>
<FLD NAME="REORDERMODE" type="Integer">` + draft.value.Sites[i].reorder_mode + `</FLD>
<FLD NAME="REORDER_POLICY" type="Char">BNT</FLD>
<FLD NAME="RECEIPTLOCATIONTYPE" type="Char">` + draft.value.Sites[i].default_location_code + `</FLD>
<FLD NAME="RECEIPTLOCATION" type="Char">` + draft.value.Sites[i].default_location + `</FLD>
<FLD NAME="STOCKLOCATIONTYPE" type="Char">` + draft.value.Sites[i].default_location_code2 + `</FLD>
<FLD NAME="STOCKLOCATION" type="Char">` + draft.value.Sites[i].default_location2 + `</FLD>
<FLD NAME="PICKINGLOCATIONTYPE" type="Char">` + draft.value.Sites[i].default_location_code3 + `</FLD>
<FLD NAME="PICKINGLOCATION" type="Char">` + draft.value.Sites[i].default_location3 + `</FLD>
<FLD NAME="CUSTRETLOCATIONTYPE" type="Char">` + draft.value.Sites[i].ret_location_code + `</FLD>
<FLD NAME="CUSTRETLOCATION" type="Char">` + draft.value.Sites[i].ret_location + `</FLD>
<FLD NAME="REORDSITE" type="CHAR">` + (draft.value.Sites[i].suggestion_type == "4" ? "OH01" : "") + `</FLD>
<FLD NAME="PRODUCTIONROUTING" type="Char">` + (draft.value.ItemType == "PBOM" ? "LABOR-WHS" : "") + `</FLD>
<FLD NAME="PRODUCTIONROUTINGCODE" type="Integer">` + (draft.value.ItemType == "PBOM" ? 1 : "") + `</FLD>
<FLD NAME="VALUATIONMETHOD" type="Char">` + (draft.value.ItemType == "NMAN" || draft.value.ItemType == "CBOM" || draft.value.AccountingCode == "CONSV" ? "STD" : "AVC") + `</FLD>`;
    sites.push(site);
  }
  return sites;
} 

function populateProduct() {

  let sites = populateSites();
/*  var product = `<soapenv:Envelope>
<soapenv:Header/>
<soapenv:Body>
<wss:run>
<callContext>
    <codeLang>ENG</codeLang>
    <poolAlias>WOPUAT</poolAlias>
</callContext>
<publicName>YPRODSITE</publicName>
<inputXml>
<![CDATA[<PARAM>
<TAB dim="10" ID="SITES" SIZE="` + sites.length + `">`;*/

  var product = `<PARAM>
<TAB dim="10" ID="SITES" SIZE="` + sites.length + `">`;

  for (var i in sites) {
    product = product + `<LIN NUM="` + (parseInt(i) + 1) + `">
    ` + sites[i] + ` 
</LIN>`
  }
  
product = product + `</TAB>
<GRP ID="GRP1">
<FLD NAME="PRODUCT_CODE" type="Char">` + draft.value.ProductCode.toUpperCase() + `</FLD>
<FLD NAME="PRODUCT_DESCRIPTION" type="Char">` + draft.value.Description + `</FLD>
<FLD NAME="PRODUCT_DESCRIPTION2" type="Char">` + draft.value.Description2 + `</FLD>
<FLD NAME="PRODUCT_CATEGORY" type="Char">` + draft.value.ExternalCategoryID + `</FLD>
<FLD NAME="PRODUCT_STATUS" type="Integer">` + draft.value.ProductStatus + `</FLD>
<FLD NAME="NEW_PRODUCT" type="Integer">2</FLD>
<FLD NAME="TECH_CHECK" type="Integer">1</FLD>
<FLD NAME="CANADA_ADMISSIBLE" type="Integer">` + draft.value.CanadaAdmissible + `</FLD>
<FLD NAME="HAZMAT" type="Integer">` + draft.value.IsHazmat + `</FLD>
<FLD NAME="STOCK_UNIT" type="Char">EA</FLD>
<FLD NAME="ACCOUNTING_CODE" type="Char">` + draft.value.AccountingCode + `</FLD>
<FLD NAME="TAX_LEVEL" type="Char">NOR</FLD>
<FLD NAME="BUYER" type="Char">` + draft.value.Buyer + `</FLD>
<FLD NAME="WEIGHT" type="Char">LB</FLD>
<FLD NAME="WEIGHTSTK" type="Decimal">` + (draft.value.Weight != null ? draft.value.Weight : "") + `</FLD>
<FLD NAME="BRAND" type="Char">` + (draft.value.Brand != null ? (draft.value.X3YBrandCode != null ? draft.value.X3YBrandCode.toUpperCase() : (draft.value.ShortBrandName != null ? draft.value.ShortBrandName.toUpperCase() : "")) : "") + `</FLD>
<FLD NAME="CUSTOMS" type="Decimal">` + (draft.value.CustomsDutyRate * 100) + `</FLD>
<FLD NAME="FREIGHT" type="Decimal">` + (draft.value.FreightPercent * 100) + `</FLD>
<FLD NAME="DIMUNIT" type="Char">IN</FLD>
<FLD NAME="HEIGHT" type="Decimal">` + (draft.value.Height !=  null ? draft.value.Height : "") + `</FLD>
<FLD NAME="WIDTH" type="Decimal">` + (draft.value.Width != null ? draft.value.Width : "") + `</FLD>
<FLD NAME="LENGTH" type="Decimal">` + (draft.value.Length != null ? draft.value.Length : "") + `</FLD>
<FLD NAME="ECCN" type="Char">` + draft.value.ECCN + `</FLD>
<FLD NAME="ITAR" type="Integer">` + draft.value.ITAR + `</FLD>
<FLD NAME="CONDITION" type="Char">` + draft.value.Condition + `</FLD>
<FLD NAME="ZHAZMATNUM" type="Integer">` + (draft.value.HazMatUN == null ? "" : draft.value.HazMatUNCode) + `</FLD>
<FLD NAME="MODEL" type="Char">` + (draft.value.ItemModel == null ? "" : draft.value.ItemModel) + `</FLD>
<FLD NAME="ORIGIN" type="Char">` + draft.value.CountryOfOrigin + `</FLD>
<FLD NAME="PAKSTOKCONV" type="Decimal">` + draft.value.PackStockConv + `</FLD>
<FLD NAME="UPC" type="Char">` + (draft.value.BarcodeX3 == null ? "" : draft.value.BarcodeX3) + `</FLD>
<FLD NAME="ISSUING_PAC" type="Integer">` + draft.value.IssuePack + `</FLD>
<FLD NAME="CASEPACK_UOM" type="Char">EA</FLD>
<FLD NAME="NEWPROD_UDATE" type="Date">` + new Date().getMonth() + new Date().getDate() + new Date().getYear() + `</FLD>
<FLD NAME="CALIBER" type="Char">` + (draft.value.Caliber == null ? "" : draft.value.Caliber) + `</FLD>
<FLD NAME="DLX_BARCODE" type="Char">` + draft.value.DLXBarcode + `</FLD>
<FLD NAME="PACKUNIT" type="Char">CPK</FLD>
<FLD NAME="CHANGEABLE" type="Integer">1</FLD>
<FLD NAME="LABELFORMAT" type="Char">ALLOC</FLD>
<FLD NAME="DLX_PARTUNIT" type="Char">EA</FLD>
<FLD NAME="HTC" type="Integer">` + draft.value.HTC + `</FLD>
<FLD NAME="PRODUCT_TYPE" type="Integer">` + (draft.value.ItemType == "CBOM" ? 3 : 1) + `</FLD>
<FLD NAME="STOCKMANAGED" type="Integer">` + (draft.value.ItemType == "CBOM" || draft.value.ItemType == "NMAN" ? 1 : 2) + `</FLD>
</GRP>
<TAB dim="10" ID="SUPPLIER" SIZE="1" >
<LIN NUM="1" >
  <FLD NAME="SUPPLIERNUM" type="Char">` + draft.value.SupplierNumber + `</FLD>
  <FLD NAME="MANUPARTNUM" type="Char">` + draft.value.MPN + `</FLD>
  <FLD NAME="SUPPLIERPACKUNIT" type="Char">EA</FLD>
  <FLD NAME="PACKINGCON" type="Decimal">` + draft.value.PackStockConv + `</FLD>
  <FLD NAME="SUPPLIERQTY" type="Decimal">` + draft.value.SupplierCasePackQuantity + `</FLD>
  <FLD NAME="LIABILITYCODE" type="Integer">` + draft.value.InsuranceLiabilityCode + `</FLD>
  <FLD NAME="SUPLANDCOSCOEF" type="Decimal">` + draft.value.LandedCost + `</FLD>
</LIN>
</TAB>
</PARAM>`;

// Removed https://pyramyd.atlassian.net/browse/CDEV-9407
// <FLD NAME="ASSEMBLYUOM" type="Char">` + (draft.value.ItemType == "PBOM" ? "MIN" : "EA") + `</FLD>
// <FLD NAME="ASSEMBLYTIME" type="Decimal">` + (draft.value.ItemType == "PBOM" && draft.value.AssemblyTime != null ? draft.value.AssemblyTime : 1) + `</FLD>


  //  Managed Product: ITMTYP - 1; STOMGTCOD - 2
//  Non Managed Product: ITMTYP - 1; STOMGTCOD - 1
//  Commercial BOM: ITMTYP - 3; STOMGTCOD - 1
//  Production BOM: ITMTYP - 1; STOMGTCOD - 2
  
/*  </PARAM>]]>
</inputXml>
</wss:run>
</soapenv:Body>
</soapenv:Envelope>`;*/
  
  return product;
}

//console.log("sites xml: \n" + populateSites().length);

if (draft.value.WAOnly) {
  if (draft.value.DistributionZone != "I") {
    // Create REAL products 
    pyr_product_create.trigger();
  } else {
    is_saving.setValue(false);
    await localStorage.clear();
    utils.openApp("5e31d040-f0f1-11ee-9b9a-df41a952f1de", {queryParams: {_embed: "true"}});
  }
} else {
  let postBody = populateProduct();
  console.log("product xml: \n" + postBody);
  //console.log("body before: " + post_product.body);
  
  /*sage_post_product.body = postBody;
  console.log("body after: " + sage_post_product.body);
  sage_post_product.trigger();*/
  await product_post_body.setValue(postBody);
  console.log("body before: " + sage_post_product.body);
  sage_post_product.trigger();
}