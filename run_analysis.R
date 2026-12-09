#下載網址、ZIP檔案和解壓縮
url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"

download.file(url, destfile = "dataset.zip", mode = "wb")

unzip("dataset.zip")

# Step 1: Read training and test data

x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

# Merge training and test data

x <- rbind(x_train, x_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

data <- cbind(subject, y, x)

# Step 2: Extract mean and standard deviation

features <- read.table("UCI HAR Dataset/features.txt")
names(data) <- c("subject", "activity", features$V2)
selected <- grepl("mean\\(\\)|std\\(\\)", names(data))
selected[1:2] <- TRUE

data <- data[, selected]

# Step 3: Use descriptive activity names

activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")
data$activity <- activity_labels$V2[data$activity]

# Step 4: Label the dataset with descriptive variable names

names(data) <- gsub("\\(\\)", "", names(data))
names(data) <- gsub("-", "", names(data))
#把縮寫改成完整名稱
names(data) <- gsub("^t", "Time", names(data))
names(data) <- gsub("^f", "Frequency", names(data))
names(data) <- gsub("Acc", "Accelerometer", names(data))
names(data) <- gsub("Gyro", "Gyroscope", names(data))
names(data) <- gsub("Mag", "Magnitude", names(data))
names(data) <- gsub("mean", "Mean", names(data))
names(data) <- gsub("std", "StandardDeviation", names(data))
names(data) <- gsub("BodyBody", "Body", names(data))

# Step 5: Create an independent tidy dataset

tidy_data <- aggregate(
  data[, -c(1, 2)],
  by = list(subject = data$subject,
            activity = data$activity),
  FUN = mean
)
tidy_data <- tidy_data[
  order(tidy_data$subject, tidy_data$activity), ]

# Export the tidy dataset

write.table(tidy_data,
            file = "tidy_data.txt",
            row.names = FALSE)