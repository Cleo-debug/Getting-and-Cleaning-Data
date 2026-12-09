Code Book

#Data Source

The original data comes from the Human Activity Recognition Using Smartphones Dataset (UCI HAR Dataset).
The experiment involved 30 participants performing six different activities while wearing a smartphone. Data were collected using the smartphone's accelerometer and gyroscope.

#Dataset Description

The final tidy dataset (tidy_data.txt) contains 180 rows and 68 columns. Each row represents one subject performing one activity.

#Variables

-subject: The identification number of each participant, ranging from 1 to 30.
-activity: The type of physical activity performed by the participant.
-The remaining 66 variables represent the averages of selected mean and standard deviation measurements for each subject and activity.

#Activity Labels

-WALKING
-WALKING_UPSTAIRS
-WALKING_DOWNSTAIRS
-SITTING
-STANDING
-LAYING

Measurement Variable Names

The following terms are used in the measurement variable names:

-Term                  -Description

Time--------------------Time-domain signal

Frequency---------------Frequency-domain signal

Body--------------------Body motion component

Gravity-----------------Gravity component

Accelerometer-----------Acceleration signal

Gyroscope---------------Angular velocity signal

Jerk--------------------Signal derived from changes in acceleration or angular velocity

Magnitude---------------Magnitude of a three-dimensional signal

Mean--------------------Mean measurement

StandardDeviation-------Standard deviation measurement

X, Y, Z-----------------Three spatial axes

The original measurement values are normalized and bounded within [-1, 1].

#Data Transformations

The following steps were performed in run_analysis.R:

1.Downloaded and extracted the original dataset.
2.Merged the training and test datasets.
3.Extracted measurements containing mean() or std() in their original variable names. Other measurements, such as meanFreq(), were excluded.
4.Replaced numerical activity codes with descriptive activity names.
5.Renamed the measurement variables using descriptive terms and removed unnecessary punctuation.
6.Grouped the data by subject and activity and calculated the average of each measurement.
7.Exported the final tidy dataset as tidy_data.txt.
