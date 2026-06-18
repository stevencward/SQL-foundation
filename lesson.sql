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
	DATEDIFF(day,ps.AdmittedDate,ps.DischargeDate) AS LengthOfStay,
	ps.Tariff
	
FROM
	PatientStay AS ps

WHERE ps.Hospital IN ('Kingston', 'PRUH')
-- and ps.ward LIKE '%Surgery'
-- AND ps.AdmittedDate BETWEEN'2024-02-27' AND '2024-02-29'

ORDER BY ps.Tariff DESC, ps.PatientId DESC


Select
	ps.Hospital,
	ps.Ward,
	Count(*) as NumPatients,
	Sum (ps.Tariff) as SumTariff, 
	ROUND(AVG(ps.Tariff),3) as AveTariff
FROM
	PatientStay as ps
GROUP BY
	ps.Hospital, ps.Ward
ORDER BY
	SumTariff DESC



Select * from DimHospitalBad
Select * from DimHospital


Select
	ps.PatientId,
	ps.Hospital,
	hs.Hospital,
	hs.HospitalType
FROM
	PatientStay ps
LEFT JOIN
	DimHospitalBad hs
ON ps.hospital = hs.Hospital


SELECT
ps.PatientId,
ps.Hospital,
ps.Ward,
ps.AdmittedDate,
ps.DischargeDate,
DATEADD(month,3, ps.dischargedate) as FollowUpDate,
DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay,
ps.Tariff,
ps.Tariff * 1.5 AS Budget
FROM
PatientStay AS ps
WHERE
LOWER(ps.Ward) LIKE '%ophthalm%'
ORDER BY
ps.AdmittedDate DESC