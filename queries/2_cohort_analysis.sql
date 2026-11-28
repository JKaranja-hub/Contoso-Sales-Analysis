SELECT 
	cohort_year,
	sum(total_net_revenue) AS total_revenue,
	count(DISTINCT ca.customerkey) AS total_customers,
	sum(total_net_revenue) / count(DISTINCT ca.customerkey) AS customer_revenue
FROM cohort_analysis ca
WHERE orderdate = first_purchase_date 
GROUP BY cohort_year