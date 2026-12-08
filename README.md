<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&height=220&text=EV%20Population%20Analytics&fontSize=46&fontAlignY=38&desc=Washington%20State%20Electric%20Vehicle%20Dashboard&descAlignY=60&color=0:020617,50:0F766E,100:22C55E&fontColor=FFFFFF&descSize=17&animation=fadeIn" alt="EV Population Analytics banner" />

[![Power BI Dashboard](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg)
[![Dataset](https://img.shields.io/badge/Dataset-EV%20Population-22C55E?style=for-the-badge)](https://github.com/ddvaibhav/EV_Cars/raw/main/EV-Car-Population.zip)
[![SQL](https://img.shields.io/badge/SQL-Analysis-2563EB?style=for-the-badge&logo=mysql&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql)
[![Python](https://img.shields.io/badge/Python-Notebook-3776AB?style=for-the-badge&logo=jupyter&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb)

</div>

---

## ⚡ Project Overview

An end-to-end analytics project exploring Washington State's electric vehicle population. Python is used to inspect and clean the dataset, MySQL to run analytical queries, and Power BI to present the results in a dashboard.

> **Dataset note:** this source records registered vehicles. In the SQL file, one vehicle row is treated as one record/sale for analysis; it should not be interpreted as verified sales transactions.

<div align="center">

**135,038 vehicle records · Washington State EV population**

</div>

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

## 🧰 Tools & Technologies Used

| Tool | How it is used in this project |
|:--|:--|
| **Python** | Pandas and NumPy for loading, cleaning, transforming, and validating the dataset; Matplotlib and Seaborn for exploratory analysis/visualization |
| **Jupyter Notebook** | Runs the Python workflow in [`EV_Project.ipynb`](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb) |
| **MySQL 8+** | Stores/query-ready vehicle and location data; [`DA_EV_Project.sql`](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql) contains analysis queries |
| **Power BI** | Connects to the MySQL database and presents report visuals, KPIs, and interactive filters |
| **DAX** | Defines report measures such as vehicle count, distinct makes/models, and average range |
| **GitHub** | Stores the notebook, SQL, dataset archives, dashboard preview, and documentation |

---

## 🔄 Data Pipeline: Python → MySQL → Power BI

```mermaid
flowchart LR
    A[Source EV CSV] --> B[Python: Pandas cleaning]
    B --> C[Cleaned CSV export]
    C --> D[MySQL Workbench: import into tables]
    D --> E[MySQL: SQL analysis]
    E --> F[Power BI: MySQL connector]
    F --> G[Model, DAX & dashboard]
```

### 1. Python → MySQL

The notebook reads the source CSV with Pandas, checks and cleans columns/values, checks duplicate vehicle IDs, creates fields such as `ev_type_short` and `range_category`, and saves the cleaned data to `output/ev_cleaned.csv`.

To load that output into MySQL:

1. Create/select the `ev_project` database (the SQL script creates it and runs `USE ev_project`).
2. In MySQL Workbench, use **Table Data Import Wizard** to import `output/ev_cleaned.csv` into a vehicle table named `vehicles`; confirm the column types and `dol_vehicle_id` field.
3. Import or create the location lookup table as `locations` if you want to run the location join queries. The SQL file expects `locations` to contain `postal_code`, `county`, and `state`.
4. Check the imported row count and column names before running the SQL script.

The notebook currently saves a CSV file; it does **not** contain a live Python-to-MySQL connector call. Workbench's CSV import is the documented bridge in this workflow.

### 2. MySQL → Power BI

To connect Power BI Desktop to the MySQL database:

1. Install the MySQL Connector/NET driver if Power BI prompts for it.
2. In Power BI Desktop, choose **Home → Get data → MySQL database**.
3. Enter the MySQL server (for a local installation, commonly `localhost:3306`) and database `ev_project`.
4. Choose **Import** to load a snapshot, or **DirectQuery** if supported and appropriate for your setup.
5. Sign in with your MySQL credentials, then select `vehicles` and, if available, `locations` in Navigator.
6. In Model view, relate the tables using `postal_code` if you use both tables. Validate data types and relationship cardinality.
7. Create measures and visuals, then use **Refresh** to reload imported data.

> **Repository accuracy:** the repository includes a dashboard image, notebook, dataset archives, and SQL file. It does not include a Power BI `.pbix` file, MySQL credentials, or a Python database connection script. The steps above explain how to reproduce the connections; they do not claim a saved live connection is included.

---

## 📊 Dashboard Preview & Metrics

| Metric | Value shown in project documentation |
|:--|--:|
| Total EVs | **135K** |
| Manufacturers | **36** |
| Models | **126** |
| Average electric range | **128.92 miles** |
| Leading manufacturer | **Tesla** |

The report explores manufacturer population, BEV/PHEV distribution, model-year trends, electric-range categories, and county distribution. Use the dashboard image and animated preview above to see the visuals.

### Manufacturer logos

<div align="center">

<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/tesla.png" width="72" alt="Tesla" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/nissan.png" width="72" alt="Nissan" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/chevrolet.png" width="72" alt="Chevrolet" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/ford.png" width="72" alt="Ford" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/bmw.png" width="72" alt="BMW" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/kia.png" width="72" alt="Kia" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/toyota.png" width="72" alt="Toyota" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/volkswagen.png" width="72" alt="Volkswagen" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/audi.png" width="72" alt="Audi" />&nbsp;
<img src="https://raw.githubusercontent.com/ddvaibhav/EV_Cars/main/volvo.png" width="72" alt="Volvo" />

</div>

---

## 🗄️ MySQL Analysis

The SQL script creates and selects the `ev_project` database and includes queries for:

- Total vehicle records
- Top manufacturers
- Average listed MSRP where available
- State and county analysis using a `vehicles`–`locations` join on `postal_code`
- Average electric range by manufacturer and EV type
- Manufacturer ranking, EV-type distribution, and yearly trend

> The SQL script expects `vehicles` and `locations` tables to have already been loaded. Table-creation/import instructions are described above.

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
2. Open `EV_Project.ipynb` and update its CSV path to the extracted dataset location.
3. Run the notebook to create the cleaned CSV under `output/ev_cleaned.csv`.
4. Import the cleaned CSV into MySQL Workbench as `vehicles`; prepare `locations` if you need the location-join queries.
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
