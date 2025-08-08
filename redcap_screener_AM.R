setwd('/Volumes/Hera/Projects/RAmation') #setwd each time you make a new script bc this is where it's going to live! <3
library(dplyr) #LOADING LIBRARY

#PULLING IN RAW SPA REDCAP DATA!!
load('/Volumes/Hera/Projects/SPA/scripts/redcap/spa_redcap.RData')
yesterday <- read.csv('exclusions_am.csv')

#making a new variable and assigning it 
surveydata <- spa_redcap$data
names(surveydata)

#PIPING OUT WHAT WE WANT LOL, + trying to look for what we want without going to Redcap lol 
names(surveydata) |> grep(pattern="asr", value = T)

#unique() means ?
#find new dataframe that is enroll ID and total exclusions
#The select function is from the dplyr library
# ! means NOT, is.na is a function that tells you if there is a NA somewhere


today <- surveydata|> select(record_id, total_exclusions) |>
  filter(record_id < 10000, !is.na(total_exclusions))

#HAVE TO SAVE NOW? -- saving the dataframe to your working directory 
write.csv(x, file="exclusions_am.csv")

#LOOKING AT THE DIFFERENCES BETWEEN YESTERDAY, TODAY, TOMORROW (or wtv) 
anti_join() #combines two data frames and shows the difference 
setdiff() #difference between two things