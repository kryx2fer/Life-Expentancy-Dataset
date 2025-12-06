# Life-Expectancy Dataset

A dataset containing life expectancy data across countries from 2000–2015.

---

## Abstract

Using the cleaned Life Expectancy dataset (country-year observations for approximately 2000–2015), this analysis describes global patterns in life expectancy, examines health, economic, and social correlates, identifies countries with the largest gains and those at risk, and reports statistical associations between life expectancy and candidate predictors (vaccination coverage, GDP, schooling, adult mortality, HIV/AIDS, malnutrition).

**Key findings:**  
- Mean life expectancy in the sample: **M = 69.23 years** (range: 36.3–89.0).  
- Strong negative correlates: adult mortality (**r ≈ −0.70**), HIV/AIDS prevalence (**r ≈ −0.56**).  
- Positive correlates: income composition, schooling, and vaccination (diphtheria/polio/hepatitis B) coverage.  

These patterns highlight the strong role of socioeconomic development, immunization, and mortality reduction in driving longevity.

---

## Methods

- **Data source:** Cleaned Life Expectancy dataset (`Life_Expectancy_Cleaned.xlsx`).  
- **Time frame:** Country-year observations roughly between 2000 and 2015.  
- **Key variables:**  
  - Outcome: `life_expectancy`  
  - Predictors: `adult_mortality`, `hiv_aids`, `gdp`, `income_composition_of_resources`, `schooling`, `polio`, `diphtheria`, `hepatitis_b`, `total_expenditure`, `infant_deaths`, thinness indicators.  
- **Data cleaning steps:**  
  - Renamed columns  
  - Filled missing numeric values with median  
  - Filled missing categorical values with mode  
  - Standardized status labels  
  - Dropped duplicates  
  - Exported cleaned file  
- **Analytic approach:** Descriptive statistics, country-level averages, ranking of countries, and correlation analysis (Pearson correlations for numeric predictors).

---

## Results

### 1. Descriptive statistics
- **Sample size:** Multiple country-year records (country count in cleaned file).  
- **Mean life expectancy:** **M = 69.23 years**  
- **Range:** Minimum = 36.3 years, Maximum = 89.0 years  

> Interpretation: Wide spread indicates large disparities in longevity across countries.

### 2. Countries with highest and lowest average life expectancy (2000–2015)

**Top 10 by average life expectancy:**  
1. Japan — ~82.54 years  
2. Sweden — ~82.52 years  
3. Iceland — ~82.44 years  
4. Switzerland — ~82.33 years  
5. France — ~82.22 years  
6. Italy — ~82.19 years  
7. Spain — ~82.07 years  
8. Australia — ~81.81 years  
9. Norway — ~81.79 years  
10. Canada — ~81.69 years  

**Bottom countries:**  
- Predominantly low-income and conflict-affected countries (many in Sub-Saharan Africa).  

> Interpretation: High-life-expectancy countries are high-income with mature health systems; low-life-expectancy countries face resource constraints and higher disease burdens.

### 3. Improvements and declines
- **Largest improvements (2000 → 2015):** Several countries showed marked gains in life expectancy (list saved in cleaned file).  
- **Countries with declines:** Some countries experienced year-to-year declines due to shocks, epidemics, or conflicts.  

> Interpretation: Many countries improved overall, but episodic declines highlight specific health or social challenges.

### 4. Correlational relationships (Pearson r)
**Strong positive correlates:**  
- `income_composition_of_resources`: largest positive correlation  
- `schooling`: positive association  
- `diphtheria`: r ≈ +0.46  
- `polio`: r ≈ +0.46  
- `gdp`: r ≈ +0.43  
- `alcohol_per_capita`: r ≈ +0.39 (likely confounded by income)

**Strong negative correlates:**  
- `adult_mortality`: r ≈ −0.696  
- `hiv_aids`: r ≈ −0.557  
- `thinness_1_19_years`: r ≈ −0.468  
- `thinness_5_9_years`: r ≈ −0.462  
- `under_five_deaths`, `infant_deaths`: negative correlations  

> Interpretation: Mortality and disease burdens negatively impact life expectancy; socioeconomic factors and immunization positively influence longevity.

---

## Interpretation & Discussion

### Major Themes
1. **Socioeconomic development matters:** Income, GDP, and schooling show consistent positive associations.  
2. **Child health and primary care are critical:** Infant/under-five deaths and thinness strongly negatively correlate with life expectancy.  
3. **Vaccination coverage matters:** Diphtheria, polio, and hepatitis B coverage positively associated with longevity.  
4. **Adult mortality and epidemics drive declines:** Higher adult mortality or HIV burden reduces life expectancy.  
5. **Heterogeneous progress:** Some countries stagnate or decline, indicating need for country-specific investigation.

### Policy Implications
- Invest in primary and preventative care (vaccination, maternal-child health).  
- Increase educational attainment and social investments.  
- Target adult mortality drivers (HIV/AIDS prevention and treatment).  
- Maintain or increase public health spending for high-impact interventions.  
- Implement nutrition programs to reduce child malnutrition.

---

## Descriptive Results Summary

- Average life expectancy: **M = 69.23 years** (range: 36.3–89.0).  
- Highest averages: Japan (~82.54), Sweden (~82.52), Iceland (~82.44).  
- Lowest averages: Low-income, conflict-affected countries (see Appendix A: bottom 10).  

## Correlation Summary

- Adult mortality: r ≈ −0.70  
- HIV/AIDS prevalence: r ≈ −0.56  
- Positive correlates: income composition, schooling, diphtheria/polio vaccination r ≈ +0.46  

## Improvement Over Time

- Top improvers: Several countries showed substantial gains.  
- Some countries had small or negative net change (≤ 0.5 years).

> Note: Additional regression, statistical tests, and multivariable analyses can be added in future work.

---

## Limitations

1. Restricted time window: ~2000–2015.  
2. Ecological, country-level data — cannot infer individual-level causation.  
3. Potential measurement issues: median imputation may reduce variation; data quality varies by country/year.  
4. No causal claims: Only correlations reported; causation cannot be inferred without longitudinal models.
