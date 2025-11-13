##############################
###### Adding more dimensions 
##############################

# assign data to object

mydata <- mpg


# understanding the syntax

ggplot(data = mydata) +
  geom_point(mapping = aes(x = displ, y = hwy))

# we don't need data = or mapping = techinically 
ggplot(mydata) +
  geom_point(aes(x = displ, y = hwy))

# we can also write the code more logically, Data, Variables, Geom

ggplot(mydata, aes(x = displ, y = hwy)) +
  geom_point()

#ALL THE ABOVE 3 ARE THE SAME OUTPUTS OF CODE^^^^

# can add a colour aesthetic as a variable
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy, colour = class))

# or just change the colour 
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy), colour = "blue")

# colour in a box uses FILL

ggplot(data = mydata) + 
  geom_bar(mapping = aes(x = class, fill = fl))

# Colour with no fill/fill on box plot
ggplot(data = mydata) + 
  geom_boxplot(mapping = aes(x = class, y = hwy, colour = class))
ggplot(data = mydata) + 
  geom_boxplot(mapping = aes(x = class, y = hwy, fill = class))


# or just set the standard colour (fill)
ggplot(data = mydata) + 
  geom_bar(mapping = aes(x = class), fill = "blue")

# colorful stack bar chart
ggplot(data = mydata) + 
  geom_bar(mapping = aes(x = class, fill = fl))

# can add a size aesthetic

ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy, size = cty))

# or set the size 
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy), size = 3)

# can use tone (alpha) aesthetic
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy, alpha = cty))


# or set the tone 
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy), alpha = .5)

# can use different shapes 
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy, shape = class))

# or set the shape 
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy), shape = "star")

# or add a facet aesthetic (only for a categorical variable)
ggplot(data = mydata) + 
  geom_point(mapping = aes(x = displ, y = hwy)) +
  facet_wrap(~ class, nrow = 3)


### Brief 2
library(tidyverse)
?diamonds

mydata2 <- diamonds

#Q1: diff types of color in each cut of diamond

ggplot(data = mydata2) + 
  geom_point(mapping = aes(x = cut, y = color, colour = price))


#Q2: relationship between carat and price for diff types of cut 

ggplot(mydata2) +   
  geom_point(aes(x= carat, y= price, color = cut)) +   
  geom_smooth(aes(x= carat, y= price)) +   
  facet_wrap(~ cut, nrow = 2)


#Q3: variation in clarity within each cut of diamond
ggplot(data = mydata2) + 
  geom_count(aes(x = clarity, y = cut), shape = n)
