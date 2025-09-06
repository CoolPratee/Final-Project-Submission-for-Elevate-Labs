Retail Business Performance and Customer Analytics
Overview

This project focuses on analyzing retail transactional data to drive better decision-making across both business performance and customer value management. The work combines SQL, Python, and Excel/Tableau to uncover profitability insights, optimize inventory, and predict customer lifetime value (LTV) for targeted marketing.

The end-to-end pipeline demonstrates data cleaning, feature engineering, advanced analytics, and visualization to provide both operational improvements and strategic recommendations.

Objectives

Clean and preprocess transactional and customer data for analysis.

Identify profit-draining categories and optimize inventory turnover.

Detect seasonal trends in product performance.

Engineer behavioral features such as recency, frequency, and monetary value.

Train predictive models to estimate customer lifetime value (LTV).

Segment customers based on predicted LTV for targeted campaigns.

Present findings in interactive dashboards and summary reports.

Tools & Technologies

SQL – Data cleaning, profit margin calculations, inventory turnover analysis.

Python (Pandas, Sklearn, XGBoost, Seaborn, Matplotlib) – Data preprocessing, feature engineering, predictive modeling, and statistical analysis.

Excel/Tableau – Interactive dashboards for profitability analysis, inventory trends, and customer segmentation.

Approach

Data Preparation

Removed nulls and inconsistent records from transactions.

Calculated revenue, cost, and profit at product, category, and sub-category levels.

Derived inventory turnover and days of inventory using sales velocity.

Created customer-level features including recency, frequency, monetary value, average order value, and tenure.

Analysis & Modeling

Measured profit margins across product lines to highlight loss-making categories.

Correlated inventory holding days with profitability to identify slow-moving and overstocked products.

Trained regression models (XGBoost/RandomForest) to predict 12-month customer value.

Validated models using MAE and RMSE for accuracy.

Segmented customers into quartiles (Low, Medium, High, Very High) for marketing strategies.

Visualization & Reporting

Built dashboards summarizing key KPIs such as total revenue, gross profit, average margin, and inventory days.

Visualized seasonal demand fluctuations and category performance.

Created Excel dashboards showing actual vs. predicted customer value, residuals distribution, and feature importance.

Documented key findings and recommendations in PDF reports.

Key Insights

Certain categories consistently underperform in profit margin despite strong sales volumes.

A significant portion of inventory is tied up in products with over 90 days of stock and margins below 10%.

Seasonal spikes in demand highlight opportunities for proactive promotion and stock adjustments.

Recency, frequency, and average order value are the strongest predictors of customer lifetime value.

Targeting the top 25% of customers by predicted LTV with premium offers yields the best return, while low-LTV customers benefit from cost-efficient re-engagement.

Deliverables

SQL scripts for data cleaning, profit margin analysis, and inventory turnover.

Python notebook and scripts for feature engineering, model training, and predictions.

Trained model and output CSV of customer LTV predictions.

Excel dashboards for profitability, inventory analysis, and customer segmentation.

PDF reports summarizing findings, visualizations, and strategic recommendations.

How to Use

Run the provided SQL scripts to generate cleaned datasets.

Use Python notebooks to perform advanced analysis and train models.

Load the exported CSVs into Excel/Tableau dashboards for interactive exploration.

Refer to the reports for strategic recommendations and insights.

Summary

This project demonstrates the complete analytics workflow — from raw transactional data to actionable insights. It integrates SQL for structured analysis, Python for predictive modeling, and Excel/Tableau for visualization to support better business performance management and data-driven marketing strategies.
