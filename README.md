# E-Commerce Product Data — Exploratory Data Analysis (EDA)

> **CodeAlpha Data Analytics Internship — Task 2**  
> **Official Task Name:** Exploratory Data Analysis (EDA)

A complete, modular, reproducible Exploratory Data Analysis project built on the public **Sample Superstore Sales Dataset** using Python, Pandas, NumPy, SciPy, Matplotlib, Seaborn, Plotly, Jupyter Notebook, and Streamlit.

---

## Project Overview

This project investigates real retail e-commerce transactions across **2015–2018** to uncover revenue drivers, profitability leaks, customer purchasing patterns, geographic disparities, discount impacts, and statistical anomalies. It demonstrates an end-to-end analytics workflow — from inspecting and cleaning raw data to hypothesis testing, visualization, automated insight generation, and an interactive dashboard.

## Problem Statement

E-commerce companies often see strong top-line revenue growth while suffering unpredictable or declining net profits. Without structured exploratory analysis, decision-makers cannot pinpoint which categories, sub-categories, discount tiers, states, or individual products drive healthy margins — and which silently erode profitability.

## Project Objectives

1. Formulate meaningful analytical questions before inspecting metrics.
2. Explore raw dataset structure, variable types, missing values, duplicates, and anomalies.
3. Clean and validate the data transparently while keeping the original raw CSV untouched and flagging (not silently dropping) valid outliers.
4. Perform multi-dimensional EDA across **Sales, Profit, Customers, Products, Geography, Discounts, and Shipping**.
5. Run descriptive statistics, Pearson/Spearman correlations, and formal hypothesis tests (acknowledging limitations and avoiding causal claims from correlation).
6. Generate clear, readable visualizations covering distributions, trends, comparisons, relationships, and outliers.
7. Produce at least 10 dynamically computed business findings with **Observation, Supporting Data, Interpretation, Recommendation, and Limitation**.
8. Provide an interactive **Streamlit** dashboard for stakeholder exploration and filtered CSV downloads.

---

## Dataset Information & Source

- **Dataset:** Sample Superstore Sales Dataset (public benchmark dataset; **not synthetic**)
- **Raw Mirror Used:** `https://raw.githubusercontent.com/leonism/sample-superstore/master/data/superstore.csv`
- **Local Raw File (unmodified):** `data/raw/superstore.csv` (10,801 raw lines)
- **Cleaned Output File:** `data/processed/superstore_cleaned.csv` (**9,993 rows × 33 columns**)
- **Date Range:** `2015-01-03` to `2018-12-30`
- **Important Ingestion Note:** The public CSV mirror concatenates two Excel trailer sheets (`Person,Region` — 4 rows, and `Returned,Order ID` — 800 rows / 296 unique returned Order IDs) after the 9,994 Orders rows. `src/data_loader.py` detects and separates these trailer sections cleanly and flags matching returned orders via `Is_Returned`.

---

## Technologies Used

- **Language:** Python 3.12
- **Data Manipulation:** Pandas, NumPy
- **Statistics & Hypothesis Testing:** SciPy (`ttest_ind`, `mannwhitneyu`, `f_oneway`, `kruskal`, `chi2_contingency`, `pearsonr`, `spearmanr`)
- **Visualization:** Matplotlib, Seaborn, Plotly
- **Interactive Notebook:** Jupyter Notebook (`nbformat`, `nbconvert`, `ipykernel`)
- **Dashboard:** Streamlit

---

## Project Folder Structure

```text
CodeAlpha_EDA/
├── data/
│   ├── raw/
│   │   └── superstore.csv               # Original raw dataset (untouched)
│   └── processed/
│       └── superstore_cleaned.csv       # Cleaned & feature-enriched dataset
├── notebooks/
│   └── ECommerce_EDA.ipynb              # Executed 16-section EDA notebook
├── src/
│   ├── __init__.py
│   ├── data_loader.py                   # Safe ingestion & data understanding report
│   ├── data_cleaning.py                 # Cleaning, validation & outlier flagging
│   ├── eda_analysis.py                  # Sales, profit, customer, product & geo EDA
│   ├── statistical_analysis.py          # Descriptive stats, hypothesis tests & anomalies
│   ├── visualization.py                 # Generates 15 PNG charts
│   ├── insights.py                      # Dynamically builds 12 structured findings
│   └── run_pipeline.py                  # One-command full pipeline runner
├── outputs/
│   ├── charts/                          # 15 high-resolution PNG visualizations
│   └── reports/                         # JSON, CSV & Markdown analytical reports
├── dashboard/
│   └── app.py                           # Optional interactive Streamlit dashboard
├── requirements.txt
├── README.md
├── .gitignore
└── LICENSE
```

