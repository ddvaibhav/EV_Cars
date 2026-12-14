[![Banner](banner.svg)](banner.svg)

# ⚡ Washington EV Population Dashboard

**End-to-end data analytics project: Python ➜ MySQL ➜ Power BI**

![Python](https://img.shields.io/badge/Python-Pandas-3776AB?logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)

[![Dashboard Preview](Dashboard.jpeg)](Dashboard.jpeg)

---

## 🎯 Project Overview

This project analyses the electric vehicle population registered in Washington State to understand **manufacturers, BEV vs PHEV types, model-year trends, electric range and county distribution**. Raw CSV data is cleaned in Python, queried in MySQL, then visualised in an interactive Power BI dashboard.

> 👀 Everything important is summarised below. Click the ▶ sections to expand them.

> ℹ️ The source data records **registered vehicles**. One row is one vehicle record. It should not be read as a verified sales transaction.

---

## 🔄 Workflow

```
EV CSV  ──►  Python (Jupyter)  ──►  ev_cleaned.csv  ──►  MySQL  ──►  Power BI Dashboard
raw data     clean + EDA            output file         import +      visualise + insights
                                                         queries
```

| Step | Tool                    | What was done                                                                   |
| ---- | ----------------------- | ------------------------------------------------------------------------------- |
| 1    | **Python (Pandas)**     | Read the EV CSV, cleaned it, explored it and exported `output/ev_cleaned.csv`   |
| 2    | **MySQL**               | Imported the cleaned CSV with MySQL Workbench and ran analysis queries          |
| 3    | **Power BI + DAX**      | Connected to MySQL, built KPIs, charts and filters                              |

---

## 📌 Key Metrics (KPIs)

[![KPIs](kpi.svg)](kpi.svg)

---

## 📈 Charts

[![Animated dashboard](ev-dashboard-animated.gif)](Dashboard.jpeg)

The dashboard covers manufacturer population, BEV / PHEV distribution, model-year trends, electric-range categories and county distribution. Click the animation to open the full screenshot.

[![3D scene](ev-3d-scene.svg)](https://claude.ai/artifact/21ZgX3dDAfw8JV4h5WcAZd)

Click the scene to open the interactive 3D version.

---

## 🔍 Key Insights

**🏭 By Manufacturer**

- The dataset covers **36 manufacturers** and **126 models**.
- **Tesla** is the leading brand by number of records.

**🔋 By Electric Range**

- The average electric range across all records is **128.92 mi**.
- Records are grouped into electric-range categories on the dashboard.

**📅 Data Scope**

- The cleaned dataset holds about **135K vehicle records**.
- Each record is a registered vehicle, not a sale.

---

## 🗂️ Dashboard Features

- ✅ KPI cards (Vehicle Records, Manufacturers, Models, Avg. Electric Range, Leading Brand)
- ✅ Manufacturer population
- ✅ BEV vs PHEV distribution
- ✅ Model-year trends
- ✅ Electric-range categories
- ✅ County distribution

---

## 🐍 Python Code (Data Cleaning & Export)

> Full code: [`EV_Project.ipynb`](EV_Project.ipynb)

<details>
<summary><b>Show code</b></summary>

Simplified outline of the notebook. Column names depend on your CSV.

```python
import pandas as pd

df = pd.read_csv("ev_car_population_project.csv")

# standardise column names
df.columns = df.columns.str.strip().str.lower().str.replace(" ", "_")

# check missing values and duplicate vehicle IDs
print(df.isna().sum())
df = df.drop_duplicates()

# export for MySQL
df.to_csv("output/ev_cleaned.csv", index=False)
```

</details>

---

## 🛢️ SQL Queries

> Full file: [`DA_EV_Project.sql`](DA_EV_Project.sql)

<details>
<summary><b>Show query</b></summary>

Example query: top manufacturers by number of records.

```sql
SELECT make, COUNT(*) AS vehicles
FROM vehicles
GROUP BY make
ORDER BY vehicles DESC;
```

</details>

---

## 📁 Repository Structure

| File                                | Description                                       |
| ----------------------------------- | ------------------------------------------------- |
| `EV-Car-Population.zip`             | Dataset archive                                   |
| `ev_car_population_project.csv.zip` | Additional dataset archive                        |
| `EV_Project.ipynb`                  | Python notebook: cleaning + EDA                   |
| `DA_EV_Project.sql`                 | MySQL queries                                     |
| `Dashboard.jpeg`                    | Dashboard screenshot                              |
| `ev-dashboard-animated.gif`         | Animated dashboard preview                        |
| `banner.svg`, `kpi.svg`             | README banner and KPI cards                       |
| `ev-3d-scene.svg`                   | Animated 3D scene for the README                  |

> This repository does not include a Power BI `.pbix` file, credentials or a live connection configuration.

---

## 🛠️ Tools & Skills Used

`Python` · `Pandas` · `NumPy` · `Matplotlib` · `Seaborn` · `Jupyter Notebook` · `MySQL` · `Power BI` · `DAX` · `Data Cleaning` · `Data Visualisation`

---

## ▶️ How to Run (optional)

1. Extract a dataset archive and run `EV_Project.ipynb` (update the CSV path). It creates `output/ev_cleaned.csv`.
2. In MySQL Workbench, import the CSV into a table named `vehicles` (and prepare a `locations` table if you need county joins).
3. Run the queries in `DA_EV_Project.sql`.
4. In **Power BI Desktop**, connect to your MySQL database `ev_project` and build the visuals.

---

## 👤 Author

**Vaibhav D.** [GitHub](https://github.com/ddvaibhav)
