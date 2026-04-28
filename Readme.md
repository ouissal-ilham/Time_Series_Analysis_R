# 📊 Sales Time Series Forecasting (R)

## 📌 Project Overview

This project analyzes historical sales data and builds a time series forecasting model to predict future sales for the next 12 months.

The goal is to understand sales trends and provide data-driven insights using R.

---

## 📂 Dataset

* File: `train.csv`
* Contains:

  * Order Date
  * Sales
  * Region
  * Customer Information

---

## ⚙️ Technologies Used

* R
* dplyr (data manipulation)
* ggplot2 (visualization)
* forecast (time series modeling - ARIMA)

---

## 🔍 Project Steps

### 1. Data Loading

* Imported CSV file into R

### 2. Data Preprocessing

* Converted `Order Date` to date format
* Aggregated sales by month

### 3. Time Series Creation

* Transformed data into time series format (monthly frequency)

### 4. Modeling

* Applied ARIMA model using `auto.arima()`

### 5. Forecasting

* Predicted sales for the next 12 months

### 6. Visualization

* Plotted historical data and forecast results

---

## 📈 Results

* Identified sales trends over time
* Generated future sales predictions
* Visualized uncertainty using confidence intervals

---

## ▶️ How to Run

1. Install R and required packages:

```r
install.packages("dplyr")
install.packages("ggplot2")
install.packages("forecast")
```

2. Run the script:

```r
source("analysis.R")
```

---

## 📊 Output Example

* Time series plot
* Forecast graph (next 12 months)

---

## 💡 Key Insights

* Sales show variability over time
* The model captures overall trends
* Forecast helps in business planning

---

## 📁 Project Structure

```
📦 project
 ┣ 📜 analysis.R
 ┣ 📜 train.csv
 ┗ 📜 README.md
```

---

## 👩‍💻 Author

Ouissal-Ilham Zinoune
AI Engineer | Data Scientist
