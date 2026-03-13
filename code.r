#1 - Merging training and test datsets to create one dataset
## Loading data

sub_test <- read.table("Z:/Diego/varios/r/test/subject_test.txt", quote="\"", comment.char="", col.names = "subject")
X_test <- read.table("Z:/Diego/varios/r/test/X_test.txt", quote="\"", comment.char="")
y_test <- read.table("Z:/Diego/varios/r/test/y_test.txt", quote="\"", comment.char="", col.names = "activity_nro")
sub_train <- read.table("Z:/Diego/varios/r/train/subject_train.txt", quote="\"", comment.char="", col.names = "subject")
X_train <- read.table("Z:/Diego/varios/r/train/X_train.txt", quote="\"", comment.char="")
y_train <- read.table("Z:/Diego/varios/r/train/y_train.txt", quote="\"", comment.char="", col.names = "activity_nro")
features <- read.table("Z:/Diego/varios/r/features.txt", quote="\"", comment.char="")
activity_labels <- read.table("Z:/Diego/varios/r/activity_labels.txt", quote="\"", comment.char="")
X_test <- read.table("Z:/Diego/varios/r/test/X_test.txt", quote="\"", comment.char="")

## Merging datasets

X <- rbind(X_test, X_train)
y <- rbind(y_test, y_train)
sub <- rbind(sub_test, sub_train)
data <- cbind(sub, y, X)

print(dim(data))



rm(X, y, sub, sub_test, X_test, y_test, sub_train, X_train, y_train)  # to erase
# variables that we are not goint to use anymore

#2 - Extracts only the measurements for the mean and standard deviations
# Mean of each column/variable
colMeans(data)
# Standard deviation of each column/variable
apply(data, 2, sd)


#3 - Uses descriptive activity names to name de activities in the data set

library(dplyr)
data <- data %>% left_join(activity_labels, by = c("activity_nro" = "V1")  )

head(data$V2.y)

# 4 - Appropriately labels the data set with descriptive variable names


# I have a problem.  The name of some features are duplicated. 
# I'm going to add a number to each filter to avoid names duplication

features$V2

names(data) <- make.unique(c("subject", "activity_nro", features$V2, "activity_label"))

print(head(names(data)))


# 5 - Create a second, independent tidy dataset with the average of each variable, 
#for each activity and subject


summary_data <- data %>% 
  group_by(subject, activity_label) %>%  
  summarise(across(where(is.numeric), mean, na.rm = TRUE), .groups = "drop")

head(summary_data)

write.table(summary_data, file = "Z:/Diego/varios/r/summary_data.txt", row.name = FALSE)

?write.table


  
