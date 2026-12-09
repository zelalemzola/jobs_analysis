with company_job_count as(
    SELECT
    company_id,
    count(*) as job_count
from job_postings_fact
group by company_id
)
select 
    companies.name,
    company_job_count.job_count 
from company_job_count
left JOIN company_dim as companies on companies.company_id = company_job_count.company_id
where job_count > 100
order by job_count desc

/*select
    company_id,
    count(*)
from job_postings_fact
group by company_id

*/
