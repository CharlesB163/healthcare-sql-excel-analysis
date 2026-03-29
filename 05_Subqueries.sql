/* Created a nested query to select patient_id that has a total cost above 3000 */
SELECT *
FROM (
	SELECT patient_id,
	ROUND(SUM(claim_cost)::numeric, 2) AS total_cost
	FROM claims
	GROUP BY patient_id
) sub 
WHERE total_cost > 3000;