# Business Findings – Online Retail Analysis

## 1. Sales Trends

Monthly revenue analysis revealed that November was the highest-revenue month in both 2010 and 2011. Revenue generally increased during September–November.

November 2011 revenue was approximately 2.7% higher than November 2010.

**Business implication:** The observed November peaks suggest that retailers may benefit from preparing inventory and operational capacity ahead of the late-year sales period.

However, only two complete annual cycles are available, so this pattern should not be treated as conclusive evidence of recurring seasonality.

## 2. Geographic Revenue Distribution

The United Kingdom accounted for approximately 85.2% of total recorded revenue, making it the dominant market. Ireland was the second-largest contributor, accounting for approximately 3.2%.

**Business implication:** Revenue is heavily concentrated in the domestic market. International expansion could provide diversification opportunities, although market attractiveness would require further investigation of customer demand, costs, and profitability.

## 3. Product Performance

Product-level analysis showed that revenue and sales quantity were positively associated. The Spearman correlation between quantity sold and revenue was approximately 0.85 in the analyzed product data.

Some high-volume records require careful interpretation. Operational codes such as postage and manual adjustments are not ordinary merchandise, while unusually large transactions may distort product rankings.

**Business implication:** Revenue and volume rankings can help identify important products, but inventory and merchandising decisions should also consider margins, demand consistency, and operational relevance.

## 4. Customer Concentration

The ten highest-revenue identified customers contributed approximately 15.9% of identified-customer revenue.

This indicates that revenue is not overwhelmingly dependent on a handful of customers, although individual high-value accounts remain commercially important.

**Business implication:** Maintaining relationships with high-value customers while broadening the active customer base may help support revenue stability.

## 5. Repeat Purchasing

Approximately 72.4% of identified customers placed more than one order during the observation period.

This is an overall repeat-purchase rate across the dataset, not a fixed-period retention measure. Customers entered the dataset at different times and therefore had unequal opportunities to make subsequent purchases.

**Business implication:** Repeat purchasing appears prevalent among identified customers, but a more standardized retention framework is needed to evaluate customer loyalty across comparable time periods.

## 6. Cohort Retention

Cohort analysis demonstrated variation in subsequent purchasing behavior among customers grouped by their first purchase month.

Retention generally declined as the elapsed time from acquisition increased, although the magnitude varied across cohorts.

Recent cohorts have shorter observation windows, limiting direct comparison with older cohorts.

**Business implication:** Cohort-based monitoring can help identify changes in customer engagement and evaluate whether acquisition periods are associated with stronger subsequent purchasing behavior.

## 7. RFM Customer Segmentation

RFM analysis categorized identified customers according to Recency, Frequency, and Monetary value.

Champions represented approximately 29.8% of identified customers but contributed approximately 75.3% of identified-customer revenue.

Inactive customers represented approximately 19.4% of identified customers while contributing approximately 2.0% of identified-customer revenue.

**Business implication:** Customer engagement and retention strategies could prioritize high-value active customers while evaluating whether reactivation efforts for inactive customers are economically worthwhile.

These segments are descriptive classifications based on relative scores and manually defined rules, not validated predictions of future customer behavior.

## 8. Recommendations

- Prepare inventory and operational capacity ahead of observed high-revenue periods.
- Investigate opportunities to diversify revenue geographically.
- Evaluate merchandise using revenue, volume, margins, and demand consistency rather than revenue rankings alone.
- Monitor repeat purchasing and cohort retention using consistent observation windows.
- Prioritize retention initiatives according to customer value and potential profitability.
- Validate RFM segment definitions before using them to guide operational decisions.

## 9. Limitations

- The observation period spans December 2009 to December 2011, with December 2011 ending on December 9.
- Customer-level analysis excludes transactions without an identified CustomerID.
- Revenue represents gross line-item sales value, not profit.
- The dataset contains operational records, anomalies, and duplicate-looking lines that require contextual interpretation.
- The observed monthly patterns are based on a limited number of annual cycles.
- RFM segmentation is descriptive and has not been validated as a predictive model.
- The analysis identifies associations and patterns but does not establish causality.