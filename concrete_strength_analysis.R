# Task 2: Statistics Analysis
# Dataset: Concrete Compressive Strength data

# Required packages:
# install.packages(c("readxl", "tidyverse", "GGally", "psych",
#                    "corrplot", "car", "ggpubr", "lmtest", "performance"))

# Loading the libraries
library(readxl)
library(tidyverse)
library(GGally)
#library(gridExtra)
library(ggplot2)
library(dplyr)
library(psych)
library(corrplot)
library(car)
library(ggpubr)
library(lmtest)      
library(performance) 

# Load the dataset
concrete_data <- read_excel("concrete compressive strength.xlsx")
head(concrete_data)
tail(concrete_data)

# Name the columns in the dataset with simple names
colnames(concrete_data) <- c("Cement", "FurnaceSlag", "FlyAsh", "Water", "Plasticizer", "CoarseAggregate", "FineAggregate", "Age", "Category", "ContainsFlyAsh", "CompressiveStrength")

# Exploratory Data Analysis
# Lists all column names
names(concrete_data)

# Shows number of rows and columns
dim(concrete_data)

#View structure and data types
str(concrete_data)

#Quick summary of all numeric columns
summary(concrete_data)


#Check for missing values
colSums(is.na(concrete_data))

# Select only numeric columns from concrete_data
num_concrete_data <- concrete_data[, sapply(concrete_data, is.numeric)]
str(num_concrete_data)

# Compute correlation for numeric columns
# To show strength and direction between features and compressive strength
corr_matrix <- cor(num_concrete_data)

# Visualize correlation heatmap
corrplot(corr_matrix, method = "color",type = "upper",tl.col = "black",tl.cex = 0.8,addCoef.col = "black",
         number.cex = 0.6,
         title = "Correlation Heatmap: Concrete Features vs Compressive Strength",
         mar = c(0, 0, 2, 0))


#Scatter Plot to show patterns between features and Compressive Strength
#Showing Cement, Age, Water & Plasticizer vs Compressive Strength
# Cement vs Strength
p1 <- ggplot(num_concrete_data, aes(x = Cement, y = CompressiveStrength)) +
  geom_point(color = "steelblue", alpha = 0.6) +
  geom_smooth(method = "lm", color = "black", linetype = "dashed") +
  labs(title = "Cement vs Compressive Strength", x = "Cement (kg/m³)", y = "Compressive Strength (MPa)") + theme_minimal()

# Water vs Strength
p2 <- ggplot(num_concrete_data, aes(x = Water, y = CompressiveStrength)) +
  geom_point(color = "tomato", alpha = 0.6) +
  geom_smooth(method = "lm", color = "black", linetype = "dashed") +
  labs( title = "Water vs Compressive Strength", x = "Water (kg/m³)", y = "Compressive Strength (MPa)" ) + theme_minimal()

# Age vs Strength
p3 <- ggplot(num_concrete_data, aes(x = Age, y = CompressiveStrength)) +
  geom_point(color = "darkgreen", alpha = 0.6) +
  geom_smooth(method = "lm", color = "black", linetype = "dashed") +
  labs(title = "Age vs Compressive Strength", x = "Age (days)", y = "Compressive Strength (MPa)") + theme_minimal()

# Plasticizer vs Strength
p4 <- ggplot(num_concrete_data, aes(x = Plasticizer, y = CompressiveStrength)) +
  geom_point(color = "purple", alpha = 0.6) +
  geom_smooth(method = "lm", color = "black", linetype = "dashed") +
  labs(title = "Plasticizer vs Compressive Strength", x = "Plasticizer (kg/m³)", y = "Compressive Strength (MPa)") + theme_minimal()

# Arrange all four plots in a 2x2 grid
ggarrange(p1, p2, p3, p4, ncol = 2, nrow = 2)


#Boxplot for the numeric variables to check for outliers
boxplot(num_concrete_data,
        main = "Boxplot for All Numeric Features",
        col = "lightblue",
        las = 3,
        cex.axis = 0.5)


#Descriptive statistics of Variables
descriptive_stats <- describe(num_concrete_data %>% select(Cement, FurnaceSlag, FlyAsh, Water,
                                                          Plasticizer, CoarseAggregate, FineAggregate, Age, CompressiveStrength))
#display result 
print(descriptive_stats)


# Examine Correlations again before Building Model
cor_matrix <- cor(num_concrete_data)
round(cor_matrix["CompressiveStrength", ], 2)

# Identify variables with strong correlation (e.g., Cement, Age, Water, Plasticizer)
# We'll add them one by one and compare models.

# Build Regression Models Incrementally
# Model 1: CompressiveStrength ~ Cement
# Hypothesis:
#   H0: Cement has no significant effect on strength.
#   H1: Cement has a significant positive effect.

