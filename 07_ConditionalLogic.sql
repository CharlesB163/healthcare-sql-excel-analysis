/* Using conditional logic to see the top 20% patients who spent the most in claims. */
WITH ranked_patients AS (
	SELECT
		patient_id,
		ROUND(SUM(claim_cost):: numeric, 2) AS total_cost,
		NTILE(5) OVER (ORDER BY SUM(claim_cost) DESC) AS cost_group
	FROM claims
	GROUP BY patient_id
)

SELECT *
FROM ranked_patients
WHERE cost_group =1;
