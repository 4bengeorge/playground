library(readr)
#TIDY VERSE MUST BE READ FOR SELECT TO WORK AND OTHER FUNCTIONS LIKE PIPE %%
library(tidyverse)
NBA_Season_Data_1_ <- read_csv("NBA_Season_Data (1).csv")
View(NBA_Season_Data_1_)

Mydata4 <- NBA_Season_Data_1_

select(Mydata4, slugSeason, pctWinTeam, nameTeam, winsTeam, lossesTeam, ptsPerGameTeam, ptsPerGameOpponentTeam)
reduced_columns <- select(Mydata4, slugSeason, pctWinTeam, nameTeam, winsTeam, lossesTeam, ptsPerGameTeam, ptsPerGameOpponentTeam)

Mydata4 %>%   
  select(teamName, yearSeasonLast, winsTeam, pctWinTeam) %>%   
  filter(yearSeasonLast == "2021") %>%   
  mutate(NBA_comb = (winsTeam + pctWinTeam)/2) %>%   
  group_by(teamName) %>%   summarise(mwinsTeam = mean(winsTeam),
                                     mpctWinsTeam = mean(pctWinTeam),
                                     mcomb = mean(NBA_comb),
                                     n = n()) %>%   ggplot() + geom_col(aes(teamName, mcomb, fill = teamName), 
                                                                        colour = "black")

### Best 10 teams
library(tidyverse)
slugTeam10 <-filter(reduced_columns, pctWinTeam >=0.7) slugTeam %>%   
  select(teamName, yearSeasonLast, winsTeam, pctWinTeam) %>%   
  filter(yearSeasonLast == "2016") %>%   
  mutate(NBA_comb = (winsTeam + pctWinTeam)/2) %>%   
  group_by(teamName) %>%   summarise(mwinsTeam = mean(winsTeam),             
                                     mpctWinsTeam = mean(pctWinTeam),                                    
                                     mcomb = mean(NBA_comb),               
                                     n = n()) %>%   
  ggplot() + geom_col(aes(teamName,mcomb, fill = teamName), colour = "black")

### Worst ten teams
slugTeam <-filter(Mydata4, lossesTeam >=65) slugTeam %>%   
  select(teamName, yearSeasonLast, lossesTeam) %>%   
  filter(yearSeasonLast == "2016") %>%   
  mutate(NBA_comb = (lossesTeam)/1) %>%   
  group_by(teamName) %>%   
  summarise(mlossesTeam = mean(lossesTeam),             
            mcomb = mean(NBA_comb),               
            n = n()) %>%                           
  ggplot() + geom_col(aes(teamName,mcomb, fill = teamName), colour = "black")
