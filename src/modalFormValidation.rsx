<ModalFrame
  id="modalFormValidation"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text
      id="modalTitle1"
      marginType="normal"
      value="### Incomplete Form"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton1"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      marginType="normal"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="3888d7b5"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalFormValidation"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="text9"
      marginType="normal"
      value="**The form has missing required fields or validations not passed.**

Please close this dialog and complete the Form with all required fields filled in and validations passed. Then proceed to the next step."
      verticalAlign="center"
    />
  </Body>
  <Footer>
    <ButtonGroup2 id="buttonGroup1" alignment="center" overflowPosition={2}>
      <ButtonGroup2-Button
        id="d5e7e"
        styleVariant="solid"
        text="Close and Continue editing"
      >
        <Event
          id="870401d0"
          event="click"
          method="hide"
          params={{ ordered: [] }}
          pluginId="modalFormValidation"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
      <ButtonGroup2-Button
        id="fff8a"
        styleVariant="outline"
        text="Continue anyway"
      >
        <Event
          id="0048fe87"
          event="click"
          method="showNextVisibleView"
          params={{ ordered: [] }}
          pluginId="steppedContainer"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
        <Event
          id="bd1110b3"
          event="click"
          method="hide"
          params={{ ordered: [] }}
          pluginId="modalFormValidation"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ButtonGroup2-Button>
    </ButtonGroup2>
  </Footer>
</ModalFrame>
