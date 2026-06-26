<ModalFrame
  id="modalXML"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="0"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
  size="large"
>
  <Header>
    <Text id="modalTitle2" value="### SAGE XML" verticalAlign="center" />
    <Button
      id="modalCloseButton2"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="989324c0"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalXML"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <TextArea
      id="textArea1"
      disabled=""
      label=""
      labelPosition="top"
      maxLines=""
      minLines="30"
      placeholder="Enter value"
      readOnly="true"
      value="{{sage_xml.value}}"
    />
  </Body>
  <Footer>
    <Button id="button2" style={{ ordered: [] }} text="Copy">
      <Event
        id="f911616b"
        event="click"
        method="copyToClipboard"
        params={{ ordered: [{ value: "{{sage_xml.value}}" }] }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button1"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Close"
    >
      <Event
        id="184abd14"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalXML"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
