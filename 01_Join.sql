/* Combining claims, patients, providers to make a basic dataset */

SELECT c.claim_id, c.claim_cost, c.visit_type, p.age, p.gender, p.chronic_condition, pr.provider_type
FROM claims c
JOIN patients p ON c.patient_id = p.patient_id
JOIN providers pr ON c.provider_id = pr.provider_id;