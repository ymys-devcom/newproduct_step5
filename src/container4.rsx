<Container
  id="container4"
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
      id="link6"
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
      text="Purchase Info / Sites (X3)"
      textSize="h4"
    >
      <Event
        id="50ecf364"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "80bc7902-1cdf-11ef-84dd-8731e4e2d072" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <Link
      id="link10"
      hidden="{{localStorage.values.isValidStep3 == undefined ||localStorage.values.isValidStep3 == true}}"
      horizontalAlign="right"
      iconBefore="bold/interface-alert-warning-triangle"
      marginType="normal"
      showUnderline="hover"
      style={{ ordered: [] }}
      text="Incomplete form"
      textSize="default"
    >
      <Event
        id="3d3df6e9"
        event="click"
        method="openApp"
        params={{ ordered: [{ uuid: "80bc7902-1cdf-11ef-84dd-8731e4e2d072" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Header>
  <View id="97986" viewKey="View 1">
    <Text
      id="text12"
      hidden="{{draft.value.Sites != null && draft.value.Sites.length > 0}}"
      marginType="normal"
      style={{ ordered: [{ color: "danger" }] }}
      value="**There are no Sites configured. 
Please go to Step 3 and add one of more Sites**"
      verticalAlign="center"
    />
    <Tabs
      id="site_tabs"
      data="{{ draft.value.Sites }}"
      hidden="{{draft.value.Sites == null || draft.value.Sites.length == 0}}"
      iconByIndex={
        '{{ draft.value.Sites[i].product_code == null || draft.value.Sites[i].buyer == null || \n    draft.value.Sites[i].abc_class == null || draft.value.Sites[i].suggestion_type == null || \n     ((draft.value.Sites[current_site_index.value].abc_class != "7" && draft.value.Sites[current_site_index.value].site_code != "AM01" && draft.value.ItemType != "CBOM" && draft.value.ItemType != "PBOM") && (\n       draft.value.Sites[i].eoq == null || draft.value.Sites[i].max_stock == null || \n       draft.value.Sites[i].safety_stock == null || draft.value.Sites[i].reorder_threshold == null)) ?\n     "/icon:bold/interface-alert-warning-triangle" : ""\n}}\n'
      }
      style={{
        ordered: [
          { selectedBackground: "primary" },
          { unselectedText: "primary" },
        ],
      }}
      value={
        '{{ draft.value.Sites.length > 0 ? draft.value.Sites[0].site_code : ""}}'
      }
      values="{{ item.site_code }}"
    >
      <Event
        id="7c4d37a3"
        event="change"
        method="run"
        params={{
          ordered: [
            { src: "current_site_index.setValue(site_tabs.selectedIndex);" },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Tabs>
    <Text
      id="text47"
      marginType="normal"
      value="Product Code"
      verticalAlign="center"
    />
    <Text
      id="text46"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.ProductCode != null && draft.value.ProductCode.length > 0 ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.ProductCode != null && draft.value.ProductCode.length > 0 ? draft.value.ProductCode.toUpperCase() : "⚠️"}}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text45"
      marginType="normal"
      value="Buyer"
      verticalAlign="center"
    />
    <Text
      id="text44"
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
      id="text49"
      marginType="normal"
      value="ABC Class"
      verticalAlign="center"
    />
    <Text
      id="text48"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].abc_class != null ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].abc_class != null ? draft.value.Sites[current_site_index.value].abc_class_display : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text67"
      marginType="normal"
      value="Suggestion type"
      verticalAlign="center"
    />
    <Text
      id="text66"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].suggestion_type != null ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].suggestion_type != null ? draft.value.Sites[current_site_index.value].suggestion_type_display : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text61"
      marginType="normal"
      value="Safety stock"
      verticalAlign="center"
    />
    <Text
      id="text60"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].safety_stock != null || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM")  ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].safety_stock != null || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM") ? (draft.value.Sites[current_site_index.value].safety_stock == null ? "-" : draft.value.Sites[current_site_index.value].safety_stock) : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text51"
      marginType="normal"
      value="Reorder threshold"
      verticalAlign="center"
    />
    <Text
      id="text50"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].reorder_threshold != null || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM")  ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].reorder_threshold != null || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM") ? (draft.value.Sites[current_site_index.value].reorder_threshold == null ? "-" : draft.value.Sites[current_site_index.value].reorder_threshold) : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text63"
      marginType="normal"
      value="Maximum stock"
      verticalAlign="center"
    />
    <Text
      id="text62"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].max_stock != null  || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM") ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].max_stock != null || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM") ? (draft.value.Sites[current_site_index.value].max_stock == null ? "-" : draft.value.Sites[current_site_index.value].max_stock) : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text id="text65" marginType="normal" value="EOQ" verticalAlign="center" />
    <Text
      id="text64"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].eoq != null || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM") ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{ draft.value.Sites != null && draft.value.Sites.length > 0 && (draft.value.Sites[current_site_index.value].eoq != null || draft.value.Sites[current_site_index.value].abc_class == "7" || draft.value.Sites[current_site_index.value].site_code == "AM01" || draft.value.ItemType == "CBOM" || draft.value.ItemType == "PBOM") ? (draft.value.Sites[current_site_index.value].eoq == null ? "-" : draft.value.Sites[current_site_index.value].eoq) : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text53"
      marginType="normal"
      value="Reorder mode"
      verticalAlign="center"
    />
    <Text
      id="text52"
      marginType="normal"
      style={{
        ordered: [
          {
            color:
              '{{draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].reorder_mode != null ? "" : "danger"}}',
          },
        ],
      }}
      value={
        '**{{draft.value.Sites != null &&  draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].reorder_mode != null ? draft.value.Sites[current_site_index.value].reorder_mode_display : "⚠️" }}**'
      }
      verticalAlign="center"
    />
    <Text
      id="text55"
      marginType="normal"
      value="Default location"
      verticalAlign="center"
    />
    <Text
      id="text54"
      disableMarkdown={true}
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '{{draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].default_location.length > 0 ? draft.value.Sites[current_site_index.value].default_location : "-"}} {{draft.value.Sites != null && draft.value.Sites.length > 0 ? draft.value.Sites[current_site_index.value].default_location_code : ""}}'
      }
      verticalAlign="center"
    />
    <Text
      id="text57"
      marginType="normal"
      value="Default location 2"
      verticalAlign="center"
    />
    <Text
      id="text56"
      disableMarkdown={true}
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '{{draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].default_location2.length > 0 ? draft.value.Sites[current_site_index.value].default_location2 : "-"}} {{draft.value.Sites != null && draft.value.Sites.length > 0 ? draft.value.Sites[current_site_index.value].default_location_code2 : ""}}'
      }
      verticalAlign="center"
    />
    <Text
      id="text59"
      marginType="normal"
      value="Default location 3"
      verticalAlign="center"
    />
    <Text
      id="text58"
      disableMarkdown={true}
      marginType="normal"
      style={{ ordered: [] }}
      value={
        '{{draft.value.Sites != null && draft.value.Sites.length > 0 && draft.value.Sites[current_site_index.value].default_location3.length > 0 ? draft.value.Sites[current_site_index.value].default_location3 : "-"}} {{draft.value.Sites != null && draft.value.Sites.length > 0 ? draft.value.Sites[current_site_index.value].default_location_code3 : ""}}'
      }
      verticalAlign="center"
    />
  </View>
</Container>
