/* ATTACHMENT UPLOAD. One upload field that says what it takes and checks it: types, number and size.
WHEN TO USE: inside any form that takes files.
INPUTS: attachments (a list of documents the form saves into), isRequired.
REPLACE WHEN COPYING: the CDG_ prefix, the limits (constants), the target folder. If the files belong to a record, use a document
record type as the target, so the files get the security of the record.
KNOWN TRAPS: a file is kept only when the form is submitted: with a form that stays open, pass the documents to the process
and submit them there. The limits are checked here for the person and must be checked again in the process. Folder
security decides who can open the files: set it before the first upload. */
a!fileUploadField(
  label: if(a!defaultValue(ri!isRequired, false()), "Attachments", "Attachments (optional)"),
  instructions: concat(
    upper(joinarray(cons!CDG_TXT_SAMPLE_UPLOAD_EXTENSIONS, ", ")),
    ". Up to ",
    cons!CDG_INT_SAMPLE_UPLOAD_MAX_FILES,
    " files, ",
    cons!CDG_INT_SAMPLE_UPLOAD_MAX_MB,
    " MB each."
  ),
  target: cons!CDG_FLD_SAMPLE_UPLOADS,
  maxSelections: cons!CDG_INT_SAMPLE_UPLOAD_MAX_FILES,
  required: a!defaultValue(ri!isRequired, false()),
  requiredMessage: "Add at least one file.",
  value: ri!attachments,
  saveInto: ri!attachments,
  validations: rule!CDG_CheckAttachments(names: fv!files.name, extensions: fv!files.extension, sizes: fv!files.size)
)
