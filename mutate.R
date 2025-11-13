### Data Manipulation using dplyr package

#load library
library(tidyverse)

#assign mpg to the dataset
mydata <- mpg

#select() reduces column (variables)
### the easiest manipulation tool
# select([data], [var1], [var2],[var...n])

#create an object of only manufacturer, model, city mpg and highway mpg
# select ()

names(mydata)
glimpse(mydata)

select(mydata, manufacturer, model, cty, hwy)
mydata

# remember to assign to save
reduced_columns <- select(mydata, manufacturer, model, cty, hwy)

glimpse(reduced_columns)


#########
# filter () reduce rows (observations)
# to use, we need to understand logical operators
# == is equals to
# & = and, | = or, ! = not

#filter the mpg data set by only audi cars
filter(mydata, manufacturer == "audi")

#also keep dodge cars
filter(mydata, manufacturer == "audi" | manufacturer == "dodge")

#remember to assign to use
reduced_rows <- filter(mydata, manufacturer == "audi" | manufacturer == "dodge")

#also ask to filter everything 'not' equal to audi
not_audi <- filter(mydata, manufacturer != "audi")

# lets filter based on the best highway mpg cars 

# first find the top quartile range
summary(mydata$hwy)
summary(mydata)
# then assign a filter argument to leave the top Q
tophwy <- filter(mydata, hwy >= 27)

########### MUTATE
# mutate () creates (mutates) new/existing variables
########

#create a new variable combining cty and hwy mpg

# mutate([mydata], new_var = [condition])

#create a new variable for combined mpg

mydata2 <- mutate(mydata, mpg_comb = (hwy+cty)/2)

mutate(mydata, mpg_comb ="ben")

mydata %>%   
  select(manufacturer, model, cty, hwy)

mydata %>%  select(manufacturer, model, cty, hwy) %>%  
  filter(manufacturer == "audi")  

mydata %>%  
  select(manufacturer, model, cty, hwy) %>%  
  filter(manufacturer == "audi") %%
  mutate(mpg_comb = (hwy + cty)/2) %%  
  group_by(model) %>%   
  summarise(mcty = mean(cty), 
            mhwy = mean(hwy), 
            mcomb = mean(mpg_comb), 
            n = n()) %>%   
  ggplot() + geom_col(aes(model,mcomb, fill = model), colour = "black")
