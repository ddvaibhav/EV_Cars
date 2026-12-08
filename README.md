<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&height=220&text=EV%20Population%20Analytics&fontSize=46&fontAlignY=38&desc=Washington%20State%20Electric%20Vehicle%20Dashboard&descAlignY=60&color=0:020617,50:0F766E,100:22C55E&fontColor=FFFFFF&descSize=17&animation=fadeIn" alt="EV Population Analytics banner" />

[![Power BI Dashboard](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg)
[![Dataset](https://img.shields.io/badge/Dataset-EV%20Population-22C55E?style=for-the-badge)](https://github.com/ddvaibhav/EV_Cars/raw/main/EV-Car-Population.zip)
[![SQL](https://img.shields.io/badge/SQL-Analysis-2563EB?style=for-the-badge&logo=mysql&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql)
[![Python](https://img.shields.io/badge/Python-Notebook-3776AB?style=for-the-badge&logo=jupyter&logoColor=white)](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb)

</div>

---

## ⚡ Project Overview

An end-to-end analytics project exploring Washington State's electric vehicle population. The project uses SQL and Python for analysis and presents EV adoption, manufacturer performance, vehicle types, electric range, and geographic distribution in a Power BI dashboard.

<div align="center">

**135K+ EVs · 36 Manufacturers · 126 Models · 128.92 Miles Average Range**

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

## 📊 Dashboard Highlights

| KPI | Value |
|:--|--:|
| Total EVs | **135K** |
| Manufacturers | **36** |
| Models | **126** |
| Average electric range | **128.92 miles** |
| Leading manufacturer | **Tesla** |

### EV type split

| Type | Population | Share |
|:--|--:|--:|
| BEV | 104K | 76.93% |
| PHEV | 31K | 23.07% |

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

## 🔍 Key Insights

- Tesla leads the manufacturer comparison shown in the dashboard.
- BEVs account for the larger share of the displayed vehicle population.
- The report explores EV population by model year and electric-range category.
- County-level views help compare EV distribution across Washington State.
- Dashboard filters support exploration by model year, make, county, and EV type.

---

## 🧮 Example DAX Measures

> Replace `'EV_Data'` with the name of the table in your Power BI model if it differs.

```DAX
Total EVs =
COUNTROWS('EV_Data')
```

```DAX
Total Manufacturers =
DISTINCTCOUNT('EV_Data'[make])
```

```DAX
Total Models =
DISTINCTCOUNT('EV_Data'[model])
```

```DAX
Average Electric Range =
AVERAGE('EV_Data'[electric_range])
```

---

## 🛠️ Tools Used

<div align="center">

![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)

</div>

---

## 📁 Project Files

| File | Description |
|:--|:--|
| [Dashboard.jpeg](https://github.com/ddvaibhav/EV_Cars/blob/main/Dashboard.jpeg) | Dashboard screenshot |
| [Animated dashboard GIF](https://github.com/ddvaibhav/EV_Cars/blob/main/ev-dashboard-animated.gif) | Animated dashboard preview |
| [SQL analysis](https://github.com/ddvaibhav/EV_Cars/blob/main/DA_EV_Project.sql) | SQL project file |
| [Jupyter notebook](https://github.com/ddvaibhav/EV_Cars/blob/main/EV_Project.ipynb) | Python analysis notebook |
| [EV-Car-Population.zip](https://github.com/ddvaibhav/EV_Cars/raw/main/EV-Car-Population.zip) | Dataset archive |
| [CSV dataset archive](https://github.com/ddvaibhav/EV_Cars/raw/main/ev_car_population_project.csv.zip) | Additional dataset archive |

---

## 🚀 Explore the Project

1. Clone or download this repository.
2. Extract a dataset archive if you want to explore the data.
3. Open the SQL file or Jupyter notebook to review the analysis.
4. View the dashboard screenshot and animated preview above.

```bash
git clone https://github.com/ddvaibhav/EV_Cars.git
cd EV_Cars
```

---

## 👨‍💻 Author

<div align="center">

<img src="https://github.com/ddvaibhav.png" width="100" alt="Vaibhav Dnyaneshwar Daspute" />

### Vaibhav Dnyaneshwar Daspute

**Aspiring Data Analyst · Full Stack Developer**

[GitHub](https://github.com/ddvaibhav) · [LinkedIn](https://linkedin.com/in/vaibhav-daspute-1015ab277)

</div>

---

<div align="center">

### ⚡ Driving Insights. Powering an Electric Future.

**If you find this project useful, please give it a ⭐**

<img src="https://capsule-render.vercel.app/api?type=waving&height=100&section=footer&color=0:22C55E,50:0F766E,100:020617" alt="Decorative green wave" />

</div>
