/* Creating a view to show claim cost totaling more than 3000 to other users */
CREATE VIEW high_cost_patients AS
SELECT
	patient_id,
	ROUND(SUM(claim_cost)::numeric, 2) AS total_cost
FROM claims
GROUP BY patient_id
HAVING SUM(claim_cost) > 3000;