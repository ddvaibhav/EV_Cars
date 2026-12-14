<p align="center">
  <img src="assets/banner.svg" alt="Washington EV Population: Python, MySQL and Power BI" width="100%">
</p>

<p align="center">
  <img alt="Python" src="https://img.shields.io/badge/Python-Pandas%20%7C%20NumPy-17445C?style=flat-square&logo=python&logoColor=white">
  <img alt="Jupyter" src="https://img.shields.io/badge/Jupyter-EDA-17445C?style=flat-square&logo=jupyter&logoColor=white">
  <img alt="MySQL" src="https://img.shields.io/badge/MySQL-8%2B-17445C?style=flat-square&logo=mysql&logoColor=white">
  <img alt="Power BI" src="https://img.shields.io/badge/Power%20BI-DAX-17445C?style=flat-square&logo=powerbi&logoColor=white">
</p>

<p align="center">
  <b>An end-to-end look at electric vehicles registered in Washington State.</b><br>
  Clean the data in Python, query it in MySQL, present it in Power BI.
</p>

<p align="center">
  <a href="#dashboard">Dashboard</a> &nbsp;|&nbsp;
  <a href="#key-numbers">Key numbers</a> &nbsp;|&nbsp;
  <a href="#pipeline">Pipeline</a> &nbsp;|&nbsp;
  <a href="#sql-analysis">SQL</a> &nbsp;|&nbsp;
  <a href="#run-it">Run it</a>
</p>

<p align="center">
  <a href="https://claude.ai/artifact/21ZgX3dDAfw8JV4h5WcAZd">
    <img src="assets/ev-3d-scene.svg" alt="Animated 3D scene: an electric car drives past charging posts while a lightning bolt spins overhead" width="100%">
  </a>
  <br>
  <sub>Click the scene to open the fully interactive 3D version in your browser.</sub>
</p>

> [!NOTE]
> The source data records **registered vehicles**. One row is one vehicle record. Do not read it as a verified sales transaction.

---

## Dashboard

<p align="center">
  <a href="Dashboard.jpeg">
    <img src="ev-dashboard-animated.gif" alt="Animated preview of the EV population dashboard" width="92%">
  </a>
  <br>
  <sub>Click the animation to open the full-size screenshot.</sub>
</p>

The dashboard covers manufacturer population, BEV and PHEV distribution, model-year trends, electric-range categories and county distribution.

## Key numbers

| 135K | 36 | 126 | 128.92 mi | Tesla |
|:---:|:---:|:---:|:---:|:---:|
| vehicle records | manufacturers | models | average electric range | leading brand |

---

## Pipeline

<p align="center">
  <img src="assets/pipeline.svg" alt="Pipeline: source CSV, Python, ev_cleaned.csv, manual import into MySQL, then SQL analysis and Power BI" width="100%">
</p>

The notebook writes a cleaned CSV and does not connect to MySQL itself. The handoff is the dashed step: MySQL Workbench's Table Data Import Wizard.

<details>
<summary><b>1. Python data preparation</b> (<code>EV_Project.ipynb</code>)</summary>

<br>

The notebook loads the CSV into a DataFrame and checks shape, columns, dtypes and summary statistics. It then:

- standardizes column names
- checks missing values and duplicate vehicle IDs
- normalizes selected text columns
- derives a short BEV / PHEV label and electric-range categories
- exports the result to `output/ev_cleaned.csv`

</details>

<details>
<summary><b>2. Python exploratory analysis</b></summary>

<br>

Matplotlib and Seaborn charts cover four questions:

| Topic | What the charts show |
|---|---|
| Manufacturers | Counts and market share by brand |
| Electric range | Range distribution and categories |
| EV type | BEV vs PHEV split |
| Model year | Registration trends over time |

The repository holds one dashboard screenshot and its animated version, not separate image files per chart. Open the notebook to see each chart output.

</details>

<details>
<summary><b>3. Python to MySQL</b></summary>

<br>

1. Run the notebook and find `output/ev_cleaned.csv`.
2. In MySQL Workbench, create or select the `ev_project` database. The SQL script also does this.
3. Import the CSV into a table named `vehicles`. Confirm column names and types.
4. For location joins, prepare a `locations` table with `postal_code`, `county` and `state`.
5. Check the row count and columns, then run `DA_EV_Project.sql`.

**Optional: write straight from Python.** Replace the Workbench import with a few lines in the notebook. Keep credentials in environment variables, never in the notebook.

```python
import os
import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    f"mysql+pymysql://{os.environ['MYSQL_USER']}:{os.environ['MYSQL_PASSWORD']}"
    f"@localhost:3306/ev_project"
)

df = pd.read_csv("output/ev_cleaned.csv")
df.to_sql("vehicles", engine, if_exists="replace", index=False, chunksize=5000)
```

This needs `pip install sqlalchemy pymysql`.

</details>

<details>
<summary><b>4. MySQL to Power BI</b></summary>

<br>

1. Install MySQL Connector/NET if Power BI asks for it.
2. Choose **Home, Get data, MySQL database**.
3. Server `localhost:3306` (typical local setup), database `ev_project`.
4. Pick **Import** (in-memory copy) or **DirectQuery**, whichever suits your setup.
5. Authenticate, then select `vehicles` (and `locations` if used) in Navigator.
6. In Model view, relate the tables on `postal_code`. Check data types and cardinality.
7. Build visuals, and refresh when the source changes.

</details>

> [!IMPORTANT]
> The repository contains the notebook, SQL, dataset archives, dashboard image and animated preview. It does **not** contain a Power BI `.pbix` file, credentials or a live connection configuration. The steps above explain how to reproduce the pipeline.

---

## SQL analysis

`DA_EV_Project.sql` creates and selects `ev_project`, then answers these questions. It expects `vehicles` and `locations` to be loaded first.

| Question | Query area |
|---|---|
| How big is the dataset? | Total vehicle records |
| Who leads the market? | Top manufacturers |
| What is the price level, where listed? | Average listed MSRP |
| Where are the vehicles? | State and county analysis, joining `vehicles` to `locations` on `postal_code` |
| How far do they go? | Average electric range by manufacturer and EV type |
| How is the market moving? | Ranking, EV-type mix and yearly trend |

---

## Project files

```text
EV_Cars/
├── assets/
│   ├── banner.svg                     # README banner
│   ├── ev-3d-scene.svg                # animated 3D scene
│   └── pipeline.svg                   # pipeline graphic
├── Dashboard.jpeg                     # dashboard screenshot
├── ev-dashboard-animated.gif          # animated preview
├── DA_EV_Project.sql                  # MySQL analysis queries
├── EV_Project.ipynb                   # Python cleaning and EDA
├── EV-Car-Population.zip              # dataset archive
└── ev_car_population_project.csv.zip  # additional dataset archive
```

## Run it

```bash
git clone https://github.com/ddvaibhav/EV_Cars.git
cd EV_Cars
```

1. Extract a dataset archive.
2. Open `EV_Project.ipynb` and update the CSV path.
3. Run the notebook. It creates `output/ev_cleaned.csv`.
4. Import the CSV into MySQL as `vehicles`, or use the SQLAlchemy option above. Prepare `locations` if you need it.
5. Run `DA_EV_Project.sql` in MySQL Workbench.
6. Connect Power BI Desktop to `ev_project`.

## Skills demonstrated

Data cleaning, exploratory data analysis, SQL joins and aggregations, data modeling, DAX, dashboard design and data storytelling.

<p align="center">
  <sub>If this project helped you, a star on the repo is appreciated.</sub>
</p>
