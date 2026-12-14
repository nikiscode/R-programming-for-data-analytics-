# Simple Bar Diagram

subject <- c("English", "Maths", "Science",
             "Computer", "Physics")

marks <- c(75, 90, 85, 95, 80)

barplot(marks,
        names.arg = subject,
        main = "Marks in Different Subjects",
        xlab = "Subjects",
        ylab = "Marks",
        col = "skyblue",
        ylim = c(0, 100))

# Multiple Bar Diagram

marks <- matrix(c(
  75, 80,
  90, 85,
  85, 90,
  95, 92,
  80, 88
), nrow = 2)

colnames(marks) <- c("English", "Maths",
                     "Science", "Computer", "Physics")

rownames(marks) <- c("Boys", "Girls")

barplot(marks,
        beside = TRUE,
        main = "Comparison of Boys and Girls Marks",
        xlab = "Subjects",
        ylab = "Marks",
        col = c("skyblue", "orange"),
        legend.text = TRUE,
        args.legend = list(x = "topright"),
        ylim = c(0, 110))

# Subdivided Bar Diagram

marks <- matrix(c(
  75, 80,
  90, 85,
  85, 90,
  95, 92,
  80, 88
), nrow = 2)

colnames(marks) <- c("English", "Maths",
                     "Science", "Computer", "Physics")

rownames(marks) <- c("Boys", "Girls")

barplot(marks,
        beside = FALSE,
        main = "Subdivided Bar Diagram",
        xlab = "Subjects",
        ylab = "Total Marks",
        col = c("skyblue", "orange"),
        legend.text = TRUE,
        args.legend = list(x = "topright"))
# Pie Chart

students <- c(30, 25, 20, 15, 10)

languages <- c("Python", "Java", "C", "R", "C++")

pie(students,
    labels = languages,
    main = "Student Preference for Programming Languages",
    col = rainbow(5))
# Histogram

marks <- c(35, 40, 45, 48, 50,
           52, 55, 58, 60, 62,
           65, 68, 70, 72, 75,
           78, 80, 85, 88, 92)

hist(marks,
     main = "Distribution of Student Marks",
     xlab = "Marks",
     ylab = "Frequency",
     col = "lightgreen",
     border = "black",
     breaks = seq(30, 100, by = 10),
     right = FALSE)
# Frequency Polygon

lower <- seq(30, 90, by = 10)
upper <- seq(40, 100, by = 10)

marks <- c(35, 40, 45, 48, 50,
           52, 55, 58, 60, 62,
           65, 68, 70, 72, 75,
           78, 80, 85, 88, 92)

frequency <- hist(marks,
                  breaks = seq(30, 100, by = 10),
                  right = FALSE,
                  plot = FALSE)$counts

midpoints <- (lower + upper) / 2

x <- c(25, midpoints, 105)
y <- c(0, frequency, 0)

plot(x, y,
     type = "o",
     col = "blue",
     pch = 16,
     main = "Frequency Polygon",
     xlab = "Class Midpoints",
     ylab = "Frequency")
# 7. LESS-THAN OGIVE CURVE

# Create student marks
marks <- c(35, 40, 45, 48, 50,
           52, 55, 58, 60, 62,
           65, 68, 70, 72, 75,
           78, 80, 85, 88, 92)

# Calculate frequency
frequency <- hist(marks,
                  breaks = seq(30, 100, by = 10),
                  right = FALSE,
                  plot = FALSE)$counts

# Calculate cumulative frequency
cumulative_frequency <- cumsum(frequency)

# Calculate upper class limits
upper_limits <- seq(40, 100, by = 10)

# Create X and Y values
x <- c(30, upper_limits)
y <- c(0, cumulative_frequency)

# Draw Ogive Curve
plot(x, y,
     type = "o",
     col = "red",
     pch = 16,
     main = "Less-than Ogive Curve",
     xlab = "Upper Class Boundaries",
     ylab = "Cumulative Frequency",
     ylim = c(0, 20))
