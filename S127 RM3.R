# Load dataset
df <- read.csv("C:/Users/IT-30/Downloads/DATASETS/Student Mental health.csv",
               stringsAsFactors = FALSE, sep = ",")

# Clean column names
colnames(df) <- make.names(colnames(df))
print(colnames(df))  # just to check

# Keep only relevant columns with exact names
df_clean <- df[, c("Choose.your.gender", "Do.you.have.Depression.")]
 
# Remove rows with NA in either column
df_clean <- df_clean[!is.na(df_clean$Choose.your.gender) & !is.na(df_clean$Do.you.have.Depression.), ]

# Cross-tabulation
print("Cross Tabulation: Gender vs Depression")
cross_tab <- table(df_clean$Choose.your.gender, df_clean$Do.you.have.Depression.)
print(cross_tab)

# Convert to data frame for better view
cross_tab_df <- as.data.frame(cross_tab)
print(cross_tab_df)
