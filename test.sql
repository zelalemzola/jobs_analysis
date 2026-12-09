/*
SELECT 
    job_schedule_type as job_schedule,
    job_posted_date:: Date as job_posted_at,
	AVG(salary_year_avg) as avg_yearly,
    AVG(salary_hour_avg) as avg_hour

FROM job_postings_fact
where job_posted_date >'2023-06-01'
group by job_schedule_type, job_posted_date :: Date
order by job_posted_date :: Date




select 
    Extract(month from job_posted_date at time zone 'utc' at time zone 'America/New_York') as month,
    count(job_id) as total_jobs
   
from job_postings_fact
where EXTRACT(year from job_posted_date at time zone 'utc' at time zone 'America/New_York') = 2023
group by month
order by month 

*/

select 
   companies.name,
   job_postings_fact.job_health_insurance,
   job_postings_fact.job_posted_date

from job_postings_fact
left join company_dim as companies on job_postings_fact.company_id = companies.company_id 
where job_health_insurance ='True' and extract(year from job_posted_date) = 2023 and extract(month from job_posted_date) between 5 and 8

