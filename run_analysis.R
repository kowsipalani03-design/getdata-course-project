# run_analysis.R
# Getting and Cleaning Data Course Project

# Download and unzip the data
url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
if (!file.exists("UCI HAR Dataset")) {
  download.file(url, "dataset.zip", mode = "wb")
  unzip("dataset.zip")
}
base <- "UCI HAR Dataset"

# Lookup tables: measurement names and activity names
features <- read.table(file.path(base, "features.txt"), col.names = c("id", "feature"))
activities <- read.table(file.path(base, "activity_labels.txt"), col.names = c("code", "activity"))

# Training data
x_train <- read.table(file.path(base, "train", "X_train.txt"), col.names = features$feature, check.names = FALSE)
y_train <- read.table(file.path(base, "train", "y_train.txt"), col.names = "code")
subject_train <- read.table(file.path(base, "train", "subject_train.txt"), col.names = "subject")

# Test data
x_test <- read.table(file.path(base, "test", "X_test.txt"), col.names = features$feature, check.names = FALSE)
y_test <- read.table(file.path(base, "test", "y_test.txt"), col.names = "code")
subject_test <- read.table(file.path(base, "test", "subject_test.txt"), col.names = "subject")

# 1. Merge the training and test sets into one data set
train <- cbind(subject_train, y_train, x_train)
test <- cbind(subject_test, y_test, x_test)
merged <- rbind(train, test)

# 2. Keep only the mean and standard deviation measurements
keep <- grepl("mean\\(\\)|std\\(\\)", names(merged)) | names(merged) %in% c("subject", "code")
extracted <- merged[, keep]

# 3. Use descriptive activity names
extracted <- merge(extracted, activities, by = "code")
extracted$code <- NULL

# 4. Label the data set with descriptive variable names
n <- names(extracted)
n <- sub("^t", "Time", n)
n <- sub("^f", "Frequency", n)
n <- gsub("Acc", "Accelerometer", n)
n <- gsub("Gyro", "Gyroscope", n)
n <- gsub("Mag", "Magnitude", n)
n <- gsub("BodyBody", "Body", n)
n <- gsub("-mean\\(\\)", "Mean", n)
n <- gsub("-std\\(\\)", "Std", n)
n <- gsub("-", "", n)
names(extracted) <- n

# 5. Second, independent tidy data set: average of each variable
#    for each activity and each subject
tidy <- aggregate(. ~ subject + activity, data = extracted, FUN = mean)
write.table(tidy, "tidy_data.txt", row.names = FALSE)
