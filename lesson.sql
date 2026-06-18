/*
Example lesson stub
*/

SELECT
	ps.PatientId, 
	ps.Hospital,
	ps.Ward,
	DATEADD(WEEK, -2, ps.AdmittedDate) AS ReminderDate,
	ps.AdmittedDate,
	ps.DischargeDate,
	ps.Tariff
	
FROM
	PatientStay AS ps

WHERE ps.Hospital IN ('Kingston', 'PRUH')
and ps.ward LIKE '%Surgery'
AND ps.AdmittedDate BETWEEN'2024-02-27' AND '2024-02-29'




