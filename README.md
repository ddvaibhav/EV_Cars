<div align="center">

<img src="https://capsule-render.vercel.app/api?type=venom&height=260&text=EV%20Population%20Analytics&fontSize=48&fontAlignY=40&desc=Washington%20State%20Electric%20Vehicle%20Dashboard&descAlignY=62&color=0:020617,50:0F766E,100:22C55E&fontColor=FFFFFF&descSize=18&animation=fadeIn" alt="EV Population Analytics banner" />

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&pause=1200&color=22C55E&center=true&vCenter=true&width=720&lines=Python+%E2%86%92+MySQL+%E2%86%92+Power+BI;Clean.+Query.+Visualize.;Driving+insights+from+EV+registrations" alt="Typing animation" />

<br />

[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg)
[![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20Seaborn-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb)
[![MySQL](https://img.shields.io/badge/MySQL-8%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql)
[![Dataset](https://img.shields.io/badge/Dataset-EV%20Population-22C55E?style=for-the-badge)](https://github.com/ddvaibhav/EV_Cars/raw/main/EV-Car-Population.zip)
![Status](https://img.shields.io/badge/Status-Complete-0F766E?style=for-the-badge)

<br />

[**Overview**](#-overview) •
[**Dashboard**](#-dashboard-preview) •
[**Metrics**](#-key-metrics) •
[**Pipeline**](#-data-pipeline) •
[**SQL**](#%EF%B8%8F-mysql-analysis) •
[**Files**](#-project-files) •
[**Run it**](#-run-the-project)

</div>

---

## ⚡ Overview

An end-to-end analytics project exploring **Washington State's electric vehicle population**.

| 🐍 Python | 🗄️ MySQL | 📊 Power BI |
|:--:|:--:|:--:|
| Inspect, clean and explore the data | Query vehicle & location trends | Present KPIs, charts and filters |

> [!NOTE]
> The source data records **registered vehicles**. One row = one vehicle record. It should **not** be read as a verified sales transaction.

---

## 🎬 Dashboard Preview

<div align="center">

<a href="https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg">
  <img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/ev-dashboard-animated.gif" width="90%" alt="Animated preview of the EV population dashboard" />
</a>

<sub>Click the animation to open the full dashboard screenshot · <a href="https://github.com/ddvaibhav/EV_Cars/raw/main/ev-dashboard-animated.gif">Download GIF</a></sub>

</div>

---

## 📈 Key Metrics

<div align="center">

<table>
  <tr>
    <td align="center" width="20%"><h2>135K</h2><sub>🚗 EV Records</sub></td>
    <td align="center" width="20%"><h2>36</h2><sub>🏭 Manufacturers</sub></td>
    <td align="center" width="20%"><h2>126</h2><sub>🔖 Models</sub></td>
    <td align="center" width="20%"><h2>128.92 mi</h2><sub>🔋 Avg. Electric Range</sub></td>
    <td align="center" width="20%"><h2>Tesla</h2><sub>🥇 Leading Brand</sub></td>
  </tr>
</table>

</div>

The dashboard covers manufacturer population, BEV/PHEV distribution, model-year trends, electric-range categories and county distribution.

---

## 🧰 Tech Stack

<div align="center">

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=flat-square&logo=pandas&logoColor=white)
![NumPy](https://img.shields.io/badge/NumPy-013243?style=flat-square&logo=numpy&logoColor=white)
![Matplotlib](https://img.shields.io/badge/Matplotlib-11557C?style=flat-square)
![Seaborn](https://img.shields.io/badge/Seaborn-4C8CBF?style=flat-square)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=flat-square&logo=jupyter&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-0F766E?style=flat-square)

</div>

| Tool | Role |
|:--|:--|
| **Python** | Pandas & NumPy for loading, cleaning, transforming, validating; Matplotlib & Seaborn for EDA charts |
| **Jupyter Notebook** | Runs the workflow in [`EV_Project.ipynb`](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb) |
| **MySQL 8+** | Query-ready vehicle & location data; analysis in [`DA_EV_Project.sql`](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql) |
| **Power BI + DAX** | MySQL connector, data model, KPIs, interactive filters |

---

## 🔄 Data Pipeline

```mermaid
flowchart LR
    A[Source EV CSV] --> B[Python: Pandas cleaning and EDA]
    B --> C[output/ev_cleaned.csv]
    C --> D[MySQL Workbench: CSV import]
    D --> E[MySQL: SQL analysis]
    E --> F[Power BI: MySQL connector]
    F --> G[Data model, DAX and dashboard]

    style A fill:#020617,color:#fff,stroke:#22C55E
    style C fill:#0F766E,color:#fff,stroke:#22C55E
    style G fill:#22C55E,color:#020617,stroke:#020617
```

### 1️⃣ Python data preparation

The notebook loads the CSV into a DataFrame and checks shape, columns, dtypes and summary statistics. It then:

- standardizes column names
- checks missing values and duplicate vehicle IDs
- normalizes selected text columns
- derives a short **BEV / PHEV** label and **electric-range categories**
- exports the result to `output/ev_cleaned.csv`

### 2️⃣ Python EDA

Matplotlib / Seaborn charts focus on manufacturer counts and market share, electric range, EV type and model-year trends.

<div align="center">

<table>
  <tr>
    <td align="center" width="25%">
      <h3>🏭</h3>
      <b>Manufacturers</b><br />
      <sub>Counts and market share by brand</sub>
    </td>
    <td align="center" width="25%">
      <h3>🔋</h3>
      <b>Electric Range</b><br />
      <sub>Range distribution and categories</sub>
    </td>
    <td align="center" width="25%">
      <h3>⚡</h3>
      <b>EV Type</b><br />
      <sub>BEV vs PHEV split</sub>
    </td>
    <td align="center" width="25%">
      <h3>📅</h3>
      <b>Model Year</b><br />
      <sub>Registration trends over time</sub>
    </td>
  </tr>
</table>

<sub><a href="https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb">📓 Open the EDA notebook to see every chart output</a></sub>

</div>

> [!NOTE]
> The repository has one dashboard screenshot (shown in the preview above) and an animated version, not separate image files per chart. Open the notebook to see each chart output.

### 3️⃣ Python → MySQL

**What the repo does today:** the notebook writes a cleaned CSV. It does not call a MySQL connector. The documented bridge is MySQL Workbench's **Table Data Import Wizard**.

1. Run the notebook and locate `output/ev_cleaned.csv`.
2. In MySQL Workbench create/select the `ev_project` database (the SQL script also does this).
3. Import the CSV into a table named `vehicles`; confirm column names and types.
4. If you want location joins, prepare a `locations` table with `postal_code`, `county`, `state`.
5. Verify row count and columns, then run `DA_EV_Project.sql`.

<details>
<summary><b>🔌 Optional: write directly from Python to MySQL</b></summary>

<br />

Install SQLAlchemy and a MySQL driver. Keep credentials in environment variables and never commit passwords.

```bash
pip install sqlalchemy pymysql
```

```python
import os
from sqlalchemy import create_engine

user = os.environ["MYSQL_USER"]
password = os.environ["MYSQL_PASSWORD"]
host = os.getenv("MYSQL_HOST", "localhost")
port = os.getenv("MYSQL_PORT", "3306")
database = "ev_project"

engine = create_engine(
    f"mysql+pymysql://{user}:{password}@{host}:{port}/{database}"
)

# `df` is the cleaned DataFrame created in the notebook.
df.to_sql("vehicles", con=engine, if_exists="replace", index=False, chunksize=1000)
```

> [!WARNING]
> This snippet is optional and **not implemented in the checked-in notebook**. For production, define the table schema explicitly and avoid `if_exists="replace"` if you need to keep indexes, keys or constraints.

</details>

### 4️⃣ MySQL → Power BI

1. Install **MySQL Connector/NET** if Power BI asks for it.
2. **Home → Get data → MySQL database**.
3. Server: `localhost:3306` (typical local setup), database: `ev_project`.
4. Choose **Import** (in-memory copy) or **DirectQuery** if it suits your setup.
5. Authenticate, then select `vehicles` (and `locations` if used) in Navigator.
6. In Model view, relate tables on `postal_code`; check data types and cardinality.
7. Build visuals and refresh when the source changes.

> [!IMPORTANT]
> The repo contains the notebook, SQL, dataset archives, dashboard image and animated preview. It does **not** contain a Power BI `.pbix` file, credentials or a live connection configuration. The steps above explain how to reproduce the pipeline.

---

## 🗄️ MySQL Analysis

`DA_EV_Project.sql` creates and selects `ev_project`, then runs queries for:

| 🔍 Query area | What it answers |
|:--|:--|
| Total vehicle records | How big is the dataset? |
| Top manufacturers | Who leads the market? |
| Average listed MSRP | Price level, where available |
| State & county analysis | Geographic spread via `vehicles` ⟕ `locations` on `postal_code` |
| Average electric range | By manufacturer and EV type |
| Ranking, EV-type mix, yearly trend | Competitive position and growth over time |

> The script expects `vehicles` and `locations` to be loaded already (see step 3️⃣).

---

## 📁 Project Files

```text
EV_Cars/
├── 📊 Dashboard.jpeg                  # dashboard screenshot
├── 🎬 ev-dashboard-animated.gif       # animated preview
├── 🗄️ DA_EV_Project.sql               # MySQL analysis queries
├── 📓 EV_Project.ipynb                # Python cleaning + EDA
├── 📦 EV-Car-Population.zip           # dataset archive
└── 📦 ev_car_population_project.csv.zip  # additional dataset archive
```

| File | Description |
|:--|:--|
| [Dashboard.jpeg](https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg) | Dashboard screenshot with charts |
| [ev-dashboard-animated.gif](https://github.com/ddvaibhav/EV_Cars/blob/main/ev-dashboard-animated.gif) | Animated dashboard preview |
| [DA_EV_Project.sql](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql) | MySQL analysis queries |
| [EV_Project.ipynb](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb) | Python cleaning & EDA notebook |
| [EV-Car-Population.zip](https://github.com/ddvaibhav/EV_Cars/raw/main/EV-Car-Population.zip) | Dataset archive |
| [ev_car_population_project.csv.zip](https://github.com/ddvaibhav/EV_Cars/raw/main/ev_car_population_project.csv.zip) | Additional dataset archive |

---

## 🚀 Run the Project

```bash
git clone https://github.com/ddvaibhav/EV_Cars.git
cd EV_Cars
```

| Step | Action |
|:--:|:--|
| **1** | Extract a dataset archive |
| **2** | Open `EV_Project.ipynb` and update the CSV path |
| **3** | Run the notebook → creates `output/ev_cleaned.csv` |
| **4** | Import the CSV into MySQL as `vehicles` (or use the SQLAlchemy option); prepare `locations` if needed |
| **5** | Run `DA_EV_Project.sql` in MySQL Workbench |
| **6** | Connect Power BI Desktop to `ev_project` |

---

## 🎯 Skills Demonstrated

`Data Cleaning` · `Exploratory Data Analysis` · `SQL Joins & Aggregations` · `Data Modeling` · `DAX` · `Dashboard Design` · `Data Storytelling`

---

<div align="center">

### ⚡ Driving Insights. Powering an Electric Future.

⭐ If you found this project useful, consider giving it a star!

<img src="https://capsule-render.vercel.app/api?type=waving&height=110&section=footer&color=0:22C55E,50:0F766E,100:020617" alt="Decorative green wave" />

</div>
