# 🚀 SpaceX Launch & Booster Landing Prediction

> **Stack:** Python · SQLite · scikit-learn · Matplotlib · Tableau / Power BI

---

## 📌 Project Goal

Clean and merge SpaceX's launch, rocket, and Starlink data, explore what drives landing success with SQL, and train a model that predicts whether a booster lands.

---

## 📂 Data Sources

| File | Rows | Description |
|---|---|---|
| `spacexlaunches.csv` | 205 | Launch records (2006–2022) |
| `spacexrockets.csv` | 4 | Rocket dimension table |
| `spacexstarlink.csv` | 3 526 | Starlink satellite versions |

---

## 🗂 Notebook Structure

| Step | Description |
|---|---|
| **1 — Python: Clean & Merge** | Load raw CSVs, fix missing values, create surrogate key, merge launches ↔ rockets |
| **2 — SQL: Load & Query** | Load merged data into SQLite (`spacex.db`), run 4 analytics queries |
| **3 — ML: Predict Landing** | Train Logistic Regression & Random Forest; evaluate on held-out test set |
| **4 — Export for Dashboard** | Write `spacexcleanmerged.csv` and produce Matplotlib previews |

---

## 📊 SQL Insights

```sql
-- Success rate by rocket
SELECT rocket_name,
       COUNT(*)                              AS total_launches,
       SUM(success)                          AS successful_launches,
       ROUND(100.0 * SUM(success) / COUNT(*), 1) AS success_rate_pct
FROM   launches
GROUP  BY rocket_name
ORDER  BY success_rate_pct DESC;
```

| Rocket | Launches | Success Rate |
|---|---|---|
| Falcon 9 | 195 | 90.3 % |
| Falcon Heavy | 5 | 60.0 % |
| Falcon 1 | 5 | 40.0 % |

---

## 🤖 ML Results

| Model | CV Acc | Test Acc | ROC-AUC |
|---|---|---|---|
| Logistic Regression | 0.759 ± 0.062 | 0.788 | 0.747 |
| **Random Forest** | **0.818 ± 0.082** | **0.788** | **0.863** |

**Top features (Random Forest):**

| Feature | Importance |
|---|---|
| `year` | 0.455 |
| `cores_reused` | 0.215 |
| `payloads_count` | 0.167 |
| `launchpad_KSC LC 39A` | 0.034 |

> **Interpretation:** Year dominates (0.46) — landing technology simply got better over time. `cores_reused` (0.21) and `payloads_count` (0.17) are the next strongest signals.

---

## 🖼 Visuals

### ML Results — Confusion Matrix & Feature Importances
![ML Results](ml_results.jpg)

### Dashboard Preview — Launch Trends & Analytics
![Dashboard Preview](dashboard_preview.jpg)

---

## 📁 Files

| File | Description |
|---|---|
| `spacex_landing_prediction.ipynb` | Full end-to-end notebook |
| `spacex_queries.sql` | Standalone SQL analytics queries |
| `ml_results.jpg` | Confusion matrix + feature importance chart |
| `dashboard_preview.jpg` | Tableau/Matplotlib dashboard preview |

---

## 🛠 How to Run

```bash
# 1. Clone the repo
git clone https://github.com/mdmaaz2302/spacex-launch-landing-prediction.git
cd spacex-launch-landing-prediction

# 2. Install dependencies
pip install pandas numpy scikit-learn matplotlib sqlite3

# 3. Add CSV data files to the project root
#    spacexlaunches.csv | spacexrockets.csv | spacexstarlink.csv

# 4. Open the notebook
jupyter notebook spacex_landing_prediction.ipynb
```

---

## 👤 Author

**Md Maaz** — [@mdmaaz2302](https://github.com/mdmaaz2302)  
Data Science Portfolio Project | 2026
