
select 
    company_jobs.company_id,
    companies.name,
    company_jobs.total_jobs_per_company,
    case when company_jobs.total_jobs_per_company > 100 then 'High'
    when company_jobs.total_jobs_per_company between 50 and 100 then 'Medium'
    else 'Low' end as job_count_category
from (
    select company_id, count(*) as total_jobs_per_company
from job_postings_fact
group by company_id
) as company_jobs
left join company_dim as companies on company_jobs.company_id = companies.company_id
order by company_jobs.total_jobs_per_company 

