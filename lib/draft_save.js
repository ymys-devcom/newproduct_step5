console.log("Current State = " + current_state.value);
await save_draft_only.setValue(true);

if (current_state.value == "" || current_state.value == "Draft" || current_state.value == "Sage") {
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
  
}