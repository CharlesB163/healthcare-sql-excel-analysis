/* Ranking Patients by claim-cost from highest to lowest */

SELECT patient_id, 
ROUND(SUM(claim_cost)::numeric, 2) AS total_cost, 
RANK() OVER (ORDER BY SUM(claim_cost) DESC) AS cost_rank
FROM claims
GROUP BY patient_id;