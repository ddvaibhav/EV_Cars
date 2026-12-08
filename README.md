<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&height=220&text=EV%20Population%20Analytics&fontSize=46&fontAlignY=38&desc=Washington%20State%20Electric%20Vehicle%20Dashboard&descAlignY=60&color=0:020617,50:0F766E,100:22C55E&fontColor=FFFFFF&descSize=17&animation=fadeIn" alt="EV Population Analytics banner" />

[![Power BI Dashboard](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg)
[![Dataset](https://img.shields.io/badge/Dataset-EV%20Population-22C55E?style=for-the-badge)](https://github.com/ddvaibhav/EV_Cars/raw/main/EV-Car-Population.zip)
[![SQL](https://img.shields.io/badge/SQL-Analysis-2563EB?style=for-the-badge&logo=mysql&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql)
[![Python](https://img.shields.io/badge/Python-Notebook-3776AB?style=for-the-badge&logo=jupyter&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb)

</div>

---

## ⚡ Project Overview

An end-to-end analytics project exploring Washington State's electric vehicle population. Python is used to inspect, clean, and explore the dataset; MySQL to query vehicle trends; and Power BI to present analytical results in a dashboard.

> **Dataset note:** the source records registered vehicles. One vehicle row is treated as one record in the project analysis; it should not be interpreted as a verified sales transaction.

---

## 🎬 Animated Dashboard Preview

<div align="center">

<a href="https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg">
  <img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/ev-dashboard-animated.gif" width="90%" alt="Animated preview of the EV population dashboard" />
</a>

<br />

<a href="https://github.com/ddvaibhav/EV_Cars/raw/main/ev-dashboard-animated.gif">Open or download the animated preview</a>

</div>

> Click the animation to view the dashboard screenshot.

---

## 🧰 Tools & Technologies

| Tool | How it is used |
|:--|:--|
| **Python** | Pandas and NumPy for loading, cleaning, transforming, and validating data; Matplotlib and Seaborn for exploratory charts |
| **Jupyter Notebook** | Runs the Python workflow in [`EV_Project.ipynb`](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb) |
| **MySQL 8+** | Stores/query-ready vehicle and location data; [`DA_EV_Project.sql`](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql) contains analysis queries |
| **Power BI** | Connects to MySQL and presents report visuals, KPIs, and interactive filters |
| **DAX** | Defines measures such as vehicle count, distinct makes/models, and average range |

---

## 🔄 Project Data Flow

```mermaid
flowchart LR
    A[Source EV CSV] --> B[Python: Pandas cleaning and EDA]
    B --> C[Cleaned CSV: output/ev_cleaned.csv]
    C --> D[MySQL Workbench: CSV import]
    D --> E[MySQL: SQL analysis]
    E --> F[Power BI: MySQL connector]
    F --> G[Data model, DAX and dashboard]
```

### 1. Python data preparation

The notebook loads the CSV into a Pandas DataFrame and examines its shape, columns, data types, and summary statistics. It standardizes column names, checks missing values and duplicate vehicle IDs, normalizes selected text columns, derives a short BEV/PHEV label and electric-range categories, and exports the cleaned dataset to `output/ev_cleaned.csv`.

### 2. Python EDA and charts

The notebook uses **Pandas `groupby` and aggregation** to summarize EV records by manufacturer and calculate total vehicles, distinct models, average electric range, average listed MSRP, and manufacturer market share. It sorts those results to compare the leading manufacturers. Matplotlib and Seaborn are imported for visual exploration and charting.

Useful EDA charts for these summaries include:

- **Horizontal bar chart:** vehicle counts by leading manufacturer.
- **Bar chart:** manufacturer market share.
- **Bar chart:** average electric range by EV type or manufacturer.
- **Year trend line:** vehicle record counts by model year.
- **EV type distribution:** BEV versus PHEV counts or percentages.

These charts are built from grouped summary DataFrames: aggregate first, sort or select the categories to display, then pass the category and metric columns to Matplotlib/Seaborn. The notebook's manufacturer summary is the source for the manufacturer and market-share comparisons; use the notebook to see its executed plots and outputs.

Example pattern:

```python
import matplotlib.pyplot as plt
import seaborn as sns

manufacturer_summary = (
    df.groupby("make", as_index=False)
      .agg(total_vehicles=("dol_vehicle_id", "count"))
      .sort_values("total_vehicles", ascending=False)
      .head(10)
)

sns.barplot(data=manufacturer_summary, x="total_vehicles", y="make", color="#16a34a")
plt.title("Top 10 EV Manufacturers")
plt.xlabel("Registered vehicles")
plt.ylabel("Manufacturer")
plt.tight_layout()
plt.show()
```

### 3. Python → MySQL

**What the repository currently does:** the notebook writes a cleaned CSV file. It does not contain a Python MySQL connector call. The documented import bridge is MySQL Workbench's **Table Data Import Wizard**:

1. Run the notebook and locate `output/ev_cleaned.csv`.
2. In MySQL Workbench, create/select the `ev_project` database. The SQL script also creates and selects this database.
3. Use **Table Data Import Wizard** to import the cleaned CSV into a table named `vehicles`; confirm column names and data types.
4. Prepare/import a `locations` table with `postal_code`, `county`, and `state` if you want to run the SQL location-join queries.
5. Verify the table row count and columns before running `DA_EV_Project.sql`.

#### Optional direct Python-to-MySQL connection

If you want Python to write the cleaned DataFrame directly to MySQL instead of importing a CSV through Workbench, install SQLAlchemy and a MySQL driver, then use a SQLAlchemy connection. Keep credentials in environment variables; do not commit passwords to the repository.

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

> This direct connector snippet is an optional reproducible method; it is not currently implemented in the checked-in notebook. For production workflows, define the MySQL table schema explicitly and avoid replacing tables if you need to preserve indexes, keys, or constraints.

### 4. MySQL → Power BI

1. Install the MySQL Connector/NET driver if Power BI requests it.
2. In Power BI Desktop, choose **Home → Get data → MySQL database**.
3. Enter your MySQL server (a local installation commonly uses `localhost:3306`) and database `ev_project`.
4. Select **Import** for an in-memory copy, or **DirectQuery** if supported and suitable for your setup.
5. Authenticate with your MySQL account and select `vehicles` and optionally `locations` in Navigator.
6. In Model view, relate tables by `postal_code` if using the location table; check data types and relationship cardinality.
7. Add DAX measures and visuals, then refresh the model when source data changes.

> **Repository accuracy:** this repository contains the notebook, SQL, dataset archives, dashboard image, and animated preview. It does not contain a Power BI `.pbix` file, database credentials, or an active connection configuration. The steps above describe how to reproduce the pipeline.

---

## 📊 Dashboard Preview & Metrics

| Metric | Value shown in project documentation |
|:--|--:|
| Total EV records | **135K** |
| Manufacturers | **36** |
| Models | **126** |
| Average electric range | **128.92 miles** |
| Leading manufacturer | **Tesla** |

The dashboard explores manufacturer population, BEV/PHEV distribution, model-year trends, electric-range categories, and county distribution.

---

## 🗄️ MySQL Analysis

The SQL script creates and selects the `ev_project` database and includes queries for:

- Total vehicle records
- Top manufacturers
- Average listed MSRP where available
- State and county analysis using a `vehicles`–`locations` join on `postal_code`
- Average electric range by manufacturer and EV type
- Manufacturer ranking, EV-type distribution, and yearly trend

> The SQL script expects `vehicles` and `locations` tables to have already been loaded. Table import steps are described above.

---

## 🧮 Example DAX Measures

After loading the `vehicles` table into Power BI, measures can use that table name:

```DAX
Total Vehicles =
COUNTROWS(vehicles)
```

```DAX
Distinct Manufacturers =
DISTINCTCOUNT(vehicles[make])
```

```DAX
Distinct Models =
DISTINCTCOUNT(vehicles[model])
```

```DAX
Average Electric Range =
AVERAGE(vehicles[electric_range])
```

---

## 📁 Project Files

| File | Description |
|:--|:--|
| [Dashboard.jpeg](https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg) | Dashboard screenshot |
| [Animated dashboard GIF](https://github.com/ddvaibhav/EV_Cars/blob/main/ev-dashboard-animated.gif) | Animated dashboard preview |
| [DA_EV_Project.sql](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql) | MySQL analysis queries |
| [EV_Project.ipynb](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb) | Python cleaning and exploratory analysis notebook |
| [EV-Car-Population.zip](https://github.com/ddvaibhav/EV_Cars/raw/main/EV-Car-Population.zip) | Dataset archive |
| [ev_car_population_project.csv.zip](https://github.com/ddvaibhav/EV_Cars/raw/main/ev_car_population_project.csv.zip) | Additional dataset archive |

---

## 🚀 Run the Project

1. Clone or download this repository and extract a dataset archive.
2. Open `EV_Project.ipynb` and update its CSV path to your extracted dataset location.
3. Run the notebook to clean the data, explore it, and create `output/ev_cleaned.csv`.
4. Import that CSV into MySQL Workbench as `vehicles` (or use the optional SQLAlchemy method); prepare `locations` if needed for location joins.
5. Run `DA_EV_Project.sql` in MySQL Workbench.
6. Connect Power BI Desktop to the `ev_project` MySQL database using the steps above.

```bash
git clone https://github.com/ddvaibhav/EV_Cars.git
cd EV_Cars
```

---

<div align="center">

### ⚡ Driving Insights. Powering an Electric Future.

<img src="https://capsule-render.vercel.app/api?type=waving&height=100&section=footer&color=0:22C55E,50:0F766E,100:020617" alt="Decorative green wave" />

</div>
