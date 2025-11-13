###########
# Assignment
###########

8+8

(81*2)+(92/2)
k <- 2.5^4
# BUT...
this.is.a.really.long.name <- 2.5
a <- (24+8)/2

# Logical Operators

# is 3 more than 4?
3>4
k > this.is.a.really.long.name
this.is.a.really.long.name > 4
# is 3 less than 4?
3<4
k < this.is.a.really.long.name
this.is.a.really.long.name <4
# is 3 equal to 4?
3 == 4 #equals must be in "==" not "="
a == 4
this.is.a.really.long.name == 2.5 # ! reverses logic

###########################################################
##  Data Types in R 
###########################################################

### we can check the data type using class() function


######### Numerical 
class(k)

# set 39.0625 to variable k
k <- 39.0625
class(k)

# Change k to an integer variable (this means a full number)
k_int<- as.integer(k) #16L just means there is nothing aft. the 7

#what is k_int? and what datatype is it?
k_int
class(k_int)

#What if we wanted to round k_int 
k_int_r <- as.integer(round(k))

round(k)

###### Character 
#What is the data type of variable Z?
class(Z)

# run this line of code 
L <- "12345"

## What type of data is the L variable?
class(L)


#####  Logical
#This data type is used for TRUE/FALSE 

# Create a logical variable and set it as TRUE
Liar <- 3==4

## Check the data type of Liar variable
class(Liar)


##### Factors
#This data type is used for categorical data

#Create a Factor variable for different shops with 3 Asda, 2 Tesco, 1 Morrisons, 1 Sainsbury's

shops <- factor(c("Asda", "Sainos", "Morrisons","Tesco","Tesco","Asda","Asda")) #important to use c() to "combine"
class(shops) ## Check the data type
nlevels(shops) #how many levels are in the variable
#### the (c( brings them all togther fyi (on #80)

#Create a quality variable from very poor to very good with 4 levels, ordered
quality <- factor(c("Very Poor", "Very Poor", "Very Good", "Good", "Good","Poor"))
class(quality)
nlevels(quality)

your_variable <- factor(c("Striker", "Very Poor", "Very Good", "Good", "Good","Poor"))

