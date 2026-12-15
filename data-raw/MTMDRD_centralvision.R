## code to prepare dataset goes here

MTMDRD_centralvision20 <- read.table(
  header = TRUE,
  text = "
   StudyID S001 S002 S003 S004 S005 S006 S007 S008 S010 S011 S015 S017 S072
1   EX-01    2    3    2    3    2    2    2    4    2    1    0    1    0
2   EX-02    0    1    0    1    1    0    0    0    1    0    1    2    0
3   EX-03    0    0    0    0    0    0    0    0    0    0    0    0    0
4   EX-04    2    3    2    3    3    2    2    3    2    3    3    3    2
5   EX-05    2    3    2    3    3    3    2    3   NA   NA   NA   NA    2
6   EX-06    0    0    0    0    0    0    0    0    1    1    0    1    0
7   EX-07    3    3    0    0    0    1    0    2    2    2    2    2    0
8   EX-08    0    1    0    0    0    0    0    1    0    0    0    1    0
9   EX-09    3    3    2    3    2    1    0    4    3    2    1    1    1
10  EX-10    1    1    0    1    1    0    0    1    1    0    0    0    0
11  EX-11    2    1    0    1    1    0    0    1    2    1    0    1    0
12  EX-12    1    2    1    2    0    0    0    1    3    3    1    2    0
13  EX-13    2    3    1    3    1    1    0    2    3    3    3    3    1
14  EX-14    2    3    2    3    2    2    1    3    3    2    2    3    1
15  EX-15    0    1    0    1    1    0    0    0    2    0    0    0    0
16  EX-16    0    1    0    1    1    1    0    2    3    3    3    3    1
17  EX-17    2    2    1    2    2    1    2    2    4    3    1    2    0
18  EX-18    0    0    0    0    0    0    0    0    2    2    2    2    0
19  EX-19    2    2    1    1    2   NA    1    1    4    1    0    0    0
20  EX-20    1    1    1    1    1    1    1    2    1    1    0    2    0")

usethis::use_data(MTMDRD_centralvision20, overwrite = TRUE)
