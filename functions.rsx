<GlobalFunctions>
  <Folder id="Sites">
    <State
      id="current_site_index"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="{{ draft.value.Sites.length > 0 ? 0 : -1}}"
    />
    <State
      id="draft_sites"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="[]"
    />
  </Folder>
  <Folder id="ClickUp">
    <JavascriptQuery
      id="clickup_create_subtasks"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isMultiplayerEdited={false}
      notificationDuration={4.5}
      query={include("./lib/clickup_create_subtasks.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <RESTQuery
      id="clickup_get_lookups"
      cacheKeyTtl="86400"
      cookies={'[{"key":"","value":""}]'}
      enableCaching={true}
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      headers={'[{"key":"Content-Type","value":"application/json"}]'}
      importedQueryInputs={{
        ordered: [{ listID: "{{ retoolContext.configVars.listId }}" }],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="clickup_get_accessible_custom_fields"
      playgroundQueryUuid="79a17d9e-d6c3-4c09-9d86-a717e8265044"
      query="list/{{ listID }}/field"
      resourceDisplayName="ClickUp"
      resourceName="419ac9bd-6f62-4c8f-b9f2-cad94c308797"
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
    />
    <JavascriptQuery
      id="clickup_create_task"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      isMultiplayerEdited={false}
      notificationDuration={4.5}
      query={include("./lib/clickup_create_task.js", "string")}
      resourceName="JavascriptQuery"
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      workflowActionType={null}
      workflowBlockUuid={null}
      workflowRunId={null}
    />
    <State
      id="clickup_lookups_cache"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="{{ clickup_get_lookups.data}}"
    />
    <State
      id="clickup_manufacturer_id"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="clickup_product_type"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <RESTQuery
      id="query_clickup_task_create"
      body={
        '{\n  "name": "{{task_name}}",\n  "status": "to do",\n  "priority": 3,\n  "parent": {{parent_id}},\n  "markdown_description": "{{description}}",\n  "custom_fields": [\n    {\n      "id": "e5f85beb-e959-461a-90fd-c7971d69193b",\n      "value": {{manufacturer}}\n    },\n    {\n      "id": "3f0874a2-c093-48a0-b4a5-732730ec0977",\n      "value": {{product_type_id}}\n    },\n    {\n      "id": "44b7e50d-5e25-456d-8a9b-60918c38db2b",\n      "value": "{{item_code}}"\n    },\n    {\n      "id": "1109ceb7-4a86-4c2e-8cd9-c3c371a9c962",\n      "value": "{{py_number}}"\n    },\n    {\n      "id": "ccea44dd-3367-49ac-8a76-0df2a4a857ed",\n      "value": {{brand_code}}\n    },\n    {\n      "id": "9e0582ed-9039-484f-8471-ea4a9c804745",\n      "value": "{{cost}}"\n    },\n    {\n      "id": "71ba6c17-6677-4aad-ad4b-79a8a703ddda",\n      "value": {{eta}}\n    }\n  ]\n}'
      }
      bodyType="raw"
      errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
      headers={'[{"key":"Content-Type","value":"application/json"}]'}
      importedQueryInputs={{
        task_name: "[IGNORE - TEST] {{ clickup_task_name.value }}",
        brand_code: "{{ clickup_brand_code.value }}",
        cost: "{{ draft.value.PriceList }}",
        parent_id: "{{ clickup_task_id.value }}",
        product_type_id: "{{ clickup_product_type.value }}",
        manufacturer: "{{clickup_manufacturer.value}}",
        eta: "{{ draft.value.ETA != null ? new Date(draft.value.ETA).getTime() : null }}",
        listID: "{{ retoolContext.configVars.listId }}",
        item_code: "{{draft.value.ProductCode}}",
        description: "[IGNORE - TEST] {{clickup_description.value}}",
        py_number: "{{clickup_py_number.value }}",
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="clickup_create_task"
      playgroundQueryUuid="84fad265-c8ae-48cf-839b-c3eeed261e58"
      query="list/{{ listID }}/task"
      resourceDisplayName="ClickUp"
      resourceName="419ac9bd-6f62-4c8f-b9f2-cad94c308797"
      retoolVersion="3.33.7"
      runWhenModelUpdates={false}
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      transformer="// Query results are available as the `data` variable
return data"
      type="POST"
    >
      <Event
        id="f1c40024"
        event="success"
        method="run"
        params={{
          map: {
            src: 'if (query_clickup_task_create.error != null) {\n  console.log(query_clickup_task_create.error);  \n  utils.showNotification({title: "ClickUp Task Failed", description: "Failed to create a task in ClickUp. Reaason: " + query_clickup_task_create.error, notificationType: "error", duration: 10});\n  is_saving.setValue(false);\n\n} else if (query_clickup_task_create.data.error != null) {\n  console.log(query_clickup_task_create.data.error);  \n  utils.showNotification({title: "ClickUp Task Failed", description: "Failed to create a task in ClickUp. Reaason: " + query_clickup_task_create.data.error, notificationType: "error", duration: 10});\n  is_saving.setValue(false);\n  \n} else if (clickup_task_id.value == null) {\n  let taskID = query_clickup_task_create.data.id;\n  console.log("Task ID " + taskID);\n  if (taskID == null || taskID == undefined) {\n    utils.showNotification({title: "ClickUp Task Failed", description: "Could not create a task in the ClickUp. Please contact support for assitance.", notificationType: "warning", duration: 5} );\n    is_saving.setValue(false);\n    \n  } else {\n    clickup_task_id.setValue(taskID);\n\n    if (query_clickup_task_create.data.parent == null || query_clickup_task_create.data.parent == "") {\n      // parent task -> save a link in draft\n      clickup_task_url.setValue( query_clickup_task_create.data.url);\n      console.log(query_clickup_task_create.data.url);\n      draft.value.State = "ClickUp";\n      current_state.setValue("ClickUp");\n      \n      query_draft_state_update.trigger();\n    }\n    \n    clickup_create_subtasks.trigger();\n  }\n}',
          },
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="3f416569"
        event="failure"
        method="setValue"
        params={{ map: { value: "false" } }}
        pluginId="is_saving"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
    </RESTQuery>
    <State
      id="clickup_task_id"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="clickup_description"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="clickup_task_name"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="clickup_brand_code"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="clickup_py_number"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="clickup_task_url"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
    <State
      id="clickup_manufacturer"
      _persistedValueGetter={null}
      _persistedValueSetter={null}
      persistedValueKey=""
      persistValue={false}
      value="null"
    />
  </Folder>
  <Folder id="Lookups" />
  <SqlQueryUnified
    id="query_draft_create"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { InsuranceLiabilityCode: "{{ draft.value.InsuranceLiabilityCode }}" },
        {
          SupplierCasePackQuantity: "{{draft.value.SupplierCasePackQuantity}}",
        },
        { ProductStatus: "{{draft.value.ProductStatus}}" },
        { AccountingCode: "{{draft.value.AccountingCode}}" },
        { FreightPercent: "{{draft.value.FreightPercent}}" },
        { Priority: "{{draft.value.Priority}}" },
        { MSRP: "{{draft.value.MSRP}}" },
        { DLXLineNo: "{{draft.value.DLXLineNo}}" },
        { ParentID: "{{draft.value.ParentID}}" },
        { Width: "{{draft.value.Width}}" },
        { Length: "{{draft.value.Length}}" },
        { DLXPartUnit: "EA" },
        { Height: "{{draft.value.Height}}" },
        { PriceList: "{{draft.value.PriceList}}" },
        { Brand: "{{draft.value.Brand}}" },
        { ProductType: "{{draft.value.ProductType}}" },
        { IsHazmat: "{{draft.value.IsHazmat}}" },
        { ECCN: "{{draft.value.ECCN}}" },
        { SpecialOrderWeeks: "{{draft.value.SpecialOrderWeeks}}" },
        { FBAProduct: "{{draft.value.FBAProduct}}" },
        { CasePackUOM: "EA" },
        { ProductSubType: "{{draft.value.ProductSubType}}" },
        { MPN: "{{draft.value.MPN}}" },
        {
          SupplierInsuranceLiabilityCode:
            "{{draft.value.InsuranceLiabilityCode}}",
        },
        { ItemType: "{{draft.value.ItemType}}" },
        { IsImported: "{{draft.value.IsImported}}" },
        { DistributionZone: "{{draft.value.DistributionZone}}" },
        { DLXBarcode: "{{draft.value.DLXBarcode}}" },
        { AmazonOnly: "{{draft.value.AmazonOnly}}" },
        { Currency: "{{draft.value.Currency}}" },
        { PackStockConv: "{{draft.value.PackStockConv}}" },
        { ETA: "{{draft.value.ETA}}" },
        { IssuePack: "{{draft.value.IssuePack}}" },
        { CountryOfOrigin: "{{draft.value.CountryOfOrigin}}" },
        { Buyer: "{{draft.value.Buyer}}" },
        { AssemblyTime: "{{ draft.value.AssemblyTime }}" },
        { Caliber: "{{draft.value.Caliber}}" },
        { BrandCode: "{{draft.value.SoldOn}}" },
        { AVPrice: "{{draft.value.AVPrice}}" },
        { SupplierNumber: "{{draft.value.SupplierNumber}}" },
        { DimensionalUnit: "{{draft.value.DimensionalUnit}}" },
        { WAOnly: "{{draft.value.WAOnly}}" },
        { ItemModel: "{{draft.value.ItemModel}}" },
        { Description2: "{{draft.value.Description2}}" },
        { HTC: "{{draft.value.HTC}}" },
        { LandedCost: "{{draft.value.LandedCost}}" },
        { SAGEOnly: "{{draft.value.SAGEOnly}}" },
        { IsCouponAllowed: "{{draft.value.IsCouponAllowed}}" },
        { HazMatUN: "{{draft.value.HazMatUN}}" },
        { CustomsDutyRate: "{{draft.value.CustomsDutyRate}}" },
        { Weight: "{{draft.value.Weight}}" },
        { SellingPrice: "{{draft.value.SellingPrice}}" },
        { Condition: "{{draft.value.Condition}}" },
        { BarcodeX3: "{{draft.value.BarcodeX3}}" },
        { WeightUOM: "{{draft.value.WeightUOM}}" },
        { SalesChannels: "{{ draft.value.SalesChannels }}" },
        { ITAR: "{{draft.value.ITAR}}" },
        { ProductCode: "{{draft.value.ProductCode}}" },
        { Description: "{{draft.value.Description}}" },
        { ProductSites: "{{ JSON.stringify(draft.value.Sites) }}" },
        { Category: "{{draft.value.Category}}" },
        { CreatedBy: "{{ current_user.fullName }}" },
        { CanadaAdmissible: "{{draft.value.CanadaAdmissible}}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_draft_create"
    playgroundQueryUuid="743a1030-cfea-4430-be59-7c8f4cbc8f99"
    query={include("./lib/query_draft_create.sql", "string")}
    queryDisabled="{{ draftID.value > 0 }}"
    queryDisabledMessage="Cannot create a Draft with existing Draft ID ({{ draftID.value }})"
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  >
    <Event
      id="bd9046be"
      enabled="{{save_draft_only.value == false}}"
      event="success"
      method="trigger"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { onSuccess: null },
                { onFailure: null },
                { additionalScope: null },
              ],
            },
          },
        ],
      }}
      pluginId="product_post_to_sage"
      type="datasource"
      waitMs="100"
      waitType="debounce"
    />
    <Event
      id="1dee022b"
      enabled=""
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: 'if (query_draft_create.data  != null) {\n  const id = query_draft_create.data.product_draft_id[0];\n  \n  draftID.setValue(id);\n  \n  let d = draft.value;\n  d.ProductDraftID = id;\n  draft.setValue(d);\n  localStorage.setValue("draft", d);\n}\n\nif (save_draft_only.value == true) {\n  is_saving.setValue(false);\n}',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="ded2e4e1"
      event="success"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "success" },
                { description: "Product Draft has been saved." },
                { title: "Draft Saved" },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="7038b989"
      event="failure"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "error" },
                { title: "Submit Failed" },
                {
                  description:
                    "Saving a product draft failed. \nPlease check required fields and values and try again. \n\nAdditional details: \n{{ query_draft_create.error }}",
                },
                { duration: "10" },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="50502301"
      event="failure"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_saving"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_draft_update"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { InsuranceLiabilityCode: "{{draft.value.InsuranceLiabilityCode}}" },
        {
          SupplierCasePackQuantity: "{{draft.value.SupplierCasePackQuantity}}",
        },
        { ProductStatus: "{{draft.value.ProductStatus}}" },
        { AccountingCode: "{{draft.value.AccountingCode}}" },
        { FreightPercent: "{{draft.value.FreightPercent}}" },
        { Priority: "{{draft.value.Priority}}" },
        { MSRP: "{{draft.value.MSRP}}" },
        { DLXLineNo: "{{draft.value.DLXLineNo}}" },
        { ParentID: "{{draft.value.ParentID}}" },
        { Width: "{{draft.value.Width}}" },
        { Length: "{{draft.value.Length}}" },
        { DLXPartUnit: "EA" },
        { Height: "{{draft.value.Height}}" },
        { PriceList: "{{draft.value.PriceList}}" },
        { Brand: "{{draft.value.Brand}}" },
        { ProductType: "{{draft.value.ProductType}}" },
        { IsHazmat: "{{draft.value.IsHazmat}}" },
        { ECCN: "{{draft.value.ECCN}}" },
        { SpecialOrderWeeks: "{{draft.value.SpecialOrderWeeks}}" },
        { FBAProduct: "{{draft.value.FBAProduct}}" },
        { CasePackUOM: "EA" },
        { ProductSubType: "{{draft.value.ProductSubType}}" },
        { ChangedBy: "{{ current_user.fullName }}" },
        { MPN: "{{draft.value.MPN}}" },
        {
          SupplierInsuranceLiabilityCode:
            "{{draft.value.InsuranceLiabilityCode}}",
        },
        { ItemType: "{{draft.value.ItemType}}" },
        { ProductDraftID: "{{draft.value.ProductDraftID}}" },
        { IsImported: "{{draft.value.IsImported}}" },
        {
          ChangedDateTime: "{{ moment().utc().format('YYYY-MM-DD HH:mm:ss') }}",
        },
        { DistributionZone: "{{draft.value.DistributionZone}}" },
        { DLXBarcode: "{{draft.value.DLXBarcode}}" },
        { AmazonOnly: "{{draft.value.AmazonOnly}}" },
        { Currency: "{{draft.value.Currency}}" },
        { PackStockConv: "{{draft.value.PackStockConv}}" },
        { ETA: "{{draft.value.ETA}}" },
        { IssuePack: "{{draft.value.IssuePack}}" },
        { CountryOfOrigin: "{{draft.value.CountryOfOrigin}}" },
        { Buyer: "{{draft.value.Buyer}}" },
        { AssemblyTime: "{{ draft.value.AssemblyTime }}" },
        { Caliber: "{{draft.value.Caliber}}" },
        { BrandCode: "{{draft.value.SoldOn}}" },
        { AVPrice: "{{draft.value.AVPrice}}" },
        { SupplierNumber: "{{draft.value.SupplierNumber}}" },
        { DimensionalUnit: "{{draft.value.DimensionalUnit}}" },
        { WAOnly: "{{draft.value.WAOnly}}" },
        { ItemModel: "{{draft.value.ItemModel}}" },
        { Description2: "{{draft.value.Description2}}" },
        { HTC: "{{draft.value.HTC}}" },
        { LandedCost: "{{draft.value.LandedCost}}" },
        { SAGEOnly: "{{draft.value.SAGEOnly}}" },
        { IsCouponAllowed: "{{draft.value.IsCouponAllowed}}" },
        { HazMatUN: "{{draft.value.HazMatUN}}" },
        { CustomsDutyRate: "{{draft.value.CustomsDutyRate}}" },
        { Weight: "{{draft.value.Weight}}" },
        { SellingPrice: "{{draft.value.SellingPrice}}" },
        { Condition: "{{draft.value.Condition}}" },
        { BarcodeX3: "{{draft.value.BarcodeX3}}" },
        { WeightUOM: "{{draft.value.WeightUOM}}" },
        { SalesChannels: "{{ draft.value.SalesChannels }}" },
        { ITAR: "{{draft.value.ITAR}}" },
        { ProductCode: "{{draft.value.ProductCode}}" },
        { Description: "{{draft.value.Description}}" },
        { ProductSites: "{{ JSON.stringify(draft.value.Sites) }}" },
        { Category: "{{draft.value.Category}}" },
        { CanadaAdmissible: "{{draft.value.CanadaAdmissible}}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_draft_update"
    playgroundQueryUuid="27250d76-f91d-4f84-b8b8-286265843d82"
    query={include("./lib/query_draft_update.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  >
    <Event
      id="91d279c6"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: 'console.log("Current State = " + current_state.value);\n\nif (save_draft_only.value == false) {\n  if (current_state.value == "" || current_state.value == "Draft") {\n    // if Draft - create/update record AND push to SAGE\n    is_saving.setValue(true);\n    // SAGE submit will be triggered on Success\n    product_post_to_sage.trigger();\n    \n  } else if (current_state.value == "Sage" && draft.value.DistributionZone == "P") {\n    is_saving.setValue(true);\n    // if submitted to SAGE but not in DB yet - create a product\n    pyr_product_create.trigger();\n  }\n} else {\n  is_saving.setValue(false);\n}',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="906c9c1e"
      event="success"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "success" },
                { title: "Draft Saved" },
                { description: "Product Draft has been saved. " },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="392e8497"
      event="failure"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "error" },
                { title: "Submit Failed" },
                {
                  description:
                    "Saving a product draft failed. \nPlease check required fields and values and try again. \n\nAdditional details: \n{{ query_draft_create.error }}",
                },
                { duration: "10" },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="e44ff971"
      event="failure"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_saving"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <State
    id="draftID"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ draft.value.ProductDraftID != null ? draft.value.ProductDraftID : -1 }}"
  />
  <RESTQuery
    id="sage_post_product"
    body="<soapenv:Envelope>
