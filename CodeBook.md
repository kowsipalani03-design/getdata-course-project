# Code Book

## Data source
UCI Human Activity Recognition Using Smartphones dataset. It holds accelerometer and gyroscope data from the Samsung Galaxy S smartphone, collected from 30 volunteers doing 6 activities.

## Files used
- features.txt: names of the 561 measurements
- activity_labels.txt: activity ID and name
- train/X_train.txt, y_train.txt, subject_train.txt: training data
- test/X_test.txt, y_test.txt, subject_test.txt: test data

## Variables in tidy_data.txt
- subject: volunteer ID, from 1 to 30
- activity: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING
- The other 66 columns are the average, for each subject and activity, of the mean and standard deviation measurements.

## Variable naming
- Time = time domain signal (starts with t)
- Frequency = frequency domain signal (starts with f)
- Accelerometer = acceleration signal (Acc)
- Gyroscope = gyroscope signal (Gyro)
- Magnitude = magnitude of the signal (Mag)
- Mean = mean value
- Std = standard deviation
- X, Y, Z = the axis of the measurement

Example: TimeBodyAccelerometerMeanX is the mean of the body acceleration signal in the time domain on the X axis.

## Units
The values are normalized and bounded between -1 and 1, so they have no units.

## Transformations done in run_analysis.R
1. Downloaded and unzipped the data.
2. Merged the training and test sets into one data set.
3. Kept only the mean and standard deviation measurements.
4. Replaced the activity IDs with descriptive activity names.
5. Renamed the variables to descriptive names.
6. Created a second, independent tidy data set with the average of each variable for each subject and activity, and saved it as tidy_data.txt.
