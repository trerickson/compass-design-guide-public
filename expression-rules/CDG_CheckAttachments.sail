/* Checks uploaded files against the limits held in constants; returns a list of plain messages, empty when all is well.
Call it from the upload field (fv!files) and again in the process that saves the files.
Inputs: names, extensions, sizes in bytes (three lists in the same order). */
if(
  a!isNullOrEmpty(ri!names),
  touniformstring({}),
  touniformstring(
    a!flatten(
      {
        if(
          length(ri!names) > cons!CDG_INT_SAMPLE_UPLOAD_MAX_FILES,
          "Choose up to " & cons!CDG_INT_SAMPLE_UPLOAD_MAX_FILES & " files.",
          {}
        ),
        a!forEach(
          items: ri!names,
          expression: {
            if(
              contains(cons!CDG_TXT_SAMPLE_UPLOAD_EXTENSIONS, lower(tostring(index(ri!extensions, fv!index, "")))),
              {},
              fv!item & " has a file type that is not allowed. Use " & upper(joinarray(cons!CDG_TXT_SAMPLE_UPLOAD_EXTENSIONS, ", ")) & "."
            ),
            if(
              a!defaultValue(index(ri!sizes, fv!index, 0), 0) > cons!CDG_INT_SAMPLE_UPLOAD_MAX_MB * 1048576,
              fv!item & " is larger than " & cons!CDG_INT_SAMPLE_UPLOAD_MAX_MB & " MB. Choose a smaller file.",
              {}
            )
          }
        )
      }
    )
  )
)
