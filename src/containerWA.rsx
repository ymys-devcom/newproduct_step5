<Container
  id="containerWA"
  disabledByIndex={[]}
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hidden={
    '{{draft.value.DistributionZone == "I" || draft.value.SAGEOnly == true }}'
  }
  hiddenByIndex={[]}
  iconByIndex={[]}
  iconPositionByIndex={[]}
  labels={[]}
  loading="{{is_saving.value}}"
  marginType="normal"
  padding="12px"
  showBody={true}
  showHeader={true}
  tooltipByIndex={[]}
  viewKeys={[]}
  views={[]}
>
  <Header>
    <Link
      id="link7"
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
      text="Web Admin"
      textSize="h4"
    >
      <Event
        id="f9fdba11"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "853d5618-1cdf-11ef-84dd-bf18abdfbc52" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Link
      id="link8"
      hidden="{{localStorage.values.isValidStep4 == undefined ||localStorage.values.isValidStep4 == true}}"
      horizontalAlign="right"
      iconBefore="bold/interface-alert-warning-triangle"
      marginType="normal"
      showUnderline="hover"
      style={{ ordered: [] }}
      text="Incomplete form"
      textSize="default"
    >
      <Event
        id="9ae780ae"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "853d5618-1cdf-11ef-84dd-bf18abdfbc52" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Header>
  <View id="97986" viewKey="View 1">
    <Text
      id="text70"
      marginType="normal"
      value="Priority"
      verticalAlign="center"
    />
    <Text
      id="text71"
      marginType="normal"
      style={{ ordered: [] }}
      value="**{{ draft.value.Priority }}**"
      verticalAlign="center"
    />
    <Text
      id="text86"
      marginType="normal"
      value="Item Code"
      verticalAlign="center"
    />
    <Text
      id="text87"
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
      id="text73"
      marginType="normal"
      value="Mfr. Part Number"
      verticalAlign="center"
    />
    <Text
      id="text72"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.MPN != null && draft.value.MPN.length > 0 && draft.value.MPN.length <= 30 ? "" : "danger"}}',
          },
        ],
      }}
      value={'**{{ draft.value.MPN.length > 0 ? draft.value.MPN : "⚠️"}}**'}
      verticalAlign="center"
    />
    <Text id="text74" marginType="normal" value="UPC" verticalAlign="center" />
    <Text
      id="text75"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.BarcodeX3.length > 0 ? draft.value.BarcodeX3 : "-"}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text68"
      marginType="normal"
      value="Product Name"
      verticalAlign="center"
    />
    <Text
      id="text69"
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
      id="text76"
      marginType="normal"
      value="Manfuacturer/Brand"
      verticalAlign="center"
    />
    <Text
      id="text77"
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
      id="text152"
      hidden="{{!draft.value.WAOnly}}"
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
      id="text151"
      hidden="{{!draft.value.WAOnly}}"
      marginType="normal"
      value="Condition"
      verticalAlign="center"
    />
    <Text
      id="text78"
      marginType="normal"
      value="Product Type"
      verticalAlign="center"
    />
    <Text
      id="text79"
      marginType="normal"
      style={{ ordered: [] }}
      value="**{{draft.value.ProductType}}**"
      verticalAlign="center"
    />
    <Text
      id="text80"
      marginType="normal"
      value="Product Sub-Type"
      verticalAlign="center"
    />
    <Text
      id="text81"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.ProductSubType != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.ProductSubType != null ? draft.value.ProductSubTypeDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text82"
      marginType="normal"
      value="Parent Model ID"
      verticalAlign="center"
    />
    <Text
      id="text83"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{draft.value.ParentID != null ? draft.value.ParentID : "-"}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text84"
      marginType="normal"
      value="In Stock (ETA)"
      verticalAlign="center"
    />
    <Text
      id="text85"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.ETA != null && draft.value.ETA != "" ? moment(draft.value.ETA).format(\'MMM D, YYYY\') : "-"}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text130"
      marginType="normal"
      value="Special Order Weeks"
      verticalAlign="center"
    />
    <Text
      id="text131"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.SpecialOrderWeeks != null || draft.value.IsSpecialOrder ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.SpecialOrderWeeks != null ? draft.value.SpecialOrderWeeks : (draft.value.IsSpecialOrder ? "⚠️" : "-" ) }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text144"
      hidden="{{!draft.value.WAOnly}}"
      marginType="normal"
      value="Estimated Cost"
      verticalAlign="center"
    />
    <Text
      id="text145"
      hidden="{{!draft.value.WAOnly}}"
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
      id="text142"
      marginType="normal"
      value="MSRP"
      verticalAlign="center"
    />
    <Text
      id="text143"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.MSRP != null ? draft.value.MSRP.toLocaleString() : "-" }}{{draft.value.Currency != null ? " " + draft.value.Currency : ""}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text138"
      marginType="normal"
      value="Selling Price"
      verticalAlign="center"
    />
    <Text
      id="text139"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.SellingPrice != null ? draft.value.SellingPrice.toLocaleString() : "-" }}{{draft.value.Currency != null ? " " + draft.value.Currency : ""}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text140"
      marginType="normal"
      value="AV Price"
      verticalAlign="center"
    />
    <Text
      id="text141"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.AVPrice != null ? draft.value.AVPrice.toLocaleString() : "-" }}{{draft.value.Currency != null ? " " + draft.value.Currency : ""}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text128"
      marginType="normal"
      value="Is Coupon Allowed"
      verticalAlign="center"
    />
    <Text
      id="text129"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.IsCouponAllowed != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.IsCouponAllowed != null ? (draft.value.IsCouponAllowed == 1 ? "Yes" : "No") : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text10"
      marginType="normal"
      value="Sold on / Logo"
      verticalAlign="center"
    />
    <RadioGroup
      id="wa_sold_on4"
      disabled="true"
      groupLayout="singleColumn"
      hideLabel={true}
      itemMode="static"
      label="Sold on / Logo"
      marginType="normal"
      value="{{draft.value.SoldOn}}"
    >
      <Option id="b3d8a" value="ALL" />
      <Option id="b4878" value="PYR" />
      <Option id="29426" value="AGD" />
      <Option id="64fe9" disabled={false} hidden={false} value="AV" />
    </RadioGroup>
    <Container
      id="container6"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      marginType="none"
      padding="0"
      showBody={true}
      style={{ ordered: [{ border: "surfacePrimary" }] }}
    >
      <Header>
        <Text
          id="containerTitle12"
          marginType="normal"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="3bd3c" viewKey="View 1">
        <Text
          id="text11"
          marginType="normal"
          value="Sales Channels"
          verticalAlign="center"
        />
        <SwitchGroup
          id="sales_channels3"
          disabled="true"
          groupLayout="singleColumn"
          hideLabel={true}
          itemMode="static"
          label="Sales Channels"
          marginType="normal"
          value="{{ JSON.parse( draft.value.SalesChannels)}}"
        >
          <Option id="3d244" label="Amazon" value="A" />
          <Option id="ba2ba" label="Ebay" value="E" />
          <Option id="59592" hidden="true" label="Wish" value="W" />
        </SwitchGroup>
      </View>
    </Container>
  </View>
</Container>
