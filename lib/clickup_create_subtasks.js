var err = false;
var baseUrl = "https://pyr-db01.pyramydair.com";

if (retoolContext.environment == "UAT") {
  baseUrl = "https://uatpyr-db01.pyrworkshop.com";
}
   

if (clickup_task_id.value != null) {
  
  // Copy
  clickup_task_name.setValue("Copy - " + draft.value.Description);
  clickup_description.setValue("[WebAdmin](" + baseUrl + "/kruto/nug.php?id=" + py_num.value + ")");
  //clickup_description.setValue("https://pyr-db01.pyramydair.com/kruto/nug.php?id=" + py_num.value);  
  
  await query_clickup_task_create.trigger();
  err = err || query_clickup_task_create.error != null;
  // Photo
  clickup_task_name.setValue("Photo - " + draft.value.Description);
  clickup_description.setValue("[WebAdmin](" + baseUrl + "/kruto/zm.php?id=" + py_num.value + ")");
  //clickup_description.setValue("https://pyr-db01.pyramydair.com/kruto/zm.php?id=" + py_num.value);

  await query_clickup_task_create.trigger();
  err = err || query_clickup_task_create.error != null;

  // Activation
  clickup_task_name.setValue("Activation - " + draft.value.Description);
  clickup_description.setValue("[WebAdmin](" + baseUrl + "/kruto/nug.php?id=" + py_num.value + ")");
  //clickup_description.setValue("https://pyr-db01.pyramydair.com/kruto/nug.php?id=" + py_num.value);
  
  await query_clickup_task_create.trigger();
  err = err || query_clickup_task_create.error != null;

}

if (!err) {
  utils.showNotification({title: "ClickUp Task created", description: "Task with sub-tasks are created in the ClickUp.", notificationType: "success", duration: 5} );
  // update draft status
  current_state.setValue("ClickUp");
  await query_draft_state_update.trigger();
  is_saving.setValue(false);
  await localStorage.clear();
  utils.openApp("5e31d040-f0f1-11ee-9b9a-df41a952f1de", {queryParams: {_embed: "true"}});
}
/* do not clean here - the trigger on Success will run again
// values cleanup
clickup_task_id.setValue(null);
clickup_manufacturer.setValue(null);
clickup_product_type.setValue(null);
clickup_task_name.setValue(null);
clickup_description.setValue(null);
*/