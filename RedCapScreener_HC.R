#!/usr/bin/Rscript
# saves this to RAmation in Hera
setwd("/Volumes/Hera/Projects/RAmation")

# Pulling in raw SPA redcap data
load('/Volumes/Hera/Projects/SPA/scripts/redcap/spa_redcap.RData')

yesterday <- read.csv("excludehc.csv")

# survey data
surveydata<-spa_redcap$data

pacman::p_load (dplyr)

today <- surveydata |> 
  select(record_id, total_exclusions, unifiedscreener_complete, recruit_interest) |>
  filter(record_id<10000, !is.na(recruit_interest))
# This is where the setdiff or anti_join 
anti_join(today, yesterday) |> print(n=Inf)
#print before writing 
write.csv(today, file = "excludehc.csv")

# /Volumes/Hera/Projects/RAmation/RedCapScreener_HC.R | /opt/ni_tools/slacktheme_bot/slack-msg ramation