# Simple Linear Regression: Compressive Strength ~ Cement
model_1 <- lm(CompressiveStrength ~ Cement, data = num_concrete_data)

# Model summary
summary(model_1)

# Quick Assumptions check for model 1 before going to model 2
#Linearity
plot(CompressiveStrength ~ Cement, num_concrete_data,
     col = "steelblue", pch = 19,
     main = "Simple Linear Regression: Strength vs Cement",
     xlab = "Cement (kg/m³)",
     ylab = "Compressive Strength (MPa)")

abline(model_1, col = "red", lwd = 2)

#Residuals’ Independence
plot(model_1, 1)

#Normality of residuals
plot(model_1, 2)

#Equal variances of the residuals - Homoscedasticity
plot(model_1, 3)

#Multiple Linear Regression

#Model 2: Compressive Strength ~ Cement + Water
#Hypothesis:
#Cement and Water do not significantly predict compressive strength.
#At least one of Cement or Water does have a significant effect on compressive strength.
model_2 <- lm(CompressiveStrength ~ Cement + Water, data = num_concrete_data)

# Model summary
summary(model_2)


#MODEL 3: Multiple Linear Regression
#Compressive Strength ~ Cement + Water + Age
#Fit the regression model
model_3 <- lm(CompressiveStrength ~ Cement + Water + Age,
              data = num_concrete_data)

#Display model summary
#Shows coefficients, p-values, R-squared, and diagnostic statistics
summary(model_3)


#Model 4: Add Plasticizer to the regression
#Fit the model
model_4 <- lm(CompressiveStrength ~ Cement + Water + Age + Plasticizer,
              data = num_concrete_data)

#Display model summary
summary(model_4)


#Model 5: Add FurnaceSlag to the regression
#Fit the model
model_5 <- lm(CompressiveStrength ~ Cement + Water + Age + Plasticizer +  FurnaceSlag,
              data = num_concrete_data)

#Display model summary
summary(model_5)


#Model 6: Add FlyAsh to the regression
#Fit the model
model_6 <- lm(CompressiveStrength ~ Cement + Water + Age +
                Plasticizer + FurnaceSlag + FlyAsh,
              data = num_concrete_data)

#Display summary
summary(model_6)



#Model 7: Add FineAggregate to the regression
#Fit the model
model_7 <- lm(CompressiveStrength ~ Cement + Water + Age +
                Plasticizer + FurnaceSlag + FineAggregate,
              data = num_concrete_data)

#Display summary
summary(model_7)


#Display all Models in table 
#Put models in a named list using real object names
models <- list(
  model_1 = model_1,
  model_2 = model_2,
  model_3 = model_3,
  model_4 = model_4,
  model_5 = model_5,
  model_6 = model_6,
  model_7 = model_7
)

#Build a comparison table
results <- data.frame(
  Model = names(models),
  Adjusted_R2 = sapply(models, function(m) summary(m)$adj.r.squared),
  AIC = sapply(models, AIC),
  Std_Error = sapply(models, function(m) summary(m)$sigma),
  row.names = NULL
)

#Print the table
print(results)

#identify the best model using adjusted R square and AIC
best_adjR2 <- results$Model[which.max(results$Adjusted_R2)]
best_AIC   <- results$Model[which.min(results$AIC)]
best_SE    <- results$Model[which.min(results$Std_Error)]

#display the best model
cat("\nBEST MODELS:\n")
cat("Best by Adjusted R²: ", best_adjR2, "\n")
cat("Best by AIC:        ", best_AIC, "\n")
cat("Best by Std Error:  ", best_SE, "\n")


#Assumption Check for best model
#column index
data.frame(colnames(num_concrete_data))

#Check for linearity
#graph of XS and Y
pairs(num_concrete_data[,c(9,1,4,8,5,2,3)], lower.panel = NULL, pch = 19,cex = 0.2)

#Check for Residuals’ Independence
plot(model_6, 1)

#check for Normality of residuals
plot(model_6, 2)

#check for Equal variances of the residuals (Homoscedasticity)
plot(model_6, 3)

#check for No Multicollinearity
vif(model_6)

#Generate predictions using your final model
num_concrete_data$Predicted <- predict(model_6)

#Plot Actual vs Predicted
plot(
  num_concrete_data$CompressiveStrength,
  num_concrete_data$Predicted,
  xlab = "Actual Compressive Strength (MPa)",
  ylab = "Predicted Compressive Strength (MPa)",
  main = "Actual vs Predicted Compressive Strength",
  pch = 19,
  col = "blue"
)

# Add 45-degree reference line (perfect prediction)
abline(0, 1, col = "red", lwd = 2)




























  







