## =========================================================
## 05_fix_vermis_hemi.R
## Remap the legacy "vermis" hemisphere value to "midline"
## =========================================================

## The cerebellar atlases were built with a ggseg.extra version that wrote
## "vermis" into core$hemi. ggseg.formats accepts only left/right/midline/NA,
## and plotting filters and facets on hemi, so the eight vermis regions were
## dropped from every figure without warning. Current ggseg.extra already
## returns "midline", so a full rebuild is the preferred fix; this script
## migrates the shipped data in place for the time being.

library(usethis)
library(ggseg.formats)

e <- new.env()
load("R/sysdata.rda", envir = e)

for (n in ls(e, all.names = TRUE)) {
  assign(n, get(n, envir = e))
}

remap_hemi <- function(atlas) {
  atlas$core$hemi[atlas$core$hemi == "vermis"] <- "midline"
  assert_ggseg_atlas(atlas)
  atlas
}

.aal1_cer <- remap_hemi(.aal1_cer)
.aal2_cer <- remap_hemi(.aal2_cer)
.aal3_cer <- remap_hemi(.aal3_cer)

for (n in c(
  ".aal1_cor", ".aal1_bg", ".aal1_cer",
  ".aal2_cor", ".aal2_bg", ".aal2_cer",
  ".aal3_cor", ".aal3_bg", ".aal3_cer"
)) {
  assert_ggseg_atlas(get(n))
}

usethis::use_data(

  .aal1_cor,
  .aal1_bg,
  .aal1_cer,

  .aal2_cor,
  .aal2_bg,
  .aal2_cer,

  .aal3_cor,
  .aal3_bg,
  .aal3_cer,

  .colin_inflated_meshes,
  .colin_pial_meshes,

  internal = TRUE,
  overwrite = TRUE,
  compress = "xz"
)
