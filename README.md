from PIL import Image, ImageDraw, ImageFilter
from pathlib import Path
import math, shutil, zipfile, textwrap

base = Path("/mnt/data/ev_sales_dashboard_readme")
assets = base / "assets"
assets.mkdir(parents=True, exist_ok=True)

src = Path("/mnt/data/image.webp")
img = Image.open(src).convert("RGB")
# Keep a clean, optimized project preview.
preview = img.copy()
preview.save(assets / "ev-sales-dashboard.webp", "WEBP", quality=90, method=6)

# Create a subtle animated hero: a moving cyan/blue glow around the dashboard screenshot.
w, h = img.size
frames = []
pad = 18
canvas_size = (w + pad*2, h + pad*2)
for i in range(36):
    frame = Image.new("RGB", canvas_size, (8, 12, 25))
    # Soft moving glow behind the preview.
    glow = Image.new("RGBA", canvas_size, (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    phase = 2 * math.pi * i / 36
    cx = canvas_size[0] / 2 + math.cos(phase) * (w * 0.24)
    cy = canvas_size[1] / 2 + math.sin(phase) * (h * 0.18)
    radius = max(w, h) * 0.42
    gd.ellipse((cx-radius, cy-radius, cx+radius, cy+radius), fill=(0, 155, 255, 85))
    glow = glow.filter(ImageFilter.GaussianBlur(70))
    frame = Image.alpha_composite(frame.convert("RGBA"), glow)
    # Animated border gradient.
    border = Image.new("RGBA", canvas_size, (0, 0, 0, 0))
    bd = ImageDraw.Draw(border)
    x0, y0, x1, y1 = 7, 7, canvas_size[0]-7, canvas_size[1]-7
    # Draw a rotating bright segment around a rounded rectangle.
    bd.rounded_rectangle((x0, y0, x1, y1), radius=22, outline=(35, 80, 120, 180), width=3)
    angle = phase
    px = canvas_size[0]/2 + math.cos(angle) * (canvas_size[0]*0.47)
    py = canvas_size[1]/2 + math.sin(angle) * (canvas_size[1]*0.47)
    bd.ellipse((px-10, py-10, px+10, py+10), fill=(50, 210, 255, 255))
    border = border.filter(ImageFilter.GaussianBlur(5))
    frame = Image.alpha_composite(frame, border)
    # Gentle breathing zoom.
    scale = 1.0 + 0.006 * math.sin(phase)
    nw, nh = int(w*scale), int(h*scale)
    resized = img.resize((nw, nh), Image.Resampling.LANCZOS)
    x = (canvas_size[0]-nw)//2
    y = (canvas_size[1]-nh)//2
    frame.alpha_composite(resized.convert("RGBA"), (x, y))
    frames.append(frame.convert("P", palette=Image.Palette.ADAPTIVE))

frames[0].save(
    assets / "ev-dashboard-animated.gif",
    save_all=True,
    append_images=frames[1:],
    duration=85,
    loop=0,
    optimize=True,
)

readme = """<div align="center">

# ⚡ EV Sales Dashboard

### Washington State · Electric Vehicle Population

<p>
  <img src="assets/ev-dashboard-animated.gif" alt="Animated preview of the EV Sales Dashboard" width="100%">
</p>

<p>
  <b>Explore EV adoption, compare manufacturers, and understand electric vehicle trends.</b>
</p>

<p>
  <img src="https://img.shields.io/badge/Domain-Electric%20Vehicles-0ea5e9?style=for-the-badge" alt="Domain: Electric Vehicles">
  <img src="https://img.shields.io/badge/Region-Washington%20State-2563eb?style=for-the-badge" alt="Region: Washington State">
  <img src="https://img.shields.io/badge/Dashboard-Interactive-8b5cf6?style=for-the-badge" alt="Interactive dashboard">
</p>

</div>

---

## 📌 About the Project

The **EV Sales Dashboard** is a visual analytics project focused on the electric vehicle population in **Washington State**. It brings key metrics and charts together in one dark-themed dashboard to make EV trends easier to explore.

The dashboard helps answer questions such as:

- Which manufacturer has the largest EV presence?
- How has the number of vehicles changed across model years?
- Which counties have more registered electric vehicles?
- What is the split between Battery Electric Vehicles (BEV) and Plug-in Hybrid Electric Vehicles (PHEV)?
- How are vehicles distributed across electric-range categories?

> **Note:** The figures shown below are the values visible in the dashboard preview. Update them if your underlying dataset or report changes.

## 📊 Dashboard Highlights

| KPI | Value shown |
|---|---:|
| Total EVs | **135K** |
| Manufacturers | **36** |
| Models | **126** |
| Average electric range | **128.92 miles** |
| Top manufacturer | **Tesla** |
| Top state | **WA** |

## ✨ Dashboard Features

- **KPI cards** for total EVs, manufacturers, models, average range, top maker, and top state.
- **Model-year trend** to explore how EV registrations vary over time.
- **Top 10 manufacturers** ranked by vehicle count.
- **County-level view** to explore the geographic distribution of EVs.
- **BEV vs PHEV comparison** for vehicle-type composition.
- **Electric-range categories** covering Short, Medium, Long, and Very Long ranges.
- **Interactive filters** for Model Year, Make, County, and EV Type.
- **Dark dashboard design** with high-contrast cards, charts, and accent colors.

## 🖼️ Dashboard Preview

![EV Sales Dashboard](assets/ev-sales-dashboard.webp)

## 🔎 Key Insights from the Preview

- Tesla is the leading manufacturer in the displayed manufacturer comparison.
- BEVs account for **104K (76.93%)** of the displayed EV population.
- PHEVs account for **31K (23.07%)**.
- The model-year trend rises noticeably in the later years shown, before dropping at the final point.
- The Short and Long range categories are the largest bars in the range chart.

These are observations from the screenshot, not conclusions about data beyond the displayed report.

## 🧰 Tools & Technologies

Add the tools you actually used to build the report:

- **Data source:** Washington State Electric Vehicle Population dataset
- **Data cleaning:** `Add tool used` 
- **Data analysis:** `Add tool used`
- **Visualization:** `Add dashboard tool` (for example, Power BI or Tableau)

> Replace the placeholders above with your actual tools. The screenshot alone does not identify the software used to build the dashboard.

## 📂 Suggested Project Structure

```text
EV-Sales-Dashboard/
│
├── assets/
│   ├── ev-dashboard-animated.gif
│   └── ev-sales-dashboard.webp
│
├── data/
│   └── your-dataset-file.csv
│
├── README.md
└── project-file
```

## 🚀 How to Use

1. Clone or download this repository.
2. Add the dataset and your dashboard/project file.
3. Open the project in the visualization tool you used.
4. Refresh or load the dataset.
5. Use the filters to explore EV trends by model year, manufacturer, county, and EV type.

## 📈 Dataset

The dashboard is labelled **Washington State | Electric Vehicle Population**.

If you publish the project, include the original dataset source link, download date, and any data-cleaning steps here. Also mention whether the data represents registrations, sales, or another measure exactly as defined by the source.

## 💡 Future Improvements

- Add year-over-year growth and county ranking KPIs.
- Add drill-through pages for manufacturer and model details.
- Include a map tooltip with county-level vehicle counts.
- Add data refresh documentation and a data dictionary.
- Add an accessible light theme and mobile-friendly layout.

## 👨‍💻 Author

**Your Name**

- GitHub: `Add your GitHub profile link`
- LinkedIn: `Add your LinkedIn profile link`

---

<div align="center">

**⚡ Driving insights. Powering an electric future.**

<sub>If you find this project useful, consider giving the repository a ⭐</sub>

</div>
"""
(base / "README.md").write_text(readme, encoding="utf-8")

zip_path = Path("/mnt/data/EV-Sales-Dashboard-README-Package.zip")
with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as z:
    for p in base.rglob("*"):
        if p.is_file():
            z.write(p, p.relative_to(base.parent))

print("Created:")
print(base / "README.md")
print(assets / "ev-dashboard-animated.gif")
print(zip_path)
