##### understanding data

#install.packages("tidyverse")

library(tidyverse)
#?mpg
#?library
?mpg

mydata <- mpg

glimpse(mpg)

ggplot(data = mpg) + geom_bar (mapping = aes (x=manufacturer))

#how many in each class
ggplot(data = mpg) + geom_bar (mapping = aes (y=class))

#copy, paste, adapt
ggplot(data = mpg) + geom_count (mapping = aes (x= fl, y=class))

# city mpg
ggplot(data = mpg) + geom_histogram (mapping = aes (x=cty), binwidth = 2)

ggplot(data = mpg) + geom_density (mapping = aes(x=cty))

#two numerical analyses
ggplot(data = mpg) + 
  geom_point (mapping = aes (x=cty, y=hwy)) +
  geom_smooth (mapping = aes (x=cty, y=hwy), method = lm)

ggplot(data = mpg) + geom_smooth (mapping = aes (x=cty, y=hwy), method = lm)

# one categorical, one mumerical (box plots)
ggplot(data = mpg) + geom_boxplot (mapping = aes (y=cty, x=class))

#BRIEF
ggplot(data = mpg) + geom_count (mapping = aes (x=manufacturer, y=cty))

#second q in brief
ggplot(data = mpg) + geom_count (mapping = aes (x=class, y=hwy))

?mpg
