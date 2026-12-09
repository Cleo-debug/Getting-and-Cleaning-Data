Getting and Cleaning Data Course Project

#Project Overview

This project is part of the Getting and Cleaning Data course offered by Johns Hopkins University on Coursera.
The purpose of this project is to clean and transform the Human Activity Recognition Using Smartphones Dataset into a tidy dataset for further analysis.

#Files

-run_analysis.R: The R script used to download, merge, clean, transform and summarize the original dataset.
-CodeBook.md: Describes the data source, variables and data transformations.
-tidy_data.txt: The final tidy dataset containing 180 rows and 68 columns.
-README.md: Provides an overview of the project and instructions for running the script.

#How to Run the Script

1.Download run_analysis.R.
2.Open the script in RStudio.
3.Set the working directory to the folder containing the script.
4.Run the entire script.
The script automatically downloads and extracts the original dataset and generates tidy_data.txt in the working directory.
No additional R packages are required.

#Data Processing Steps

The script performs the following five tasks:
1.Merges the training and test datasets.
2.Extracts only the measurements on the mean and standard deviation.
3.Uses descriptive activity names to name the activities in the dataset.
4.Labels the dataset with descriptive variable names.
5.Creates a second, independent tidy dataset with the average of each variable for each activity and each subject.

#Final Output

The final dataset contains 180 observations and 68 variables, representing 30 subjects, six activities and 66 summarized measurement variables.