---

## Installation Instructions

1. Clone the repository and enter the project directory:
   ```bash
   git clone <your-github-repo-url>
   cd CodeAlpha_EDA
   ```
2. Create and activate a virtual environment:
   ```bash
   # Windows (PowerShell)
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1

   # macOS / Linux
   python3 -m venv .venv
   source .venv/bin/activate
   ```
3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

---

## Execution Instructions

### Run the Complete Pipeline (All 6 Modules)
```bash
python src/run_pipeline.py
```

### Run Individual Modules
```bash
python src/data_loader.py
python src/data_cleaning.py
python src/eda_analysis.py
python src/statistical_analysis.py
python src/visualization.py
python src/insights.py
```

### Open or Re-Execute the Jupyter Notebook
```bash
jupyter notebook notebooks/ECommerce_EDA.ipynb
```

### Launch the Interactive Streamlit Dashboard
```bash
streamlit run dashboard/app.py
```

---

## Data Cleaning Methodology

| Metric | Before Cleaning | After Cleaning |
|---|---:|---:|
| Order Records (rows) | 9,994 | 9,993 |
| Columns | 21 | 33 (includes engineered features & flags) |
| Missing Values (`Postal Code`) | 11 | 0 (imputed as `Unknown`) |
| Exact Duplicate Rows | 0 | 0 |
| Business-Key Duplicates (excl. `Row ID`) | 1 | 0 (removed & logged) |
| Invalid Dates / Sales ≤ 0 / Qty ≤ 0 | 0 | 0 |
| Embedded Trailer Rows Detected | 4 People + 800 Returns | Separated cleanly; returns flagged |

- **Text & Type Normalization:** Trimmed 257 whitespace/formatting inconsistencies, zero-padded 438 postal codes, converted `Order Date` and `Ship Date` to datetime, and validated relational consistency (`Sub-Category → Category`, `Customer ID → Name`, `State → Region`, `Order ID → Date` all have **0 conflicts**).
- **Outlier Treatment Policy:** Outliers were **identified and flagged** (`Is_Outlier_Sales`: 1,167 rows / 11.7%; `Is_Outlier_Profit`: 1,881 rows / 18.8%) using the IQR (1.5×) and Z-score (|z| > 3) methods — **not silently deleted**. In retail e-commerce data, high-value corporate orders and steep discount-driven losses are legitimate business events; keeping them preserves accurate financial totals.

---

## Statistical Methodology

- **Descriptive Statistics:** Mean, median, mode, standard deviation, variance, min, max, range, quartiles (Q1/Q2/Q3), IQR, skewness, and excess kurtosis for `Sales`, `Quantity`, `Discount`, `Profit`, `Profit_Margin`, and `Ship_Days`.
- **Correlation Analysis:** Pearson `r` and Spearman `rho` correlations (never presented as causal proof).
- **Formal Hypothesis Testing (`α = 0.05`):**
  - **Discounted vs. Non-Discounted Profit:** Welch's t-test (`t = 15.74`, `p = 4.45e-55`) & Mann-Whitney U — **Significant**
  - **Sales Across Categories:** One-way ANOVA & Kruskal-Wallis (`H = 2,243.31`, `p < 1e-300`) — **Significant**
  - **Quantity vs. Sales:** Pearson `r = +0.2008` (`p = 2.01e-91`), Spearman `rho = +0.3276` — **Significant (weak/moderate)**
  - **Profit Across Regions:** Kruskal-Wallis (`H = 227.84`, `p = 4.06e-49`) — **Significant**
  - **Profit Margin Across Categories:** Kruskal-Wallis (`H = 995.87`, `p = 5.62e-217`) — **Significant**
  - **Region vs. Category Purchase Mix:** Chi-Square (`χ² = 3.67`, `dof = 6`, `p = 0.721`) — **Not Significant**

---

