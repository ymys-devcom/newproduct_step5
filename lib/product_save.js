console.log("Current State = " + current_state.value);
await save_draft_only.setValue(false);

if (current_state.value == "" || current_state.value == "Draft") {
  // if Draft - create/update record AND push to SAGE
  is_saving.setValue(true);
  if (draftID.value > 0) {
    console.log("Update Draft #" + draftID.value);
    query_draft_update.trigger();
  } else {
    console.log("Create Draft");
    query_draft_create.trigger();
  }
  // SAGE submit will be triggered on Success
  // product_post_to_sage.trigger();
  
} else if (current_state.value == "Sage") {
  is_saving.setValue(true);
  // if submitted to SAGE but not in DB yet - update draft (Web Admin part may be changed) and allow next flow for product create
  //pyr_product_create.trigger();
  query_draft_update.trigger();

} else if (current_state.value == "DB") {
  is_saving.setValue(true);
  // create tasks in a Clickup 
  clickup_create_task.trigger();
} else if (current_state.value == "ClickUp") {
  // Tasks already created in clickup - don't do anyhing.
  utils.showNotification({
    title: "Saving cancelled",
    description: "The product draft is already saved in the DB and SAGE with tasks created in the ClickUp. \nPlease use links in ClickuUp tasks to continue with product setup workflow.",
    notificationType: "info",
    duration: 3
  });
}