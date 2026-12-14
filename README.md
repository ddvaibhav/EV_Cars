<div align="center">

[![EV Population Analytics Banner](ev-banner-animated.svg)](Dashboard.jpeg)

# Washington EV Population Analytics

**From 135,000+ registration records to one interactive Power BI dashboard**

[![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](EV_Project.ipynb)
[![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)](EV_Project.ipynb)
[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](DA_EV_Project.sql)
[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](EV-Car-Population.zip)
[![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)](EV_Project.ipynb)

[Explore the Dashboard](#-dashboard) · [View the Analysis](EV_Project.ipynb) · [Browse SQL](DA_EV_Project.sql)

</div>

---

## <img src="https://api.iconify.design/mdi/lightning-bolt.svg?color=%2300C853" width="24" /> Project at a Glance

<table>
  <tr>
    <td align="center"><b>135K+</b><br/>Vehicle records</td>
    <td align="center"><b>36</b><br/>Manufacturers</td>
    <td align="center"><b>126</b><br/>Models</td>
    <td align="center"><b>128.92 mi</b><br/>Average electric range</td>
  </tr>
</table>

This end-to-end analytics project examines Washington State's registered electric vehicle population. Raw CSV data is cleaned and explored in Python, analysed with MySQL, and visualised through an interactive Power BI dashboard.

> [!IMPORTANT]
> The source dataset records **vehicle registrations**, not confirmed sales transactions. A single row represents one vehicle record.

---

## <img src="https://api.iconify.design/mdi/chart-timeline-variant.svg?color=%234479A1" width="24" /> Dashboard

<div align="center">

[![Animated Dashboard Preview](ev-dashboard-animated.gif)](Dashboard.jpeg)

*The animated preview is a quick tour; click it or open the full dashboard screenshot.*

</div>

### Dashboard insights

- Manufacturer population and market concentration
- Battery Electric Vehicle (BEV) vs. Plug-in Hybrid Electric Vehicle (PHEV) split
- Model-year registration trends
- Electric-range category distribution
- County-level vehicle concentration
- KPI cards for records, manufacturers, models, range and leading brand

<details>
<summary><b>Open the full dashboard screenshot</b></summary>

[![Power BI Dashboard](Dashboard.jpeg)](Dashboard.jpeg)

</details>

---

## <img src="https://api.iconify.design/mdi/cog-play.svg?color=%23F2C811" width="24" /> Data Pipeline

```mermaid
flowchart LR
    A[(EV CSV)] -->|Pandas cleaning| B[Clean Dataset]
    B -->|EDA & exports| C[(MySQL)]
    C -->|SQL queries| D[(Power BI)]
    D -->|DAX & visuals| E[Interactive Dashboard]

    style A fill:#0F172A,stroke:#22C55E,color:#fff
    style B fill:#0F172A,stroke:#22C55E,color:#fff
    style C fill:#0F172A,stroke:#4479A1,color:#fff
    style D fill:#0F172A,stroke:#F2C811,color:#fff
    style E fill:#0F172A,stroke:#F2C811,color:#fff
```

| Stage | Technology | Deliverable |
|:--|:--|:--|
| 1. Extract | CSV / Pandas | Raw Washington EV registration data |
| 2. Transform | Python / NumPy / Pandas | Cleaned columns, categories and derived fields |
| 3. Explore | Jupyter / Matplotlib / Seaborn | Distribution, trend and relationship analysis |
| 4. Analyse | MySQL 8+ | Ranking, aggregation and year/type comparisons |
| 5. Visualise | Power BI / DAX | Interactive KPI and chart dashboard |

---

## <img src="https://api.iconify.design/mdi/chart-box.svg?color=%2322C55E" width="24" /> Key Insights

<table>
  <tr>
    <td><b>Leading manufacturer</b><br/>Tesla records the largest vehicle population in the dataset.</td>
    <td><b>Driving range</b><br/>Average electric range is approximately <b>128.92 miles</b>.</td>
  </tr>
  <tr>
    <td><b>Coverage</b><br/>The cleaned dataset contains <b>135,038</b> records across <b>20 columns</b>.</td>
    <td><b>Vehicle variety</b><br/>The project covers <b>36 manufacturers</b> and <b>126 models</b>.</td>
  </tr>
</table>

---

## <img src="https://api.iconify.design/mdi/car-electric.svg?color=%2322C55E" width="24" /> Manufacturer Spotlight

<div align="center">

<img src="tesla.png" width="180" alt="Tesla" />
<img src="bmw.png" width="180" alt="BMW" />
<img src="audi.png" width="180" alt="Audi" />
<img src="kia.png" width="180" alt="Kia" />
<img src="nissan.png" width="180" alt="Nissan" />
<img src="ford.png" width="180" alt="Ford" />
<img src="chevrolet.png" width="180" alt="Chevrolet" />
<img src="toyota.png" width="180" alt="Toyota" />
<img src="volkswagen.png" width="180" alt="Volkswagen" />
<img src="volvo.png" width="180" alt="Volvo" />

</div>

---

## <img src="https://api.iconify.design/mdi/code-braces.svg?color=%234479A1" width="24" /> Python Workflow

<details>
<summary><b>Show the notebook workflow</b></summary>

The complete notebook is available at [`EV_Project.ipynb`](EV_Project.ipynb).

```python
import pandas as pd

# Load the Washington EV population data
df = pd.read_csv("ev_car_population_project.csv")

# Standardise columns for a consistent MySQL and Power BI schema
df.columns = (
    df.columns
      .str.strip()
      .str.lower()
      .str.replace(" ", "_")
)

# Clean invalid records and duplicates
df = df.drop_duplicates()
df = df.dropna(subset=["make", "model", "model_year"])

# Export the prepared dataset
df.to_csv("output/ev_cleaned.csv", index=False)
```

Notebook areas include data loading, shape and schema checks, missing-value analysis, descriptive statistics, manufacturer/model comparisons, EV-type distribution, range analysis and visualisation.

</details>

---

## <img src="https://api.iconify.design/mdi/database-search.svg?color=%234479A1" width="24" /> SQL Analysis

<details>
<summary><b>Show a representative query</b></summary>

The complete query set is available at [`DA_EV_Project.sql`](DA_EV_Project.sql).

```sql
SELECT
    make,
    COUNT(*) AS total_vehicle_records
FROM vehicles
GROUP BY make
ORDER BY total_vehicle_records DESC
LIMIT 10;
```

The SQL file also covers average range, EV-type share, yearly trends, manufacturer rankings, region analysis and MySQL table setup.

</details>

---

## <img src="https://api.iconify.design/mdi/folder-open.svg?color=%23F2C811" width="24" /> Repository Files

| File | Purpose |
|:--|:--|
| [`EV_Project.ipynb`](EV_Project.ipynb) | Python cleaning, EDA and visualisation notebook |
| [`DA_EV_Project.sql`](DA_EV_Project.sql) | MySQL setup and analysis queries |
| [`EV-Car-Population.zip`](EV-Car-Population.zip) | Power BI report package (`.pbix`) |
| [`ev_car_population_project.csv.zip`](ev_car_population_project.csv.zip) | Source Washington EV population data |
| [`Dashboard.jpeg`](Dashboard.jpeg) | Full dashboard screenshot |
| [`ev-dashboard-animated.gif`](ev-dashboard-animated.gif) | Animated dashboard preview |
| [`ev-banner-animated.svg`](ev-banner-animated.svg) | Animated README banner |
| [`ev-3d-scene.svg`](ev-3d-scene.svg) | Supplemental animated EV scene |
| [`kpi.svg`](kpi.svg) | Animated KPI visual |

> A live Power BI connection configuration and database credentials are not included.

---

## <img src="https://api.iconify.design/mdi/tools.svg?color=%2394A3B8" width="24" /> Tech Stack

`Python` · `Pandas` · `NumPy` · `Matplotlib` · `Seaborn` · `Jupyter Notebook` · `MySQL` · `Power BI` · `DAX` · `Data Cleaning` · `Data Visualisation`

---

## <img src="https://api.iconify.design/mdi/play-circle.svg?color=%2322C55E" width="24" /> Run the Project

1. Extract [`ev_car_population_project.csv.zip`](ev_car_population_project.csv.zip).
2. Open [`EV_Project.ipynb`](EV_Project.ipynb) and update the CSV path.
3. Run the notebook cells to clean and explore the data.
4. Import the prepared tables into MySQL using the schema in [`DA_EV_Project.sql`](DA_EV_Project.sql).
5. Open the Power BI report archive [`EV-Car-Population.zip`](EV-Car-Population.zip) and verify or create the database connection.

---

<div align="center">

### Built by **Vaibhav Dnyaneshwar Daspute**

[![GitHub](https://img.shields.io/badge/GitHub-ddvaibhav-181717?style=for-the-badge&logo=github)](https://github.com/ddvaibhav)

</div>