## Key Visualizations & Project Screenshots

All 15 visualizations are automatically generated and saved in `outputs/charts/`:

| Chart | Preview |
|---|---|
| Monthly Sales & Profit Trend | ![Monthly Sales Trend](outputs/charts/01_monthly_sales_trend.png) |
| Sub-Category Sales vs. Profitability | ![Sub-Category Performance](outputs/charts/04_subcategory_performance.png) |
| Discount Tier vs. Profit Margin & Loss Risk | ![Discount Impact](outputs/charts/13_discount_vs_profit_impact.png) |
| Top 10 Highest-Revenue Products | ![Top 10 Products](outputs/charts/08_top10_products.png) |
| Pearson Correlation Heatmap | ![Correlation Heatmap](outputs/charts/11_correlation_heatmap.png) |
| Outlier Analysis Box Plots | ![Outlier Box Plots](outputs/charts/12_outlier_boxplots.png) |

Additional generated charts in `outputs/charts/`:
- `02_yearly_sales_profit.png`
- `03_category_sales_profit.png`
- `05_profit_distribution.png`
- `06_regional_sales_comparison.png`
- `07_state_profit_top_bottom.png`
- `09_customer_segment_pie.png`
- `10_sales_vs_profit_scatter.png`
- `14_sales_distribution.png`
- `15_quantity_distribution.png`

---

## Key Findings (Dynamically Computed)

Full structured findings (with **Observation, Supporting Data, Interpretation, Recommendation, and Limitation**) are saved in [`outputs/reports/insights_report.md`](outputs/reports/insights_report.md). Highlights:

- **Overall Performance:** **$2,296,919.49** in total sales, **$286,409.08** net profit (**12.47%** margin), **5,009** unique orders, **793** customers, **37,871** units sold, and **$458.56** average order value.
- **Growth & Seasonality:** Revenue grew **+51.50%** from 2015 ($483,966.13) to 2018 ($733,215.26). Q4 accounts for **38.23%** of total sales, peaking in **2018-11** ($118,447.82); lowest month was **2015-02** ($4,519.89).
- **Category & Sub-Category Leaders:** **Technology** leads both revenue ($836,154.03) and profit ($145,454.95, 17.40% margin). **Furniture** earns the lowest margin (2.49%). Three sub-categories are net unprofitable: **Tables** (-$17,725), **Bookcases** (-$3,473), and **Supplies** (-$1,189).
- **Discounting Risk:** `Discount` correlates strongly negatively with `Profit Margin` (`r = -0.8645`). Undiscounted orders deliver a **+29.51%** margin (0.0% loss rate), whereas discounts **>30%** collapse to **-48.16%** margin (**97.8%** loss rate).
- **Regional & State Extremes:** **West** leads sales ($725,457.82) and profit ($108,418.45, 14.94% margin); **Central** lags in profit ($39,706.36, 7.92% margin, 24.0% avg discount). **10 states** are net unprofitable — **California** leads (+$76,381.39), while **Texas** incurs the largest loss (-$25,729.36).
- **Product Extremes:** Top revenue & profit product is *Canon imageCLASS 2200 Advanced Copier* ($61,599.82 sales / $25,199.93 profit); biggest loss product is *Cubify CubeX 3D Printer Double Head Print* (-$8,879.97). **301 of 1,850** products (16.3%) are net unprofitable.
- **Customer Retention:** **Consumer** drives **50.6%** of sales; **Home Office** leads margin (**14.05%**). **98.49%** of customers are repeat buyers averaging **6.32** orders (~188 days between orders).

---

## Conclusion & Future Improvements

This analysis confirms that top-line revenue growth in the Sample Superstore dataset is accompanied by substantial margin leakage driven by aggressive discounting (>20%), specific sub-categories (`Tables`, `Bookcases`, `Supplies`), and 10 unprofitable states. Implementing discount governance, auditing loss-making SKUs, and preparing inventory ahead of Q4 demand represent high-impact next steps.

**Future Improvements:**
- Incorporate cost-of-goods-sold (COGS), freight, and return-reason metadata to isolate true causal margin drivers.
- Add time-series forecasting (e.g., SARIMAX / Prophet) for Q4 inventory planning.
- Build an interactive discount-cap simulation tool inside the Streamlit dashboard.

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.
