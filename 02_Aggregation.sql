/* Total cost by condition, average cost by visit type 
Had to cast the data as numeric as the data was double precision*/

SELECT chronic_condition,
	COUNT(*) AS total_claims,
	ROUND(SUM(claim_cost)::numeric, 2) AS total_cost,
	ROUND(AVG(claim_cost)::numeric, 2) AS avg_cost
FROM claims c
JOIN patients p ON c.patient_id = p.patient_id

GROUP BY chronic_condition
ORDER BY total_cost DESC;