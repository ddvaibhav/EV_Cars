Show Image

Show Image



Power BI Python MySQL Dataset Show Image



Overview • Dashboard • Metrics • Pipeline • SQL • Files • Run it

⚡ Overview

An end-to-end analytics project exploring Washington State's electric vehicle population.

🐍 Python	🗄️ MySQL	📊 Power BI
Inspect, clean and explore the data	Query vehicle & location trends	Present KPIs, charts and filters

[!NOTE] The source data records registered vehicles. One row = one vehicle record. It should not be read as a verified sales transaction.

🎬 Dashboard Preview

Animated preview of the EV population dashboard

<sub>Click the animation to open the full dashboard screenshot · Download GIF</sub>

📈 Key Metrics
<table> <tr> <td align="center" width="20%"><h2>135K</h2><sub>🚗 EV Records</sub></td> <td align="center" width="20%"><h2>36</h2><sub>🏭 Manufacturers</sub></td> <td align="center" width="20%"><h2>126</h2><sub>🔖 Models</sub></td> <td align="center" width="20%"><h2>128.92 mi</h2><sub>🔋 Avg. Electric Range</sub></td> <td align="center" width="20%"><h2>Tesla</h2><sub>🥇 Leading Brand</sub></td> </tr> </table>

The dashboard covers manufacturer population, BEV/PHEV distribution, model-year trends, electric-range categories and county distribution.

🧰 Tech Stack

Show Image Show Image Show Image Show Image Show Image Show Image Show Image Show Image Show Image

Tool	Role
Python	Pandas & NumPy for loading, cleaning, transforming, validating; Matplotlib & Seaborn for EDA charts
Jupyter Notebook	Runs the workflow in EV_Project.ipynb
MySQL 8+	Query-ready vehicle & location data; analysis in DA_EV_Project.sql
Power BI + DAX	MySQL connector, data model, KPIs, interactive filters
🔄 Data Pipeline
Source EV CSV
Python: Pandas cleaning and EDA
output/ev_cleaned.csv
MySQL Workbench: CSV import
MySQL: SQL analysis
Power BI: MySQL connector
Data model, DAX and dashboard
1️⃣ Python data preparation

The notebook loads the CSV into a DataFrame and checks shape, columns, dtypes and summary statistics. It then:

standardizes column names
checks missing values and duplicate vehicle IDs
normalizes selected text columns
derives a short BEV / PHEV label and electric-range categories
exports the result to output/ev_cleaned.csv
2️⃣ Python EDA

Matplotlib / Seaborn charts focus on manufacturer counts and market share, electric range, EV type and model-year trends.

<table> <tr> <td align="center" width="25%"> <h3>🏭</h3> <b>Manufacturers</b><br /> <sub>Counts and market share by brand</sub> </td> <td align="center" width="25%"> <h3>🔋</h3> <b>Electric Range</b><br /> <sub>Range distribution and categories</sub> </td> <td align="center" width="25%"> <h3>⚡</h3> <b>EV Type</b><br /> <sub>BEV vs PHEV split</sub> </td> <td align="center" width="25%"> <h3>📅</h3> <b>Model Year</b><br /> <sub>Registration trends over time</sub> </td> </tr> </table>

<sub>📓 Open the EDA notebook to see every chart output</sub>

[!NOTE] The repository has one dashboard screenshot (shown in the preview above) and an animated version, not separate image files per chart. Open the notebook to see each chart output.

3️⃣ Python → MySQL

What the repo does today: the notebook writes a cleaned CSV. It does not call a MySQL connector. The documented bridge is MySQL Workbench's Table Data Import Wizard.

Run the notebook and locate output/ev_cleaned.csv.
In MySQL Workbench create/select the ev_project database (the SQL script also does this).
Import the CSV into a table named vehicles; confirm column names and types.
If you want location joins, prepare a locations table with postal_code, county, state.
Verify row count and columns, then run DA_EV_Project.sql.
🔌 Optional: write directly from Python to MySQL
4️⃣ MySQL → Power BI
Install MySQL Connector/NET if Power BI asks for it.
Home → Get data → MySQL database.
Server: localhost:3306 (typical local setup), database: ev_project.
Choose Import (in-memory copy) or DirectQuery if it suits your setup.
Authenticate, then select vehicles (and locations if used) in Navigator.
In Model view, relate tables on postal_code; check data types and cardinality.
Build visuals and refresh when the source changes.

[!IMPORTANT] The repo contains the notebook, SQL, dataset archives, dashboard image and animated preview. It does not contain a Power BI .pbix file, credentials or a live connection configuration. The steps above explain how to reproduce the pipeline.

🗄️ MySQL Analysis

DA_EV_Project.sql creates and selects ev_project, then runs queries for:

🔍 Query area	What it answers
Total vehicle records	How big is the dataset?
Top manufacturers	Who leads the market?
Average listed MSRP	Price level, where available
State & county analysis	Geographic spread via vehicles ⟕ locations on postal_code
Average electric range	By manufacturer and EV type
Ranking, EV-type mix, yearly trend	Competitive position and growth over time

The script expects vehicles and locations to be loaded already (see step 3️⃣).

📁 Project Files
text
EV_Cars/
├── 📊 Dashboard.jpeg                  # dashboard screenshot
├── 🎬 ev-dashboard-animated.gif       # animated preview
├── 🗄️ DA_EV_Project.sql               # MySQL analysis queries
├── 📓 EV_Project.ipynb                # Python cleaning + EDA
├── 📦 EV-Car-Population.zip           # dataset archive
└── 📦 ev_car_population_project.csv.zip  # additional dataset archive
File	Description
Dashboard.jpeg	Dashboard screenshot with charts
ev-dashboard-animated.gif	Animated dashboard preview
DA_EV_Project.sql	MySQL analysis queries
EV_Project.ipynb	Python cleaning & EDA notebook
EV-Car-Population.zip	Dataset archive
ev_car_population_project.csv.zip	Additional dataset archive
🚀 Run the Project
bash
git clone https://github.com/ddvaibhav/EV_Cars.git
cd EV_Cars
Step	Action
1	Extract a dataset archive
2	Open EV_Project.ipynb and update the CSV path
3	Run the notebook → creates output/ev_cleaned.csv
4	Import the CSV into MySQL as vehicles (or use the SQLAlchemy option); prepare locations if needed
5	Run DA_EV_Project.sql in MySQL Workbench
6	Connect Power BI Desktop to ev_project
🎯 Skills Demonstrated

Data Cleaning · Exploratory Data Analysis · SQL Joins & Aggregations · Data Modeling · DAX · Dashboard Design · Data Storytelling

⚡ Driving Insights. Powering an Electric Future.

⭐ If you found this project useful, consider giving it a star!

Show Image
