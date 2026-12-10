
# Download and install the downloader package
# if not yet installed.
install.packages("downloader")

# Make the "downloader" package available for use.
library(downloader)

# Download the dataset using the downloader package.
url="https://raw.githubusercontent.com/genomicsclass/dagdata/master/inst/extdata/msleep_ggplot2.csv"
filename <- basename(url)
download(url,filename)


# Exercise 1
# Read in the msleep_ggplot2.csv file with the 
# function read.csv() and use the function class() 
# to determine what type of object is returned.

# Read the downloaded data
msleep_data = read.csv("msleep_ggplot2.csv")

# Display the downloaded data
msleep_data

# Find the class of the msleep_data
class(msleep_data)   # data.frame


# Exercise 2
# Now use the filter() function to select only the primates.
primates = filter(msleep_data, order == "Primates")
primates

# How many animals in the table are primates?
n_primates = length(primates[, 1])  # First column
n_primates


# Exercise 3
# What is the class of the object you obtain after 
# subsetting the table to only include primates?

class(primates)


# Exercise 4
# Now use the select() function to extract the sleep 
# (total) for the primates. What class is this object?
# Hint: use %>% to pipe the results of the filter() 
# function to select().

sleep_tot <- select(primates, sleep_total) %>% class
sleep_tot


# Exercise 5
# Now we want to calculate the average amount of sleep 
# for primates (the average of the numbers computed above). 
# One challenge is that the mean() function requires a 
# vector so, if we simply apply it to the output above, 
# we get an error. Look at the help file for unlist() 
# and use it to compute the desired average.

average_sleep <- select(primates, sleep_total) %>%
  unlist %>% mean
average_sleep


# Exercise 6
# For the last exercise, we could also use the dplyr 
# summarize() function. We have not introduced this 
# function, but you can read the help file and repeat 
# exercise 5, this time using just filter() and 
# summarize() to get the answer.

# What is the average amount of sleep for primates 
# calculated by summarize()




