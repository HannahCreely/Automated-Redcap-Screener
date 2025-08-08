# saves this to RAmation in Hera
setwd("/Volumes/Hera/Projects/RAmation")

print ("hello world")

# Pulling in raw SPA redcap data
load('/Volumes/Hera/Projects/SPA/scripts/redcap/spa_redcap.RData')

yesterday <- read.csv("excludehc.csv")

# survey data
surveydata<-spa_redcap$data

library (dplyr)

today <- surveydata |> 
  select(record_id, total_exclusions) |>
  filter(record_id<10000, !is.na(total_exclusions))
# This is where the setdiff or anti_join 
write.csv(today, file = "excludehc.csv")

