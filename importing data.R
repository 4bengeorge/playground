##### Week 5 script (no video)
############################################
############################################
# Importing Data
############################################
############################################


###########################################################
## Part One: Importing Data 
###########################################################

# Setting our working directory (computer folder) to work from. 

# Step 1: Create a new folder on your computer to work from. This should
# be a folder that is easy to find and have a logical name

# Step 2: SET the Working Directory in you R Session, go to 
# "Session" at the top of your screen >> 
# "Set Working Directory" >> "Choose Directory" >> 
# then find the new folder you have created 

#use getwd() to check R is looking at the correct file
getwd()

# There are numerous ways to get data into R. 

############################
# Download Data
############################

# Step 1: Download ALL the NBA datasets from MyBeckett or Microsoft Teams

# Step 2: Move ALL the data files into your new folder (working directory)

# Step 3: You can now read the dataset using read_csv()

read_csv("[Your File Name Here].csv")

# Step 4: Remember to use it, you need to assign it. Create a data object from the dataset. 
library(readr)
NBA_Season_Data_1_ <- read_csv("NBA_Season_Data (1).csv")
View(NBA_Season_Data_1_)

library(ggplot2)
#Top 10 teams means in ppg, wins, losses
slugTeam10 <- filter(NBA_Season_Data, ptsPerGameTeam >=113, pctWinTeam <= 0.5)
summarise(slugTeam10, ptsPerGameTeam = mean(ptsPerGameTeam))
summarise(slugTeam10, winsTeam = mean(winsTeam))
summarise(slugTeam10, lossesTeam = mean(lossesTeam))
summarise(NBA_Season_Data_1_, ptsPerGameTeam = mean(ptsPerGameTeam))
ggplot(data = slugTeam10) + 
  geom_point(mapping = aes(x = slugTeam, y = ptsPerGameTeam))

ggplot(data = slugTeam10) +
  geom_col(mapping = aes(x = slugTeam, y = pctWinTeam))



#Bottom 10 teams means in ppg, wins, losses
slugTeam11 <- filter(NBA_Season_Data, ptsPerGameTeam <=96.1)
summarise(slugTeam11, ptsPerGameTeam = mean(ptsPerGameTeam))
summarise(slugTeam11, winsTeam = mean(winsTeam))
summarise(slugTeam11, lossesTeam = mean(lossesTeam))

ggplot(data = slugTeam11) + 
  geom_point(mapping = aes(x = slugTeam, y = ptsPerGameTeam))

cor(slugTeam10$ptsPerGameTeam, slugTeam10$pctWinTeam)
library(ggplot2)
ggplot(slugTeam10) +
  aes (x = ptsPerGameTeam, y = pctWinTeam) +
  geom_point(colour ="#0c4c8a") +
  theme_minimal()

test <- cor.test (slugTeam10$ptsPerGameTeam, slugTeam10$pctWinTeam)
test
