if (clickup_lookups_cache.value == null || clickup_lookups_cache.value == undefined) {
  await clickup_get_lookups.trigger();
}

clickup_py_number.setValue(py_num.value);

let mfrID = null;
let productTypeID = null;
let brandCode = null;
//const selectedBrand = draft.value.BrandDisplay;
const selectedSubType = draft.value.ProductType == "Pellets" ? "Pellets/BBs" : draft.value.ProductSubTypeDisplay;
const selectedBrandCode = draft.value.SoldOn;

for (var i in clickup_lookups_cache.value.fields) {
  /*if (clickup_lookups_cache.value.fields[i].name == "Manufacturer" && 
      clickup_lookups_cache.value.fields[i].type_config != null && 
      clickup_lookups_cache.value.fields[i].type_config.options.length > 0 ) {
    let mfrs = clickup_lookups_cache.value.fields[i].type_config.options;
    let mfr = mfrs.find((m) => m.name == selectedBrand);
    if (mfr != null && mfr != undefined) {     
      mfrID = mfr.id;
      clickup_manufacturer_id.setValue(mfrID);
    }
  } else*/ if (clickup_lookups_cache.value.fields[i].name == "Product Type" && 
      clickup_lookups_cache.value.fields[i].type_config != null && 
      clickup_lookups_cache.value.fields[i].type_config.options.length > 0 ) {
    let pts = clickup_lookups_cache.value.fields[i].type_config.options;
    let pt = pts.find((m) => m.name == selectedSubType);
    if (pt != null && pt != undefined) {     
      productTypeID = pt.id;
      clickup_product_type.setValue(productTypeID);
    }
  } else if (clickup_lookups_cache.value.fields[i].name == "Brand Code" && 
      clickup_lookups_cache.value.fields[i].type_config != null && 
      clickup_lookups_cache.value.fields[i].type_config.options.length > 0 ) {
    let brands = clickup_lookups_cache.value.fields[i].type_config.options;
    let brand = brands.find((m) => m.name == selectedBrandCode);
    if (brand == null || brand == undefined) {
      brandCode = null;
    } else {
      brandCode = brand.id;
    }
    clickup_brand_code.setValue(brandCode);
  }
  
}

  console.log(mfrID);
  console.log(productTypeID);
  console.log(brandCode);

/*if (mfrID == null) {
  clickup_manufacturer_id.setValue(null);
  utils.showNotification({title: "ClickUp mapping warning", description: "Could not map Manufacturer ("+ selectedBrand +") to the defined list in ClickUp. Please contact your Clickup Admin and add missing mapping in Clickup.", notificationType: "warning", duration: 10} );
  //is_saving.setValue(false);
} */
if (productTypeID == null) {
  clickup_product_type.setValue(null);
  utils.showNotification({title: "ClickUp mapping warning", description: "Could not map Product Type ("+ selectedSubType +") to the defined list in ClickUp. Please contact your Clickup Admin and add missing mapping in Clickup.", notificationType: "warning", duration: 10} );
  //is_saving.setValue(false);
}

clickup_task_id.setValue(null);
clickup_task_name.setValue(draft.value.Description);
clickup_description.setValue("");
clickup_manufacturer.setValue(draft.value.BrandDisplay);

query_clickup_task_create.trigger();
console.log(query_clickup_task_create.data);


//clickup_lookups_cache.value.fields["Manufacturer"];
//console.log(manufacturers);