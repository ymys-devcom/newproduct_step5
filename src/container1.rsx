<Container
  id="container1"
  disabled=""
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hidden="{{draft.value.WAOnly}}"
  loading="{{is_saving.value}}"
  marginType="normal"
  padding="12px"
  showBody={true}
  showHeader={true}
>
  <Header>
    <Link
      id="link4"
      hidden=""
      iconAfter="bold/interface-edit-write-1"
      marginType="normal"
      showUnderline="hover"
      style={{
        ordered: [
          { text: "rgba(98, 98, 183, 1)" },
          { fontSize: "h4Font" },
          { fontWeight: "700" },
          { lineHeight: "1.11em" },
        ],
      }}
      text="General Info (X3)"
      textSize="h4"
    >
      <Event
        id="dae6e720"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "6abdc46c-1cdf-11ef-acc3-d7a0eda619af" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Link
      id="link11"
      hidden="{{localStorage.values.isValidStep1 == undefined ||localStorage.values.isValidStep1 == true}}"
      horizontalAlign="right"
      iconBefore="bold/interface-alert-warning-triangle"
      marginType="normal"
      showUnderline="hover"
      style={{ ordered: [] }}
      text="Incomplete form"
      textSize="default"
    >
      <Event
        id="dc1c6e17"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "6abdc46c-1cdf-11ef-acc3-d7a0eda619af" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Header>
  <View id="97986" viewKey="View 1">
    <Text
      id="text149"
      hidden=""
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.ItemType != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.ItemType != undefined && draft.value.ItemType != null ? draft.value.ItemTypeDescription : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text148"
      marginType="normal"
      value="Item Type"
      verticalAlign="center"
    />
    <Text
      id="text14"
      hidden={'{{ true || draft.value.ItemType == "PBOM"}}'}
      marginType="normal"
      value="Assembly Time"
      verticalAlign="center"
    />
    <Text
      id="text15"
      hidden={'{{true || draft.value.ItemType == "PBOM"}}'}
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.AssemblyTime != null || draft.value.ItemType != "PBOM" ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.AssemblyTime != undefined && draft.value.AssemblyTime != null ? draft.value.AssemblyTime : (draft.value.ItemType == "PBOM" ? "⚠️" : "-")}} mins**'
      }
      verticalAlign="center"
    />
    <Text
      id="text146"
      marginType="normal"
      value="FBA Product"
      verticalAlign="center"
    />
    <Text
      id="text147"
      hidden=""
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.FBAProduct != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.FBAProduct != undefined && draft.value.FBAProduct != null ? (draft.value.FBAProduct == 1 ? "Yes" : "No") : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text126"
      marginType="normal"
      value="Amazon Only Product"
      verticalAlign="center"
    />
    <Text
      id="text127"
      hidden=""
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.AmazonOnly != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.AmazonOnly != undefined && draft.value.AmazonOnly != null ? (draft.value.AmazonOnly == 1 ? "Yes" : "No") : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text124"
      marginType="normal"
      value="Product Code"
      verticalAlign="center"
    />
    <Text
      id="text125"
      hidden=""
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.ProductCode != null && draft.value.ProductCode.length > 0 && draft.value.ProductCode.length <= 20 ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.ProductCode.length > 0 ? draft.value.ProductCode.toUpperCase() : "⚠️"}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text26"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.MPN != null && draft.value.MPN.length > 0 && draft.value.MPN.length <= 30 ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.MPN != null && draft.value.MPN.trim().length > 0 ? draft.value.MPN : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text27"
      marginType="normal"
      value="Mfr. Part Number"
      verticalAlign="center"
    />
    <Text
      id="text37"
      marginType="normal"
      value="UPC / Barcode X3"
      verticalAlign="center"
    />
    <Text
      id="text36"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.BarcodeX3 != null && draft.value.BarcodeX3.trim() != "" && (!(/^\\d+$/.test(draft.value.BarcodeX3)) || draft.value.BarcodeX3.toString().length > 13) ? "danger" : ""}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.BarcodeX3 != null && draft.value.BarcodeX3.trim().length > 0 ? draft.value.BarcodeX3 : "-" }}**'
      }
      verticalAlign="center"
    />
    <Text id="text18" marginType="normal" value="Name" verticalAlign="center" />
    <Text
      id="text19"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Description != null && draft.value.Description.length > 0 && draft.value.Description.length <= 50 ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Description.length > 0 ? draft.value.Description : "⚠️"}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text20"
      marginType="normal"
      value="Name continued"
      verticalAlign="center"
    />
    <Text
      id="text21"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Description2 == null || draft.value.Description2.length <= 50 ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Description2 != null && draft.value.Description2.trim().length > 0 ? draft.value.Description2 : "-" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text16"
      marginType="normal"
      value="Category"
      verticalAlign="center"
    />
    <Text
      id="text17"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.Category != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.Category != null ? draft.value.CategoryDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text31"
      marginType="normal"
      value="Brand"
      verticalAlign="center"
    />
    <Text
      id="text30"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Brand != null || draft.value.DistributionZone != "P" ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Brand != null ? draft.value.BrandDisplay : (draft.value.DistributionZone == "P" ? "⚠️" : "-")}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text28"
      marginType="normal"
      value="Supplier Number"
      verticalAlign="center"
    />
    <Text
      id="text29"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.SupplierNumber != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.SupplierNumber != null ? draft.value.SupplierNumberDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text25"
      marginType="normal"
      value="Caliber"
      verticalAlign="center"
    />
    <Text
      id="text24"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Category != null && draft.value.ExternalCategoryID != null && (![1000, 1010, 2000, 2010, 3000, 3010, 3020].includes(draft.value.ExternalCategoryID) || draft.value.CaliberDisplay != null) ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Category != null && draft.value.ExternalCategoryID != null && (![1000, 1010, 2000, 2010, 3000, 3010, 3020].includes(draft.value.ExternalCategoryID) || draft.value.CaliberDisplay != null) ? (draft.value.CaliberDisplay != null ? draft.value.CaliberDisplay : "-" ) : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text22"
      marginType="normal"
      value="Item Model"
      verticalAlign="center"
    />
    <Text
      id="text23"
      marginType="normal"
      value={
        '**{{ draft.value.ItemModelDisplay != null && draft.value.ItemModelDisplay.trim().length > 0 ? draft.value.ItemModelDisplay : "-" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text33"
      marginType="normal"
      value="Supplier Case Pack QTY"
      verticalAlign="center"
    />
    <Text
      id="text32"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.SupplierCasePackQuantity != null ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.SupplierCasePackQuantity != null ? draft.value.SupplierCasePackQuantity.toLocaleString() : "⚠️" }}{{draft.value.CasePackUOM != null ? " " + draft.value.CasePackUOM : ""}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text42"
      marginType="normal"
      value="Estimated Cost"
      verticalAlign="center"
    />
    <Text
      id="text43"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.PriceList != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.PriceList != null ? draft.value.PriceList.toLocaleString() : "⚠️" }}{{draft.value.Currency != null ? " " + draft.value.Currency : ""}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text40"
      marginType="normal"
      value="Condition"
      verticalAlign="center"
    />
    <Text
      id="text41"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.Condition != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.Condition != null ? draft.value.ConditionDisplay : "Missing" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text38"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.AccountingCode != null ? draft.value.AccountingCodeDisplay : "" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text39"
      marginType="normal"
      value="Accounting Code"
      verticalAlign="center"
    />
    <Text
      id="text35"
      marginType="normal"
      value="Product Status"
      verticalAlign="center"
    />
    <Text
      id="text34"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.ProductStatus != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.ProductStatus != null ? draft.value.ProductStatusDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
  </View>
</Container>
