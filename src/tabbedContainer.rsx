<Container
  id="tabbedContainer"
  _direction="vertical"
  _flexWrap={true}
  _gap="16px"
  _justify="space-between"
  _type="stack"
  currentViewKey="{{ self.viewKeys[0] }}"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  marginType="normal"
  padding="12px"
  showBody={true}
  showHeader="true"
  style={{
    ordered: [{ background: "canvas" }, { headerBackground: "surfacePrimary" }],
  }}
>
  <Header>
    <Text
      id="text13"
      marginType="normal"
      value="#### **Please review Product details and Submit**"
      verticalAlign="center"
    />
    <Button
      id="buttonPrint2"
      hidden={
        '{{current_user.groups.includes( g =>  ["admin", "editor"].includes(g.name)) && !(["john.badzinski@pyramydair.com", "ivand@devcom.com", "pyramydair@devcom.com", "eric.braverman@pyramydair.com"].includes(current_user.email))}}'
      }
      iconBefore="bold/programming-script-code"
      marginType="normal"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="SAGE XML"
    >
      <Event
        id="83ec677e"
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
        pluginId="show_post_to_sage"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="buttonPrint"
      iconBefore="bold/computer-printer"
      marginType="normal"
      style={{ ordered: [] }}
      styleVariant="outline"
      submitTargetId=""
      text="Print"
    >
      <Event
        id="88bd6e49"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: '//  const page = utils.serializePage();\n//  console.log("page: \\n" + page.toString());\n//  utils.downloadFile(page, "print.pdf", "pdf");\n//  console.log("print");\nutils.downloadPage(\n  "Draft", \n     { componentsToInclude : ["tabbedContainer"], componentsToExclude :  ["buttonPrint"] ,\n         scale: 1,  fullscreen: true\n     }\n)',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <View id="22cc3" viewKey="SAGE X3">
    <Container
      id="container8"
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden="{{draft.value.WAOnly}}"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle14"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="81129" viewKey="View 1">
        <Include src="./container3.rsx" />
        <Include src="./container1.rsx" />
      </View>
    </Container>
    <Container
      id="container9"
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle15"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="81129" viewKey="View 1">
        <Include src="./container4.rsx" />
        <Spacer
          id="spacer4"
          hidden="{{ !containerWA.hidden }}"
          marginType="normal"
        />
        <Include src="./containerWA.rsx" />
      </View>
    </Container>
  </View>
</Container>
