# Chris Andrews
# 2024-03-27: original
# 2026-11-16: expanded comments, updated for mirt 1.48
# 2026-12-14: modified for scoreMTMDRD
#
# Code to include `mirt_models`, the list of deidentified model objects,
# in the package
#
# This code is meant to be run from the
#   scoreMTMDRD
# project directory.
#
# The list of deidentified model objects was created in buildMTMDRDobjects
# and copied to data-raw
#
# They is stored in data_raw and .Rbuildignore'd
# as they (.R and .RData) should not be included in the package
# only the sysdata.rds that is created here

library(mirt)
sI <- sessionInfo()
current_mirt_version <- sI$otherPkgs[["mirt"]]$Version
# 1.48 as of 2026-11-16

load("./data-raw/MTMDRD_deid_list.RData")
# loads another sI, the session info when these models were built.

if (!isTRUE(current_mirt_version == sI$otherPkgs[["mirt"]]$Version)) {
  stop("mirt version mismatch")
}

# If not, you'll need to go through the refit process to create it
# See the 'buildMTMDRDobjects' project.
# In particular and in order:
#   'refit.R',
#   'deid.R',
#   'compare objects.R', and
#   'compare thetas.R'.
#

# list of item names in each domain
lst_itemnames <- sapply(
  lst_models_deid,
  FUN = function(x) colnames(x@Data$data),
  USE.NAMES = TRUE, simplify = FALSE)

