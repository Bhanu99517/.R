################################################################################
#                      COMPLETE R LANGUAGE COURSE
#                  BASIC → INTERMEDIATE → ADVANCED
#            (Learn by reading COMMENTS + CODE)
#
# HOW TO RUN:
# - Install R
# - Run: Rscript r_full_course.R
################################################################################

cat("========= R FULL COURSE START =========\n\n")

# ==============================================================================
# 1️⃣ VARIABLES & DATA TYPES
# ==============================================================================

name <- "Bhanu"      # character
age <- 20            # numeric (integer-like)
marks <- 88.75       # numeric (double)
grade <- 'A'         # character
is_student <- TRUE   # logical

cat("Name:", name, "\n")
cat("Age:", age, "\n")
cat("Marks:", marks, "\n")
cat("Grade:", grade, "\n")
cat("Is Student:", is_student, "\n\n")

# Type checking
cat("Types:\n")
print(class(name))
print(class(age))
print(class(is_student))

# ==============================================================================
# 2️⃣ OPERATORS
# ==============================================================================

a <- 10
b <- 3

cat("\nOperators:\n")
print(a + b)
print(a - b)
print(a * b)
print(a / b)
print(a > b)
print(a == b)

# ==============================================================================
# 3️⃣ CONDITIONAL STATEMENTS
# ==============================================================================

cat("\nConditionals:\n")
if (marks >= 90) {
  print("Excellent")
} else if (marks >= 60) {
  print("Good")
} else {
  print("Fail")
}

# Switch
result <- switch(grade,
                 "A" = "Top Grade",
                 "B" = "Average",
                 "Needs Improvement")
print(result)

# ==============================================================================
# 4️⃣ LOOPS
# ==============================================================================

cat("\nFor Loop:\n")
for (i in 1:5) {
  cat(i, " ")
}

cat("\n\nWhile Loop:\n")
i <- 1
while (i <= 3) {
  print(i)
  i <- i + 1
}

# ==============================================================================
# 5️⃣ DATA STRUCTURES
# ==============================================================================

# Vector (basic data structure in R)
numbers <- c(10, 20, 30, 40)
print("\nVector:")
print(numbers)

# Matrix
matrix_data <- matrix(1:6, nrow = 2)
print("Matrix:")
print(matrix_data)

# List (can store mixed types)
my_list <- list(name = "Bhanu", age = 20)
print("List:")
print(my_list)

# Data Frame (like table)
df <- data.frame(
  name = c("Bhanu", "Alex"),
  age = c(20, 22),
  marks = c(88.5, 90.0)
)
print("Data Frame:")
print(df)

# ==============================================================================
# 6️⃣ FUNCTIONS
# ==============================================================================

add <- function(x, y) {
  return(x + y)
}

greet <- function(name = "User") {
  cat("Hello", name, "\n")
}

cat("\nFunctions:\n")
print(add(5, 10))
greet("Bhanu")

# ==============================================================================
# 7️⃣ APPLY FAMILY (IMPORTANT IN R)
# ==============================================================================

cat("\nApply Functions:\n")
print(lapply(numbers, function(x) x * 2))
print(sapply(numbers, function(x) x * 2))

# ==============================================================================
# 8️⃣ STRING FUNCTIONS
# ==============================================================================

text <- "Hello R"
print(nchar(text))
print(toupper(text))
print(tolower(text))

# ==============================================================================
# 9️⃣ FACTORS (IMPORTANT FOR DATA SCIENCE)
# ==============================================================================

grades <- factor(c("A", "B", "A", "C"))
print("Factor:")
print(grades)

# ==============================================================================
# 🔟 OOP IN R (S3 CLASS)
# ==============================================================================

student <- list(name = "Bhanu", age = 20)
class(student) <- "Student"

print.Student <- function(obj) {
  cat("Student Name:", obj$name, "\n")
  cat("Age:", obj$age, "\n")
}

print(student)

# ==============================================================================
# 1️⃣1️⃣ ERROR HANDLING
# ==============================================================================

cat("\nError Handling:\n")
tryCatch({
  x <- 10 / 0
  print(x)
}, error = function(e) {
  print(paste("Error:", e$message))
})

# ==============================================================================
# 1️⃣2️⃣ FILE HANDLING
# ==============================================================================

writeLines("Hello from R file handling", "demo.txt")

cat("\nFile Content:\n")
print(readLines("demo.txt"))

# ==============================================================================
# 1️⃣3️⃣ PLOTTING (BASIC VISUALIZATION)
# ==============================================================================

# Simple plot
png("plot.png")  # save plot to file
plot(numbers, type = "o", col = "blue",
     main = "Simple Line Plot",
     xlab = "Index",
     ylab = "Value")
dev.off()

# ==============================================================================
# 1️⃣4️⃣ PACKAGES
# ==============================================================================

# install.packages("dplyr") # Run once if not installed
# library(dplyr)

# Example (commented for portability)
# df %>%
#   filter(marks > 85)

# ==============================================================================
# 1️⃣5️⃣ DATA MANIPULATION
# ==============================================================================

cat("\nData Manipulation:\n")
print(df[df$marks > 85, ])  # filter rows
print(df[order(df$marks), ]) # sort

# ==============================================================================
# 1️⃣6️⃣ LOADING CSV FILE
# ==============================================================================

write.csv(df, "data.csv", row.names = FALSE)
new_df <- read.csv("data.csv")
print(new_df)

# ==============================================================================
# 1️⃣7️⃣ STATISTICS
# ==============================================================================

cat("\nStatistics:\n")
print(mean(numbers))
print(median(numbers))
print(sd(numbers))

# ==============================================================================
# 1️⃣8️⃣ RANDOM NUMBERS
# ==============================================================================

set.seed(123)
print(runif(5))  # uniform random numbers
print(rnorm(5))  # normal distribution

# ==============================================================================
# END
# ==============================================================================

cat("\n========= R FULL COURSE END =========\n")
