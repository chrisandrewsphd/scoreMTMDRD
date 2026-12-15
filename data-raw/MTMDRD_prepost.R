## code to prepare dataset goes here

MTMDRD_prepost <- read.csv(
  text = "
study_id,S001,S003,S006,S007,S008
A1-pre,0,1,0,2,0
A1-post,0,0,0,1,1
A2-pre,3,2,3,3,5
A2-post,2,0,0,1,5
A3-pre,0,0,0,0,1
A3-post,0,0,0,0,1")


usethis::use_data(MTMDRD_prepost, overwrite = TRUE)