# item collapse vector/list?
dat_collapse <- read.csv(
  text =
"item,x0,x1,x2,x3,x4,x5
S001,0,1,2,3,3,4
S002,0,1,2,3,4,5
S003,0,1,2,3,3,4
S004,0,1,2,3,3,4
S005,0,1,2,3,4,5
S006,0,1,2,3,3,4
S007,0,1,2,2,2,3
S008,0,1,2,3,4,5
S009,0,1,2,3,3,4
S010,0,1,2,3,4,5
S011,0,1,2,3,3,4
S012,0,1,2,3,3,4
S013,0,1,2,3,3,4
S014,0,1,2,3,3,4
S015,0,1,2,3,3,4
S016,0,1,2,3,3,4
S017,0,1,2,3,3,4
S018,0,1,2,3,3,4
S019,0,1,2,2,2,3
S020,0,1,2,3,3,4
S021,0,1,2,3,3,4
S022,0,1,2,2,2,3
S023,0,1,2,3,4,5
S024,0,1,2,3,3,4
S025,0,1,2,3,3,4
S026,0,1,2,3,4,5
S027,0,1,2,3,3,4
S028,0,1,2,2,2,3
S029,0,1,2,3,3,4
S030,0,1,2,3,3,4
S031,0,1,2,3,3,4
S032,0,1,2,3,3,4
S033,0,1,2,3,3,4
S034,0,1,2,2,2,3
S035,0,1,2,3,3,4
S036,0,1,2,3,3,4
S037,0,1,2,3,3,4
S038,0,1,2,2,2,3
S039,0,1,2,3,3,4
S040,0,1,2,3,3,4
S041,0,1,2,2,2,3
S042,0,1,2,3,3,4
S043,0,1,2,3,3,4
S044,0,1,2,3,3,4
S045,0,1,2,3,3,4
S046,0,1,2,3,3,4
S047,0,1,2,3,3,4
S048,0,1,2,2,2,3
S049,0,1,2,3,3,4
S050,0,1,2,2,2,3
S051,0,1,2,2,2,3
S052,0,1,2,2,2,3
S053,0,1,2,3,3,4
S054,0,1,2,3,3,4
S055,0,1,2,3,3,4
S056,0,1,2,2,2,3
S057,0,1,2,3,3,4
S058,0,1,2,2,2,3
S059,0,1,2,2,2,3
S060,0,1,2,2,2,3
S061,0,1,2,3,3,4
S062,0,1,2,3,3,4
S063,0,1,2,3,4,5
S064,0,1,2,2,2,3
S065,0,1,2,3,3,4
S066,0,1,2,3,4,5
S067,0,1,2,3,3,4
S068,0,1,2,2,2,3
S069,0,1,2,3,3,4
S070,0,1,2,2,2,3
S071,0,1,2,2,2,3
S072,0,1,2,2,2,3
S073,0,1,2,3,3,4
S074,0,1,2,3,3,4
S075,0,1,2,3,3,4
S076,0,1,2,3,3,4
S077,0,1,2,2,2,3
S078,0,1,2,3,3,4
S079,0,1,2,3,4,5
S080,0,1,2,3,3,4
S081,0,1,2,3,3,4
S082,0,1,2,3,4,5
S083,0,1,2,3,3,4
S084,0,1,2,3,3,4
S085,0,1,2,3,3,4
S086,0,1,2,3,3,4
S087,0,1,2,3,3,4
S088,0,1,2,3,3,4
S089,0,1,2,3,3,4
S090,0,1,2,3,3,4
S091,0,1,2,3,3,4
S092,0,1,2,3,3,4
S093,0,1,2,3,4,5
S094,0,1,2,3,4,5
S095,0,1,2,3,4,5
S096,0,1,2,3,4,5
S097,0,1,2,3,4,5
S098,0,1,2,3,4,5
S099,0,1,2,3,4,5
S100,0,1,2,3,4,5
S101,0,1,2,3,4,5
S102,0,1,2,3,4,5
S103,0,1,2,3,4,5
S104,0,1,2,3,3,4
S105,0,1,2,3,4,5
S106,0,0,1,2,3,4
S107,0,0,0,1,2,3
S108,0,1,2,3,3,4
S109,0,1,2,3,3,4
S110,0,1,2,2,2,3
S111,0,1,1,1,1,2
S112,0,1,2,2,2,3
S113,0,1,2,2,2,3
S114,0,1,2,2,2,3
S115,0,1,2,3,4,5
S116,0,1,2,3,3,4
S117,0,1,2,3,4,5
S118,0,1,2,3,4,5
S119,0,1,2,3,4,5
S120,0,1,2,3,4,5
S121,0,1,2,3,4,5
S122,0,1,2,3,4,5
S123,0,1,2,3,4,5
S124,0,1,2,3,4,5
S125,0,1,2,3,4,5
S126,0,1,2,3,4,5
S127,0,0,1,2,3,4
S128,0,1,2,3,4,5
S129,0,1,2,3,4,5
S130,0,1,2,3,4,5
S131,0,1,2,3,3,4
S132,0,0,0,1,2,3
S133,0,0,1,2,3,4
S134,0,0,0,1,2,3
S135,0,0,0,1,2,3
S136,0,0,1,2,3,4
S137,0,1,2,3,3,4
S138,0,1,2,3,4,5
S139,0,1,2,3,3,4
S140,0,1,2,2,2,3
S141,0,1,2,3,3,4
S142,0,1,2,3,4,5
S143,0,1,2,3,4,5
S144,0,1,2,3,4,5
S145,0,1,2,3,4,5
")

mat_collapse <- as.matrix(dat_collapse[, -1])
row.names(mat_collapse) <- dat_collapse[, 1]
lst_collapse <- apply(mat_collapse, 1, function(x) x, simplify = FALSE)



# This command creates the new sysdata.rda object for the scoreMVAQ package
# However, this throws an error as sysdata.rda already exists.
# Need to force overwrite
# I've commented this code out so that you have to think about it
# before actually overwriting the previous sysdata.rda

usethis::use_data(
  lst_models_deid,
  lst_itemnames,
  lst_collapse,
  overwrite = FALSE,
  # overwrite = TRUE,
  internal = TRUE)



# Now, consider updating the version number
# Option 1: use_version()
# this will try to git commit as well
# answer 'yes' to the 'proceed anyway' question
# answer 'no' to the 'commit' question
# you can commit after the build below
# usethis::use_version("minor") # changes description file
#
# Option 2: edit the DESCRIPTION file directly
# I recommend AGAINST  usethis::use_description()
# Rather than updating, it overwrites the current DESCRIPITION file
#
# Currently I manually open the DESCRIPTION file and edit the version
# I have made the version 0.1.48, somewhat matching mirt 1.48
# This will cause problems if there are other, non-mirt-related updates

#### Edit DESCRIPTION now #####

# Add an entry to NEWS.md, such as
# # scoreMTMDRD 0.1.48
#
# * updated objects to mirt 1.48
#
# It isn't clear to me, but I think  usethis::use_news_md()
# overwrites what is there. Don't do it.
# Edit by hand.

# Update the documentation
devtools::document()

# and then build the package with the new mirt objects.
devtools::check()

# Commit

# Push

# Create a git tag in the terminal, e.g.,
# git tag -a v1.48 -m "Release 0.1.48: updated mirt model objects"
# Push the tag to github from the terminal, e.g.,
# git push origin v1.48


