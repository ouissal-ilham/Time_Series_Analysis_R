# ===============================
# Time Series Forecasting in R
# ===============================

# Install packages (run once if needed)
# install.packages("dplyr")
# install.packages("forecast")
# install.packages("ggplot2")

# Load libraries
library(dplyr) #preproceccing de 
library(forecast)
library(ggplot2)

# -------------------------------
# Load dataset
# -------------------------------
data <- read.csv("train.csv")

# Convert Order Date to Date format
data$Order.Date <- as.Date(data$Order.Date)

# -------------------------------
# Aggregate monthly sales
# -------------------------------
monthly_data <- data %>%
  group_by(format(Order.Date, "%Y-%m")) %>%
  summarise(Sales = sum(Sales))

# Rename column
colnames(monthly_data)[1] <- "Month"

# Convert Month to Date
monthly_data$Month <- as.Date(paste0(monthly_data$Month, "-01"))

# -------------------------------
# Create time series
# -------------------------------
ts_data <- ts(monthly_data$Sales, 
              start = c(as.numeric(format(min(monthly_data$Month), "%Y")),
                        as.numeric(format(min(monthly_data$Month), "%m"))),
              frequency = 12)

# -------------------------------
# Plot original time series
# -------------------------------
plot(ts_data, 
     main = "Monthly Sales Trend", 
     ylab = "Sales", 
     xlab = "Year", 
     col = "blue")

# -------------------------------
# Build ARIMA model
# -------------------------------
model <- auto.arima(ts_data)

# -------------------------------
# Forecast next 12 months
# -------------------------------
forecast_data <- forecast(model, h = 12)

# Plot forecast
plot(forecast_data, 
     main = "Sales Forecast (Next 12 Months)")

# -------------------------------
# ggplot visualization
# -------------------------------
ggplot(monthly_data, aes(x = Month, y = Sales)) +
  geom_line(color = "blue") +
  ggtitle("Monthly Sales Evolution") +
  xlab("Date") +
  ylab("Sales")

# -------------------------------
# Print model summary
# -------------------------------
summary(model)