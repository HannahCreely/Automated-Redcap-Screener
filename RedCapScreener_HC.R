print ("hello world")

# Pulling in raw SPA redcap data
load('/Volumes/Hera/Projects/SPA/scripts/redcap/spa_redcap.RData')

# survey data
surveydata<-spa_redcap$data

library (dplyr)

x <- surveydata |> 
  select(record_id, total_exclusions) |>
  filter(record_id<10000, !is.na(total_exclusions))
