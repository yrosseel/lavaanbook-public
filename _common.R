# Shared setup, sourced from the hidden setup chunk of every chapter.
suppressPackageStartupMessages(library(lavaan))

# All figures are drawn with tinyplot (a lightweight extension of base
# graphics); the "clean" theme is set once here so that chapter code can
# call tinyplot() without theme arguments.
suppressPackageStartupMessages(library(tinyplot))
tinytheme("clean")

# lavaan version as "0.Y-y", with the commit number (if any) stripped:
# "0.7-2.3198" -> "0.7-2". Use `r lav_version` for inline references.
lav_version_full <- utils::packageDescription("lavaan", fields = "Version")
lav_version <- sub("^([0-9]+\\.[0-9]+-[0-9]+).*$", "\\1", lav_version_full)

# Strip the commit number from all rendered chunk output (summary() headers
# and the like), so the book shows the same version on every build machine.
if (!identical(lav_version_full, lav_version)) {
  local({
    shorten <- function(hook_name) {
      old_hook <- knitr::knit_hooks$get(hook_name)
      new_hook <- function(x, options) {
        old_hook(gsub(lav_version_full, lav_version, x, fixed = TRUE), options)
      }
      knitr::knit_hooks$set(stats::setNames(list(new_hook), hook_name))
    }
    shorten("output")
    shorten("message")
    shorten("warning")
  })
}

# Drop blank lines at the start of chunk output. Some print methods (the
# anova-style table of lavTestLRT(), for one) begin with an empty line,
# which looks fine at the console but adds to the vertical space that the
# book already puts between input and output.
local({
  old_hook <- knitr::knit_hooks$get("output")
  knitr::knit_hooks$set(output = function(x, options) {
    old_hook(sub("^(\\s*\\n)+", "", x), options)
  })
})
