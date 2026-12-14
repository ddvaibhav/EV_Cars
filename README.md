<div align="center">

![EV Population Analytics Banner](ev-banner-animated.svg)

# <img src="https://api.iconify.design/mdi/lightning-bolt-circle.svg?color=%2300C853" width="38" /> Washington EV Population Analytics

### **From 135,000+ registrations to an interactive Power BI story**

[![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](EV_Project.ipynb)
[![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)](EV_Project.ipynb)
[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](DA_EV_Project.sql)
[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](EV-Car-Population.zip)
[![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)](EV_Project.ipynb)

[![Dashboard](https://img.shields.io/badge/Explore-Dashboard-7C3AED?style=flat-square)](#-interactive-dashboard)
[![Insights](https://img.shields.io/badge/View-Insights-059669?style=flat-square)](#-key-insights)
[![Workflow](https://img.shields.io/badge/Open-Workflow-0891B2?style=flat-square)](#-project-workflow)
[![Files](https://img.shields.io/badge/Browse-Files-EF4444?style=flat-square)](#-repository-files)

</div>

> [!IMPORTANT]
> This dataset represents **Washington vehicle registration records**, not confirmed sales transactions. One row corresponds to one registered vehicle record.

<br>

## <img src="https://api.iconify.design/mdi/chart-box-multiple.svg?color=%2322C55E" width="28" /> Project at a Glance

<div align="center">
<img src="kpi.svg" alt="Key EV analytics metrics" width="100%" />
</div>

<table>
  <tr>
    <td align="center" width="25%"><img src="https://api.iconify.design/mdi/car-electric.svg?color=%2322C55E" width="32"><br><b><font color="#22C55E">135,038</font></b><br>Vehicle records</td>
    <td align="center" width="25%"><img src="https://api.iconify.design/mdi/car-cog.svg?color=%234479A1" width="32"><br><b><font color="#4479A1">36</font></b><br>Manufacturers</td>
    <td align="center" width="25%"><img src="https://api.iconify.design/mdi/car-info.svg?color=%23F59E0B" width="32"><br><b><font color="#F59E0B">126</font></b><br>Vehicle models</td>
    <td align="center" width="25%"><img src="https://api.iconify.design/mdi/road-variant.svg?color=%238B5CF6" width="32"><br><b><font color="#8B5CF6">128.92 mi</font></b><br>Average range</td>
  </tr>
</table>

This end-to-end analytics project transforms raw Washington EV registration data into actionable insights. **Python and Pandas** handle cleaning and exploration, **MySQL** supports structured analysis, and **Power BI** presents the findings through an interactive dashboard.

---

## <img src="https://api.iconify.design/mdi/image-multiple.svg?color=%234479A1" width="28" /> Interactive Dashboard

<div align="center">

[![Power BI Dashboard](ev-dashboard-animated.gif)](Dashboard.jpeg)

<sub>Click the preview to open the full-resolution dashboard image.</sub>

</div>

### <img src="https://api.iconify.design/mdi/chart-donut.svg?color=%23F59E0B" width="22" /> Dashboard coverage

<details open>
<summary><b>🚗 Explore Manufacturer & EV Technology</b></summary>

Compare leading manufacturers, BEV/PHEV mix and model-level registration concentration.

</details>

<details>
<summary><b>📈 Explore Registration Trends & Electric Range</b></summary>

Review growth by model year and see how vehicles distribute across electric-range categories.

</details>

<details>
<summary><b>📍 Explore Geography & Executive KPIs</b></summary>

Find county and location concentration alongside records, manufacturers, models, average range and the leading brand.

</details>

---

## <img src="https://api.iconify.design/mdi/lightbulb-on.svg?color=%23F2C811" width="28" /> Key Insights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>🏆 Market Leader</h3>
      <b>Tesla</b> has the largest vehicle population in the cleaned dataset.
    </td>
    <td width="50%" valign="top">
      <h3>🛣️ Driving Range</h3>
      The average reported electric range is <b>128.92 miles</b>.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>📊 Data Coverage</h3>
      The prepared dataset contains <b>135,038 records</b> with <b>20 columns</b>.
    </td>
    <td width="50%" valign="top">
      <h3>🚙 Vehicle Variety</h3>
      The analysis includes <b>36 manufacturers</b> and <b>126 models</b>.
    </td>
  </tr>
</table>

---

## <img src="https://api.iconify.design/mdi/sitemap.svg?color=%2322C55E" width="28" /> Project Workflow

```mermaid
flowchart LR
    A[("🗂️ Raw CSV")] -->|"Pandas cleaning"| B["✨ Clean Dataset"]
    B -->|"EDA and exports"| C[("🐬 MySQL")]
    C -->|"SQL analysis"| D[("📊 Power BI")]
    D -->|"DAX and visuals"| E["⚡ Interactive Dashboard"]

    style A fill:#0F172A,stroke:#22C55E,color:#fff
    style B fill:#0F172A,stroke:#22C55E,color:#fff
    style C fill:#0F172A,stroke:#4479A1,color:#fff
    style D fill:#0F172A,stroke:#F2C811,color:#fff
    style E fill:#0F172A,stroke:#F2C811,color:#fff
```

| Stage | Technology | Outcome |
|:--|:--|:--|
| 🗂️ **1. Extract** | CSV + Pandas | Washington EV registration data |
| 🧹 **2. Transform** | Python, NumPy, Pandas | Cleaned columns and derived categories |
| 🔎 **3. Explore** | Jupyter, Matplotlib, Seaborn | Distribution, trend and relationship analysis |
| 🐬 **4. Analyse** | MySQL 8+ | Rankings, aggregations and EV comparisons |
| 📊 **5. Visualise** | Power BI + DAX | Executive KPIs and interactive reports |

---

## <img src="https://api.iconify.design/mdi/code-braces-box.svg?color=%234479A1" width="28" /> Python Analysis

<details>
<summary><h3 style="display:inline">🐍 View the notebook workflow</h3></summary>

The complete workflow is in [`EV_Project.ipynb`](EV_Project.ipynb).

```python
import pandas as pd

# Load the source dataset
df = pd.read_csv("ev_car_population_project.csv")

# Standardise the schema
df.columns = (
    df.columns
      .str.strip()
      .str.lower()
      .str.replace(" ", "_")
)

# Remove duplicate or incomplete core records
df = df.drop_duplicates()
df = df.dropna(subset=["make", "model", "model_year"])

# Export the clean dataset
df.to_csv("output/ev_cleaned.csv", index=False)
```

The notebook covers loading, shape and schema checks, missing values, descriptive statistics, manufacturer and model comparisons, EV-type distribution, electric-range analysis and chart generation.

</details>

---

## <img src="https://api.iconify.design/mdi/database-search.svg?color=%234479A1" width="28" /> SQL Analysis

<details>
<summary><h3 style="display:inline">🐬 View a representative query</h3></summary>

The complete query set is in [`DA_EV_Project.sql`](DA_EV_Project.sql).

```sql
SELECT
    make,
    COUNT(*) AS total_vehicle_records
FROM vehicles
GROUP BY make
ORDER BY total_vehicle_records DESC
LIMIT 10;
```

The SQL file also includes table setup, average-range calculations, EV-type shares, yearly trends, manufacturer rankings and geographic analysis.

</details>

---

## <img src="https://api.iconify.design/mdi/folder-star.svg?color=%23F2C811" width="28" /> Repository Files

| File | Description |
|:--|:--|
| [`EV_Project.ipynb`](EV_Project.ipynb) | Python cleaning, EDA and visualisation notebook |
| [`DA_EV_Project.sql`](DA_EV_Project.sql) | MySQL schema and analytical queries |
| [`EV-Car-Population.zip`](EV-Car-Population.zip) | Power BI report package (`.pbix`) |
| [`ev_car_population_project.csv.zip`](ev_car_population_project.csv.zip) | Source Washington EV population data |
| [`Dashboard.jpeg`](Dashboard.jpeg) | Full-resolution dashboard screenshot |
| [`ev-dashboard-animated.gif`](ev-dashboard-animated.gif) | Animated dashboard preview |
| [`ev-banner-animated.svg`](ev-banner-animated.svg) | Animated README header |
| [`ev-3d-scene.svg`](ev-3d-scene.svg) | Supplemental animated EV scene |
| [`kpi.svg`](kpi.svg) | Animated KPI visual |

> [!NOTE]
> Live Power BI connection settings and database credentials are intentionally not included.

---

## <img src="https://api.iconify.design/mdi/tools.svg?color=%2394A3B8" width="28" /> Technology Stack

<p>
<img src="https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white" />
<img src="https://img.shields.io/badge/Pandas-150458?style=flat-square&logo=pandas&logoColor=white" />
<img src="https://img.shields.io/badge/NumPy-013243?style=flat-square&logo=numpy&logoColor=white" />
<img src="https://img.shields.io/badge/Jupyter-F37626?style=flat-square&logo=jupyter&logoColor=white" />
<img src="https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white" />
<img src="https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logo=powerbi&logoColor=black" />
<img src="https://img.shields.io/badge/DAX-2E7D32?style=flat-square&logo=microsoft&logoColor=white" />
</p>

**Core skills:** Data cleaning · Exploratory analysis · SQL modelling · Statistical summaries · Data visualisation · Dashboard design

---

## <img src="https://api.iconify.design/mdi/play-speed.svg?color=%2322C55E" width="28" /> Run the Project

1. ⬇️ Extract [`ev_car_population_project.csv.zip`](ev_car_population_project.csv.zip).
2. 🐍 Open [`EV_Project.ipynb`](EV_Project.ipynb) and update the CSV path if required.
3. ▶️ Run the notebook cells to clean and explore the data.
4. 🐬 Import the prepared data using [`DA_EV_Project.sql`](DA_EV_Project.sql).
5. 📊 Open [`EV-Car-Population.zip`](EV-Car-Population.zip) in Power BI and configure the database connection.

---

<div align="center">

### 🌱 Built by **Vaibhav Dnyaneshwar Daspute**

[![GitHub](https://img.shields.io/badge/GitHub-ddvaibhav-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/ddvaibhav)

</div>
