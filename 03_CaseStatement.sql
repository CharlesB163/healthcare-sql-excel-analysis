/*Ranking high, medium, and low cost patients, and the total */

SELECT claim_id, claim_cost,
CASE
	WHEN claim_cost > 3000 THEN 'High Cost'
	WHEN claim_cost BETWEEN 1000 AND 3000 THEN 'Medium Cost'
	ELSE 'Low Cost'
END AS cost_category
FROM claims
ORDER BY cost_category;
