<Container
  id="container3"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  heightType="fill"
  hidden="{{draft.value.WAOnly}}"
  loading="{{is_saving.value}}"
  marginType="normal"
  padding="12px"
  showBody={true}
  showHeader={true}
>
  <Header>
    <Link
      id="link9"
      hidden="{{localStorage.values.isValidStep2 == undefined ||localStorage.values.isValidStep2 == true}}"
      horizontalAlign="right"
      iconBefore="bold/interface-alert-warning-triangle"
      marginType="normal"
      showUnderline="hover"
      style={{ ordered: [] }}
      text="Incomplete form"
      textSize="default"
    >
      <Event
        id="e7215e7d"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "7193db28-1cdf-11ef-84dd-039d8b6046e1" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Link
      id="link5"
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
      text="Shipping (X3)"
      textSize="h4"
    >
      <Event
        id="21e6be34"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "7193db28-1cdf-11ef-84dd-039d8b6046e1" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Header>
  <View id="97986" viewKey="View 1">
    <Text
      id="text103"
      marginType="normal"
      value="Buyer"
      verticalAlign="center"
    />
    <Text
      id="text106"
      marginType="normal"
      style={{
        ordered: [{ color: '{{draft.value.Buyer != null ? "" : "danger"}}' }],
      }}
      value={
        '**{{ draft.value.Buyer != null ? draft.value.BuyerDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text109"
      marginType="normal"
      value="Country of Origin"
      verticalAlign="center"
    />
    <Text
      id="text112"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.CountryOfOrigin != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.CountryOfOrigin != null ? draft.value.CountryOfOriginDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Container
      id="container7"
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
          id="containerTitle13"
          marginType="normal"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="3bd3c" viewKey="View 1">
        <Text
          id="text115"
          marginType="normal"
          value="HTC (ZECCN)"
          verticalAlign="center"
        />
        <Text
          id="text117"
          marginType="normal"
          style={{
            ordered: [{ color: '{{draft.value.HTC != null ? "" : "danger"}}' }],
          }}
          value={
            '**{{ draft.value.HTC != null ? draft.value.HTCDisplay : "⚠️" }}**'
          }
          verticalAlign="center"
        />
      </View>
    </Container>
    <Text
      id="text122"
      marginType="normal"
      value="ECCN"
      verticalAlign="center"
    />
    <Text
      id="text123"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.ECCN != null && draft.value.ECCN.trim().length > 0 ? "" : "danger"}}',
          },
        ],
      }}
      value={'**{{ draft.value.ECCN.length > 0 ? draft.value.ECCN : "⚠️"}}**'}
      verticalAlign="center"
    />
    <Text id="text91" marginType="normal" value="ITAR" verticalAlign="center" />
    <Text
      id="text94"
      marginType="normal"
      style={{
        ordered: [{ color: '{{draft.value.ITAR != null ? "" : "danger"}}' }],
      }}
      value={
        '**{{ draft.value.ITAR != null ? (draft.value.ITAR == 2 ? "Yes" : "No") : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text97"
      marginType="normal"
      value="Insurance Liability Code"
      verticalAlign="center"
    />
    <Text
      id="text99"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.InsuranceLiabilityCode != null ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.InsuranceLiabilityCode != null ? draft.value.InsuranceLiabilityCodeDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text104"
      marginType="normal"
      value="Is HazMat"
      verticalAlign="center"
    />
    <Text
      id="text101"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.IsHazmat != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{draft.value.IsHazmat != null ? draft.value.IsHazmatDisplay : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text92"
      marginType="normal"
      value="Hazmat UN Number"
      verticalAlign="center"
    />
    <Text
      id="text89"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.IsHazmat == 1 || draft.value.HazMatUN != null ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.IsHazmat == 1 || draft.value.HazMatUN != null ? (draft.value.HazMatUNDisplay != null && draft.value.HazMatUNDisplay.length > 0 ? draft.value.HazMatUNDisplay : "-") : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text110"
      marginType="normal"
      value="Canada Admissible"
      verticalAlign="center"
    />
    <Text
      id="text107"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.CanadaAdmissible != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.CanadaAdmissible != null ? (draft.value.CanadaAdmissible == 2 ? "Yes" : "No") : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text113"
      marginType="normal"
      value="DLX Barcode"
      verticalAlign="center"
    />
    <Text
      id="text116"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.DLXBarcode != null ? (draft.value.DLXBarcode.length > 0 ? draft.value.DLXBarcode : "-") : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text98"
      marginType="normal"
      value="DLX Line No."
      verticalAlign="center"
    />
    <Text
      id="text95"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.DLXLineNo != null ? draft.value.DLXLineNo.toLocaleString() : "⚠️" }} {{draft.value.DLXPartUnit}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text102"
      marginType="normal"
      value="Customs Duty Rate"
      verticalAlign="center"
    />
    <Text
      id="text100"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.CustomsDutyRate != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.CustomsDutyRate != null ? draft.value.CustomsDutyRate * 100 : "⚠️ " }}%**'
      }
      verticalAlign="center"
    />
    <Text
      id="text88"
      marginType="normal"
      value="Freight Percent"
      verticalAlign="center"
    />
    <Text
      id="text90"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.FreightPercent != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.FreightPercent != null ? draft.value.FreightPercent * 100 : "⚠️ " }}%**'
      }
      verticalAlign="center"
    />
    <Text
      id="text108"
      marginType="normal"
      value="Landed Cost Coef."
      verticalAlign="center"
    />
    <Text
      id="text105"
      marginType="normal"
      style={{
        ordered: [
          { color: '{{draft.value.LandedCost != null ? "" : "danger"}}' },
        ],
      }}
      value={
        '**{{ draft.value.LandedCost != null ? draft.value.LandedCost : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text114"
      marginType="normal"
      value="Issue Pack"
      verticalAlign="center"
    />
    <Text
      id="text111"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.IssuePack != null ? draft.value.IssuePack : "-" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text93"
      hidden="true"
      marginType="normal"
      value="Pack / Stock Conv."
      verticalAlign="center"
    />
    <Text
      id="text96"
      hidden="true"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.PackStockConv != null && draft.value.PackStockConv > 0 ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.PackStockConv != null ? draft.value.PackStockConv : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text118"
      marginType="normal"
      value="Weight"
      verticalAlign="center"
    />
    <Text
      id="text119"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.Weight != null ? draft.value.Weight : "-" }} {{draft.value.WeightUOM}}** '
      }
      verticalAlign="center"
    />
    <Text
      id="text120"
      marginType="normal"
      value="Dimensions (H x W x L)"
      verticalAlign="center"
    />
    <Text
      id="text121"
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '**{{ draft.value.Height != null ? draft.value.Height : "-" }} x {{draft.value.Width != null ? draft.value.Width : "-"}} x {{draft.value.Length != null ? draft.value.Length : "-"}} {{draft.value.DimensionalUnit}}**'
      }
      verticalAlign="center"
    />
  </View>
</Container>
