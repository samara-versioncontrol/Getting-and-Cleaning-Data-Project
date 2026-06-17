The average values of the mean and standard deviation measures from the original dataset are shown in the remaining columns. 
These measures contain cleaned descriptions like these and are normalised and confined inside [-1, 1].

## Identifiers
* `subject`: The ID of the test subject (integer ranging from 1 to 30).
* `activity`: The type of activity performed when the measurements were taken (Factor with 6 levels: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING).

## Measurements (Averages grouped by Subject and Activity)
The remaining columns represent the average values of the mean and standard deviation measurements from the original dataset. These measurements are normalized and bounded within [-1, 1] and include cleaned descriptions such as:
* `TimeBodyAccelerometerMean...`
* `TimeBodyAccelerometerSTD...`
* `FrequencyBodyAccelerometerMean...`
* `TimeBodyGyroscopeMean...`
*(Total of 86 measurement columns)*

## Synopsis of the Changes Made
1. **Merged Data:** Combined the rows of the training and test sets after stacking them by columns (`subject`, `y`, and `X`).
2. **Extracted Measurements:** Only columns containing `mean` or `std` were isolated by filtering column names.
3. Named Activities: Literal text descriptions from `activity_labels.txt` were substituted for the numeric activity IDs (1–6).
4. **Cleaned Labels:** To make variable names explicit, use `gsub` to replace abbreviations (e.g., `Acc` to `Accelerometer`, `t` to `Time`).
5. **Aggregated Summary:** To calculate the mean value for each measurement feature, the data was grouped by subject and activity using the `aggregate()` function.