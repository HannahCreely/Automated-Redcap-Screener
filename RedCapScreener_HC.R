#!/usr/bin/Rscript
# saves this to RAmation in Hera
setwd("/Volumes/Hera/Projects/RAmation")

# Pulling in raw SPA redcap data
load('/Volumes/Hera/Projects/SPA/scripts/redcap/spa_redcap.RData')

yesterday <- read.csv("excludehc.csv")

pretty_print <- function(result_data , description) {
  if(nrow(result_data) == 0) { 
    cat("No new records for", description , "\n") 
  } else {
    cat("\n" , description , "\n\n```")
    print(knitr::kable(result_data, format = "pipe"))
    cat("```")
  }
}

# survey data
surveydata<-spa_redcap$data

if (!'pacman' %in% installed.packages()) install.packages('pacman')

pacman::p_load (dplyr, knitr)

today <- surveydata |> 
  select(record_id, total_exclusions, unifiedscreener_complete, recruit_interest) |>
  filter(record_id<10000, !is.na(recruit_interest))
# This is where the setdiff or anti_join 
report_enroll <- anti_join(today, yesterday)
#print before writing 
write.csv(today, file = "excludehc.csv")

last_change <- spa_redcap$logs$data |> group_by(record) |> summarise(updated_on=max(timestamp))
to_report <- last_change |> filter(updated_on > lubridate::today() - 2)
if(nrow(report_enroll)==0 & nrow(to_report)==0){
  print("No new SPA changes")
} else {
  pretty_print(report_enroll , description = "SPA Screener Changes")
  pretty_print(to_report, description = "Any SPA Redcap Changes")
  }


# /Volumes/Hera/Projects/RAmation/RedCapScreener_HC.R | /opt/ni_tools/slacktheme_bot/slack-msg ramation
