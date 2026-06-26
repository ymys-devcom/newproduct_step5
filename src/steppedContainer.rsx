<Container
  id="steppedContainer"
  currentViewKey="{{ self.viewKeys[0] }}"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  marginType="normal"
  padding="12px"
  showBody={true}
  showFooter={true}
  showHeader={true}
  style={{ ordered: [{ background: "canvas" }] }}
>
  <Header>
    <Steps
      id="steps2"
      events={[]}
      hidden="true"
      horizontalAlign="center"
      itemMode="static"
      marginType="normal"
      showStepNumbers={true}
      targetContainerId="steppedContainer"
      value="Submit"
    >
      <Option
        id="66604"
        hidden="{{draft.value.WAOnly}}"
        label="General Info (X3)"
        value="General"
      />
      <Option
        id="1b687"
        hidden="{{draft.value.WAOnly}}"
        label="Shipping (X3)"
        value="Shipping"
      />
      <Option
        id="de2bd"
        hidden="{{draft.value.WAOnly}}"
        label="Sites (X3)"
        value="Sites"
      />
      <Option
        id="7cec4"
        hidden={'{{draft.value.DistributionZone == "I"}}'}
        label="Web Admin"
        value="WebAdmin"
      />
      <Option
        id="9fa18"
        hidden={false}
        label="Review and Submit"
        value="Submit"
      />
    </Steps>
    <Tabs
      id="steps"
      alignment="center"
      itemMode="static"
      style={{ ordered: [{ pillBorderRadius: "16px" }] }}
      value="{{ self.values[4] }}"
    >
      <Option
        id="4220f"
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep1 == undefined || localStorage.values.isValidStep1 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" }}'
        }
        iconPosition="left"
        label="General Info (X3)"
        value="General"
      />
      <Option
        id="b62d7"
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep2 == undefined || localStorage.values.isValidStep2 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" }}'
        }
        iconPosition="left"
        label="Shipping (X3)"
        value="Shipping"
      />
      <Option
        id="f15f8"
        hidden="{{ draft.value.WAOnly == true }}"
        icon={
          '{{ localStorage.values.isValidStep3 == undefined || localStorage.values.isValidStep3 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" }}'
        }
        iconPosition="left"
        label="Sites (X3)"
        value="Sites"
      />
      <Option
        id="b215c"
        disabled={false}
        hidden={
          '{{draft.value.DistributionZone == "I" || draft.value.SAGEOnly == true }}'
        }
        icon={
          '{{ localStorage.values.isValidStep4 == undefined || localStorage.values.isValidStep4 == true ? "/icon:bold/interface-validation-check-circle-alternate" : "/icon:bold/interface-alert-warning-circle" }}'
        }
        iconPosition="left"
        label="Web Admin"
        value="WebAdmin"
      />
      <Option
        id="6b4e8"
        disabled={false}
        icon="bold/interface-geometric-circle-alternate"
        iconPosition="left"
        label="Review and Submit"
        value="Submit"
      />
      <Event
        id="707a4ea8"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: 'var appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c";\n\nswitch (steps.selectedIndex) {\n  case 0: \n    appID = "6abdc46c-1cdf-11ef-acc3-d7a0eda619af"; \n    break;\n  case 1: \n    appID = "7193db28-1cdf-11ef-84dd-039d8b6046e1"; \n    break;\n  case 2: \n    appID = "80bc7902-1cdf-11ef-84dd-8731e4e2d072"; \n    break;\n  case 3: \n    appID = "853d5618-1cdf-11ef-84dd-bf18abdfbc52"; \n    break;\n  default: \n    appID = "898d3968-1cdf-11ef-85f5-7bd7adeb242c"; \n    break;\n}\n\nutils.openApp(appID, {queryParams: {_embed: "true"}});',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Tabs>
  </Header>
  <View
    id="1a6bd"
    disabled={false}
    hidden={false}
    iconPosition="left"
    label="Review and Submit"
    tooltip="Review the product summary and submit to the database."
    viewKey="Step_4"
  >
    <Include src="./tabbedContainer.rsx" />
  </View>
  <Footer>
    <Button
      id="prevButton"
      disabled="{{is_saving.value}} "
      hidden=""
      iconBefore="bold/interface-arrows-left-alternate"
      marginType="normal"
      style={{
        ordered: [
          { background: "surfacePrimary" },
          { border: "surfaceSecondaryBorder" },
        ],
      }}
      text="Previous"
    >
      <Event
        id="cdf88941"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'const appID = (draft.value.DistributionZone == "I" || draft.value.SAGEOnly == true) ? "80bc7902-1cdf-11ef-84dd-8731e4e2d072" : "853d5618-1cdf-11ef-84dd-bf18abdfbc52";\nutils.openApp(appID, {queryParams: {_embed: "true"}});\n',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="prevButton2"
      disabled={
        '{{is_saving.value || (draft.value.State != undefined && draft.value.State != null && !(draft.value.State == "Draft" || (draft.value.State == "Sage" && (draft.value.DistributionZone == "P" && draft.value.SAGEOnly != true))))}}'
      }
      hidden=""
      iconBefore="bold/computer-storage-floppy-disk"
      marginType="normal"
      style={{
        ordered: [
          { background: "surfacePrimary" },
          { border: "surfaceSecondaryBorder" },
        ],
      }}
      text="Save Draft"
    >
      <Event
        id="4314733b"
        enabled=""
        event="click"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="draft_save"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="nextButton"
      disabled={
        '{{is_saving.value || (draft.value.State == "Sage" && (draft.value.DistributionZone == "I" || draft.value.SAGEOnly == true)) || draft.value.State == "ClickUp" || \n  (localStorage.values.isValidStep1 != undefined && localStorage.values.isValidStep1 == false) || \n  (localStorage.values.isValidStep2 != undefined && localStorage.values.isValidStep2 == false) || \n  (localStorage.values.isValidStep3 != undefined && localStorage.values.isValidStep3 == false) || \n  (localStorage.values.isValidStep4 != undefined && localStorage.values.isValidStep4 == false)}}'
      }
      iconAfter="bold/interface-validation-check-circle"
      marginType="normal"
      submitTargetId=""
      text="Submit"
    >
      <Event
        id="b2f7f597"
        enabled="{{ steppedContainer.currentViewIndex + 1 === steppedContainer.viewKeys.length }}"
        event="click"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="product_save"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="b3e4f7b1"
    event="change"
    method=""
    params={{ ordered: [] }}
    pluginId=""
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
</Container>
