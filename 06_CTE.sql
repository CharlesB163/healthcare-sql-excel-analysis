/* Creating a common table expression(CTE) to compare patient_id with their total cost, then only showing patient_id that have a total cost of 3000 */

WITH patient_costs AS (
	SELECT
		patient_id,
		ROUND(SUM(claim_cost)::numeric, 2) AS total_cost
	FROM claims
	GROUP BY patient_id
)

SELECT * 
FROM patient_costs
WHERE total_cost > 3000;
