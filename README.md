# getdata-course-project
This repo contains my project for the Getting and Cleaning Data course.

## Files
- run_analysis.R: the script that does all the work
- tidy_data.txt: the tidy data set it produces
- CodeBook.md: describes the variables, the data and the cleaning steps

## How run_analysis.R works
1. Downloads and unzips the UCI HAR Dataset.
2. Merges the training and test sets into one data set.
3. Keeps only the mean and standard deviation measurements.
4. Replaces activity IDs with descriptive activity names.
5. Renames the variables with descriptive names.
6. Creates a second tidy data set with the average of each variable for each subject and activity, and saves it as tidy_data.txt.

## How to run
Install the dplyr package, set your working directory, and run source("run_analysis.R"). The output file tidy_data.txt will be created in the working directory.
