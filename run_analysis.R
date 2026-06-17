feature_names <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/features.txt", col.names = c("n", "functions"))
activity_labels <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

subject_test <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
x_test       <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/test/X_test.txt", col.names = feature_names$functions)
y_test       <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/test/y_test.txt", col.names = "code")
test_data    <- cbind(subject_test, y_test, x_test)

subject_train <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
x_train       <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/train/X_train.txt", col.names = feature_names$functions)
y_train       <- read.table("getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/train/y_train.txt", col.names = "code")
train_data    <- cbind(subject_train, y_train, x_train)

Merged_Data   <- rbind(train_data, test_data)
dim(Merged_Data)

columns_to_keep <- grep("subject|code|mean|std", names(Merged_Data), ignore.case = TRUE)

Extracted_Data <- Merged_Data[, columns_to_keep]
Extracted_Data$code <- activity_labels[Extracted_Data$code, 2]

head(Extracted_Data[, 1:4], 5)

names(Extracted_Data)[2] <- "activity"

names(Extracted_Data) <- gsub("^t", "Time", names(Extracted_Data))
names(Extracted_Data) <- gsub("^f", "Frequency", names(Extracted_Data))
names(Extracted_Data) <- gsub("Acc", "Accelerometer", names(Extracted_Data))
names(Extracted_Data) <- gsub("Gyro", "Gyroscope", names(Extracted_Data))
names(Extracted_Data) <- gsub("Mag", "Magnitude", names(Extracted_Data))
names(Extracted_Data) <- gsub("BodyBody", "Body", names(Extracted_Data))


Final_Tidy_Data <- aggregate(. ~subject + activity, Extracted_Data, mean)

Final_Tidy_Data <- Final_Tidy_Data[order(Final_Tidy_Data$subject, Final_Tidy_Data$activity), ]

write.table(Final_Tidy_Data, "FinalTidyData.txt", row.name = FALSE)

dim(Final_Tidy_Data)