# DataCo Supply Chain Performance Analysis

End-to-end operational and supply chain analytics case study focused on identifying shipping bottlenecks, low-margin products, and logistics risk exposure across regions and product categories. Built with a multi-tool workflow connecting large-scale supply chain data inspection and cleaning in Python, MySQL querying, Excel KPI auditing, and Power BI risk modeling.

## Executive Highlights
- **Total Gross Revenue:** **$73,073** (led by **Sporting Goods**)
- **Net Total Profit:** **$18,927** (primarily driven by **Cardio Equipment**)
- **Overall Late Delivery Rate:** **45.6%** (with **Western Europe** identified as the highest-risk region)
- **Lowest Profit Vulnerability:** **$3** net profit on low-margin items such as **Golf Putter Grips**

## End-to-End Technical Workflow
- **Python (Pandas, NumPy) in Jupyter Notebook (`02-Python`):**
  - Loaded the large DataCo supply chain dataset (180,519 raw rows) and extracted a working subset for inspection and cleaning (`info()`, `describe()`, `isnull().sum()`, and `nunique()`).
  - Cleaned the dataset by removing duplicates, handling missing values, filtering for positive order benefit (`Benefit per order > 0`), and converting shipping dates into `datetime` format before saving the cleaned dataset.
- **MySQL Workbench (`03-SQL`):**
  - Built the `ecommercesales` database (`creating_the_database.sql`) and wrote queries (`Business_Questions.sql`) for four key business questions:
    1. Top revenue-generating product categories and percentage contribution to total sales.
    2. Category/sub-category revenue, total benefit, and profitability percentage.
    3. Regional shipping performance, total order volume, late order count, and late delivery rate.
    4. Lowest profit margin / lowest benefit products and categories.
- **Microsoft Excel (`04-Excel`):**
  - Created KPI summary cards (**$73,073** revenue, **$18,927** profit, **45.6%** late delivery rate, **$3** lowest profit), a Revenue vs. Profitability visual, regional late-delivery risk rankings, and an operational action plan.
- **Power BI (`05-Power Bi`):**
  - Built an interactive executive dashboard with a **Risk Sensitivity Factor**, **Risk Score** (**2.00**), **Composite Risk Score**, category treemap (**Top 10 Categories: Risk Score vs Revenue**), overall risk gauge (**45.58**), and a decomposition tree analyzing late delivery rates by late order count.
- **Documentation & Visuals (`06-Documentation`, `Images`):**
  - Full business report and dashboard visuals documenting findings and action items.

## Key Business Insights
- **Revenue vs. Margin:** **Sporting Goods** leads gross revenue (**$73,073** total), while **Cardio Equipment** drives net profit (**$18,927** total). Low-margin products such as **Golf Putter Grips** generate as little as **$3** profit, exposing margin risk.
- **Regional Delivery Risk:** An overall **45.6%** late delivery rate points to shipping delays, with **Western Europe** standing out as a high-delay, high-risk region under sensitivity modeling.

## Actionable Recommendations
1. **Improve Regional Delivery Reliability:** Work with regional logistics partners in **Western Europe** under clear delivery timelines and evaluate local warehousing near key hubs to reduce delay-related returns.
2. **Protect & Grow Margins:** Review low-margin items (such as **Golf Putter Grips** at **$3** profit) for repricing or bundling, and direct marketing focus toward strong profit drivers like **Cardio Equipment**.
3. **Monitor Risks Proactively:** Set up real-time alerts for operations teams when shipping delays or profit dips pass set thresholds.

## Visuals & Dashboard Preview
<!-- Drag and drop your key dashboard/report images from the Images folder here --><img width="959" height="539" alt="05_architecture_workflow" src="https://github.com/user-attachments/assets/bebc9905-8906-4047-8ee2-b4da49bedada" />
<img width="959" height="539" alt="01_python_data_cleaning" src="https://github.com/user-attachments/assets/75c6dde0-bf39-414d-a4dd-5da31dc212ab" />
<img width="1919" height="1079" alt="02_sql_queries" src="https://github.com/user-attachments/assets/b3119ec8-5165-4ddb-88d4-d30628ffb5f8" />
<img width="959" height="534" alt="03_excel_dashboard" src="https://github.com/user-attachments/assets/980c11fe-eaa9-45ba-bad7-1409c05fd602" />
<img width="959" height="539" alt="04_powerbi_risk_modeling" src="https://github.com/user-attachments/assets/ab73b094-247b-42f8-81bf-3234f28c5660" />
