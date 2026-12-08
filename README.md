&#x20;\<div align="center">



# ⚡ EV Population Analytics Dashboard

**End-to-end Data Analytics Project | Washington State Electric Vehicle Population**



\




\</div>

---

## 🎯 Project Overview

This project analyses the **Washington State Electric Vehicle Population dataset** to understand EV adoption, manufacturer performance, vehicle distribution, electric range and vehicle type composition.

The dashboard transforms raw EV data into meaningful insights using Power Query, DAX calculations, KPI development and interactive Power BI visualizations.

> 👀 You don't need to open the `.pbix` file to understand this project. The important metrics, charts and insights are presented below.

---

## 🔄 Project Workflow

```text
EV Dataset  ──►  Power Query  ──►  Data Analysis  ──►  DAX  ──►  Power BI
 Raw Data       Clean & Transform    Explore Data     KPIs      Dashboard
```

| Step | Tool              | What was done                                      |
| ---- | ----------------- | -------------------------------------------------- |
| 1    | **Dataset**       | Imported Washington State EV population data       |
| 2    | **Power Query**   | Cleaned, transformed and prepared columns          |
| 3    | **Data Analysis** | Explored manufacturers, models and EV types        |
| 4    | **DAX**           | Created KPI measures and calculations              |
| 5    | **Power BI**      | Developed interactive dashboard and visualizations |

---

## 📌 Key Metrics (KPIs)

\<div align="center">



\</div>

| KPI                    |                Value |
| ---------------------- | -------------------: |
| Total EVs              |             **135K** |
| Total Manufacturers    |               **36** |
| Total Models           |              **126** |
| Average Electric Range |     **128.92 Miles** |
| Top Manufacturer       |            **Tesla** |
| Region                 | **Washington State** |

---

## 📈 Dashboard Visualizations

\<div align="center">

### 🚘 Top EV Manufacturers



### 🔋 BEV vs PHEV Distribution



### 📅 EV Population by Model Year



### ⚡ Electric Range Distribution



### 🗺️ County-wise EV Distribution



\</div>

---

## 🔍 Key Insights

\<details open> \<summary>\<b>🏭 Manufacturer Analysis\</b>\</summary>

- Tesla is the leading manufacturer in the displayed comparison.
- The dashboard compares the top 10 manufacturers by EV population.
- A total of 36 manufacturers are represented in the displayed KPI.

\</details>

\<details> \<summary>\<b>🔋 Electric Vehicle Type Analysis\</b>\</summary>

- **BEV:** 104K (76.93%)
- **PHEV:** 31K (23.07%)
- BEVs account for the larger share of the displayed EV population.

\</details>

\<details> \<summary>\<b>📅 Model Year Analysis\</b>\</summary>

- EV population shows noticeable growth in the later model years displayed.
- The final point in the displayed trend shows a decline.
- Model year slicers allow further exploration.

\</details>

\<details> \<summary>\<b>⚡ Electric Range Analysis\</b>\</summary>

- Vehicles are grouped into Short, Medium, Long and Very Long range categories.
- Short and Long categories are prominent in the displayed chart.
- Average electric range is 128.92 miles in the preview.

\</details>

\<details> \<summary>\<b>🗺️ Geographic Analysis\</b>\</summary>

- County-level analysis helps explore the distribution of EVs across Washington State.
- Geographic filtering helps identify areas with higher EV populations.

\</details>

---

## 🎛️ Dashboard Features

- ✅ KPI cards for Total EVs, Manufacturers, Models and Average Range.
- ✅ Top 10 Manufacturers comparison.
- ✅ EV Population by Model Year.
- ✅ County-wise EV distribution.
- ✅ BEV vs PHEV comparison.
- ✅ Electric Range Categories.
- ✅ Interactive slicers: **Model Year, Make, County and EV Type**.
- ✅ Dark-themed interactive dashboard.

---

## 🧹 Data Cleaning & Transformation

The dataset was prepared using Power Query.

\<details> \<summary>\<b>Show Data Preparation Steps\</b>\</summary>

1. Checked missing and empty values.
2. Reviewed duplicate records.
3. Corrected column data types.
4. Converted `postal_code` into Text format.
5. Reviewed invalid postal code values.
6. Prepared electric range categories.
7. Validated the cleaned dataset before creating visualizations.

\</details>

---

## 🧮 DAX Measures

\<details> \<summary>\<b>Show KPI Measures\</b>\</summary>

**Total EVs**

```dax
Total EVs =
COUNTROWS('EV_Data')
```

**Total Manufacturers**

```dax
Total Manufacturers =
DISTINCTCOUNT('EV_Data'[make])
```

**Total Models**

```dax
Total Models =
DISTINCTCOUNT('EV_Data'[model])
```

**Average Electric Range**

```dax
Average Range =
AVERAGE('EV_Data'[electric_range])
```

*Replace `EV_Data` with your actual table name if different.*

\</details>

---

## 📁 Repository Structure

| File                               | Description                    |
| ---------------------------------- | ------------------------------ |
| `assets/`                          | Dashboard visuals and graphics |
| `assets/ev-dashboard-animated.gif` | Animated dashboard preview     |
| `assets/ev-sales-dashboard.webp`   | Full dashboard screenshot      |
| `assets/ev-kpi.svg`                | KPI visual                     |
| `assets/manufacturer.svg`          | Manufacturer chart             |
| `assets/ev-type.svg`               | BEV vs PHEV chart              |
| `assets/year-trend.svg`            | Model year trend               |
| `assets/range.svg`                 | Range distribution             |
| `assets/county.svg`                | County analysis                |
| `EV-Sales-Dashboard.pbix`          | Power BI project               |
| `README.md`                        | Project documentation          |

---

## 🛠️ Tools & Skills Used

\<div align="center">




\


\</div>

---

## ▶️ How to Explore

1. Clone or download this repository.
2. Open the `.pbix` file in Power BI Desktop.
3. Connect or refresh the dataset if required.
4. Explore the dashboard using interactive slicers.
5. Analyze EV population, manufacturers and electric range.

---

## 👨‍💻 Author

\<div align="center">

\<img src="[https://github.com/ddvaibhav.png](https://github.com/ddvaibhav.png)" width="110" alt="Vaibhav's GitHub profile"/>

### Vaibhav Dnyaneshwar Daspute

**Aspiring Data Analyst | Full Stack Developer**

[GitHub](https://github.com/ddvaibhav) · [LinkedIn](https://linkedin.com/in/vaibhav-daspute-1015ab277)

\</div>

---

\<div align="center">

### ⚡ Driving Insights. Powering an Electric Future.

**If you find this project useful, give it a ⭐**

\</div>