<soapenv:Header/>
<soapenv:Body>
<wss:run>
<callContext>
    <codeLang>ENG</codeLang>
    <poolAlias>{{configPoolAlias}}</poolAlias>
</callContext>
<publicName>{{configPublicName}}</publicName>
<inputXml>
<![CDATA[{{PRODUCT_BODY}}]]>
</inputXml>
</wss:run>
</soapenv:Body>
</soapenv:Envelope>"
    bodyType="raw"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    headers={
      '[{"key":"soapAction","value":"#POST"},{"key":"Authorization","value":"Basic V1M6aHFyTHgyNDc="},{"key":"Content-Type","value":"application/xml"}]'
    }
    importedQueryInputs={{
      ordered: [
        { configPoolAlias: "{{retoolContext.configVars.poolAlias}}" },
        { configPublicName: "{{retoolContext.configVars.publicName}}" },
        { PRODUCT_BODY: "{{ product_post_body.value }}" },
      ],
    }}
    isImported={true}
    notificationDuration="10"
    playgroundQueryName="sage_post_product"
    playgroundQueryUuid="3f9ae157-55da-45e9-afd6-5cc844bd87ba"
    query="CAdxWebServiceXmlCC"
    resourceDisplayName="Sage X3"
    resourceName="998e6daa-1367-41a2-8faf-e9157300993a"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    type="POST"
  >
    <Event
      id="1c3576a7"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: 'console.log(sage_post_product.data.parsedXml);\n\nconst parser = new XMLParser();\nconst xml = parser.parse(sage_post_product.data.rawXml);\nconst returnobj = xml["soapenv:Envelope"]["soapenv:Body"]["wss:runResponse"].runReturn;\n\nconsole.log("Status: " + returnobj.status);\nvar errorMessages = "";\nif (returnobj !== undefined && returnobj.status == 0) {\n  if (returnobj.messages.message != undefined) {\n    errorMessages = returnobj.messages.message + "\\n";  \n  } else {\n    for (var m in returnobj.messages) {\n      errorMessages += returnobj.messages[m].message + "\\n";\n    }\n  }\n  console.log("Messages: " + errorMessages);\n  is_saving.setValue(false);\n  \n  utils.showNotification({ title: "SAGE export failed", description: "Export to SAGE X3 failed with the following messages: \\n" + errorMessages, notificationType: "error", duration: 10 });\n} else if (returnobj !== undefined && returnobj.status == 1) {\n  let d = draft.value;\n  d.State = "Sage";\n  draft.setValue(d);\n  await localStorage.setValue("draft", d);\n  \n  utils.showNotification({ title: "SAGE export succeded", description: "Export to SAGE X3 completed.", notificationType: "success", duration: 4 });\n  current_state.setValue("Sage");\n  await query_draft_state_update.trigger();\n  //utils.openApp("5e31d040-f0f1-11ee-9b9a-df41a952f1de/products");\n\n  if (draft.value.DistributionZone == "P" && draft.value.SAGEOnly != true ) {\n    // Create REAL products \n    pyr_product_create.trigger();\n  } else {\n    is_saving.setValue(false);\n    await localStorage.clear();\n    utils.openApp("5e31d040-f0f1-11ee-9b9a-df41a952f1de", {queryParams: {_embed: "true"}});\n  }\n  // Create Clickup tasks\n  //clickup_create_task.trigger();\n}\n\n',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="e2c15592"
      event="failure"
      method="run"
      params={{
        ordered: [
          {
            src: 'console.log(sage_post_product.data.error);\n\nconst parser = new XMLParser();\nif (sage_post_product.data.rawXml != undefined) {\n  const xml = parser.parse(sage_post_product.data.rawXml);\n  const returnobj = xml["soapenv:Envelope"]["soapenv:Body"]["wss:runResponse"].runReturn;\n  \n  console.log("Status: " + returnobj.status);\n}\n//Saving a product draft failed. \n//Please check required fields and values and try again. ',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="f4b59da7"
      event="failure"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_saving"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="05572a18"
      event="failure"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "error" },
                { title: "Post to SAGE Failed" },
                {
                  description:
                    "Post to SAGE failed: {{sage_post_product.error}}",
                },
                { duration: "10" },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
  <JavascriptQuery
    id="product_post_to_sage"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/product_post_to_sage.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="3c722232"
      enabled="false"
      event="success"
      method="showNotification"
      params={{
        map: {
          options: {
            notificationType: "success",
            title: "Product saved to SAGE",
            description: "Product saved to SAGE",
          },
        },
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="8023403b"
      event="failure"
      method="showNotification"
      params={{
        map: {
          options: {
            notificationType: "info",
            description:
              "Product was not saved to SAGE\n{{product_post_to_sage.error}}",
            title: "SAGE Error",
          },
        },
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
  </JavascriptQuery>
  <State
    id="product_post_body"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value={'""'}
  />
  <State
    id="current_state"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value={'{{ draft.value.State != null ? draft.value.State : "Draft" }}'}
  />
  <JavascriptQuery
    id="product_save"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/product_save.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <SqlQueryUnified
    id="query_draft_state_update"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { TaskURL: "{{clickup_task_url.value}}" },
        { State: "{{current_state.value}}" },
        { DraftID: "{{ draftID.value }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_state_update"
    playgroundQueryUuid="ee730128-9a46-42fe-b795-9bff5d8a4879"
    query={include("./lib/query_draft_state_update.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  />
  <State
    id="draft"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ localStorage.values.draft != undefined ? localStorage.values.draft : {} }}"
  />
  <State
    id="is_saving"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="false"
  />
  <State
    id="py_num"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{draft.value.PYCode}}"
  />
  <SqlQueryUnified
    id="pyr_product_create"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{ ordered: [{ DraftID: "{{draftID.value}}" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_pyr_create"
    playgroundQueryUuid="9f321a97-8b88-497b-8d90-ccad17e8abff"
    query={include("./lib/pyr_product_create.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.33.7"
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  >
    <Event
      id="b5f72066"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: 'console.log(pyr_product_create.data);\nconst pyr_code = pyr_product_create.data.vPYCode[0];\n  \nif (pyr_code == undefined || pyr_code == null) {\n  is_saving.setValue(false);\n  \n  utils.showNotification({ title: "PYR export failed", description: "Export to PYR DB failed.", notificationType: "error", duration: 10 });\n} else {\n\n  let d = draft.value;\n  d.State = "DB";\n  draft.setValue(d);\n  localStorage.setValue("draft", d);\n\n  current_state.setValue("DB");\n  query_draft_state_update.trigger();\n  utils.showNotification({ title: "PYR export succeded", description: "Export to PYR DB completed.", notificationType: "success", duration: 4 });\n  //utils.openApp("5e31d040-f0f1-11ee-9b9a-df41a952f1de/products");\n\n  py_num.setValue(pyr_code);\n  // Create Clickup tasks\n  clickup_create_task.trigger();\n}\n',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="416eed94"
      event="failure"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_saving"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="4712877f"
      event="failure"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "error" },
                {
                  description:
                    "PYR DB export failed \n with the following message: {{pyr_product_create.error}}",
                },
                { title: "PYR DB export failed " },
                { duration: "10" },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <State
    id="save_draft_only"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="false"
  />
  <JavascriptQuery
    id="draft_save"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/draft_save.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <JavascriptQuery
    id="show_post_to_sage"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/show_post_to_sage.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="75d163a6"
      enabled="false"
      event="success"
      method="showNotification"
      params={{
        map: {
          options: {
            notificationType: "success",
            title: "Product saved to SAGE",
            description: "Product saved to SAGE",
          },
        },
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="c5eebcf8"
      event="failure"
      method="showNotification"
      params={{
        map: {
          options: {
            notificationType: "info",
            description:
              "Product was not saved to SAGE\n{{product_post_to_sage.error}}",
            title: "SAGE Error",
          },
        },
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
  </JavascriptQuery>
  <State
    id="sage_xml"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value={'""'}
  />
  <RESTQuery
    id="sage_post_product_debug"
    body="<soapenv:Envelope>
<soapenv:Header/>
<soapenv:Body>
<wss:run>
<callContext>
    <codeLang>ENG</codeLang>
    <poolAlias>{{configPoolAlias}}</poolAlias>
</callContext>
<publicName>{{configPublicName}}</publicName>
<inputXml>
<![CDATA[{{PRODUCT_BODY}}]]>
</inputXml>
</wss:run>
</soapenv:Body>
</soapenv:Envelope>"
    bodyType="raw"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    headers={
      '[{"key":"soapAction","value":"#POST"},{"key":"Authorization","value":"Basic V1M6aHFyTHgyNDc="},{"key":"Content-Type","value":"application/xml"}]'
    }
    importedQueryInputs={{
      ordered: [
        { configPoolAlias: "{{retoolContext.configVars.poolAlias}}" },
        { configPublicName: "{{retoolContext.configVars.publicName}}" },
        { PRODUCT_BODY: "{{ product_post_body.value }}" },
      ],
    }}
    isImported={true}
    notificationDuration="10"
    playgroundQueryName="sage_post_product"
    playgroundQueryUuid="3f9ae157-55da-45e9-afd6-5cc844bd87ba"
    query="CAdxWebServiceXmlCC"
    resourceDisplayName="Sage X3"
    resourceName="998e6daa-1367-41a2-8faf-e9157300993a"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    type="POST"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="5a8ff5c3"
      event="success"
      method="run"
      params={{
        ordered: [
          {
            src: 'console.log(sage_post_product.data.parsedXml);\n\nconst parser = new XMLParser();\nconst xml = parser.parse(sage_post_product.data.rawXml);\nconst returnobj = xml["soapenv:Envelope"]["soapenv:Body"]["wss:runResponse"].runReturn;\n\nconsole.log("Status: " + returnobj.status);\nvar errorMessages = "";\nif (returnobj !== undefined && returnobj.status == 0) {\n  if (returnobj.messages.message != undefined) {\n    errorMessages = returnobj.messages.message + "\\n";  \n  } else {\n    for (var m in returnobj.messages) {\n      errorMessages += returnobj.messages[m].message + "\\n";\n    }\n  }\n  console.log("Messages: " + errorMessages);\n  is_saving.setValue(false);\n  \n  utils.showNotification({ title: "SAGE export failed", description: "Export to SAGE X3 failed with the following messages: \\n" + errorMessages, notificationType: "error", duration: 10 });\n} else if (returnobj !== undefined && returnobj.status == 1) {\n/*  let d = draft.value;\n  d.State = "Sage";\n  draft.setValue(d);\n  await localStorage.setValue("draft", d);\n  \n  utils.showNotification({ title: "SAGE export succeded", description: "Export to SAGE X3 completed.", notificationType: "success", duration: 4 });\n  current_state.setValue("Sage");\n  await query_draft_state_update.trigger();\n  //utils.openApp("5e31d040-f0f1-11ee-9b9a-df41a952f1de/products");\n\n  if (draft.value.DistributionZone == "P") {\n    // Create REAL products \n    pyr_product_create.trigger();\n  } else {\n    is_saving.setValue(false);\n    await localStorage.clear();\n    utils.openApp("5e31d040-f0f1-11ee-9b9a-df41a952f1de", {queryParams: {_embed: "true"}});\n  }\n  */\n  // Create Clickup tasks\n  //clickup_create_task.trigger();\n}\n\n',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="b7e5c2cd"
      event="failure"
      method="run"
      params={{
        ordered: [
          {
            src: 'console.log(sage_post_product.data.error);\n\nconst parser = new XMLParser();\nconst xml = parser.parse(sage_post_product.data.rawXml);\nconst returnobj = xml["soapenv:Envelope"]["soapenv:Body"]["wss:runResponse"].runReturn;\n\nconsole.log("Status: " + returnobj.status);\n\n//Saving a product draft failed. \n//Please check required fields and values and try again. ',
          },
        ],
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="bf97d118"
      event="failure"
      method="setValue"
      params={{ ordered: [{ value: "false" }] }}
      pluginId="is_saving"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
</GlobalFunctions>
