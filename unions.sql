select 
    quarter_1_job_postings.job_title_short,
    quarter_1_job_postings.job_location,
    quarter_1_job_postings.job_via,
    quarter_1_job_postings.job_posted_date::date,
    quarter_1_job_postings.salary_year_avg
from(
select * FROM january_jobs

union ALL

select * FROM february_jobs
union ALL
select * FROM march_jobs
) as quarter_1_job_postings

where quarter_1_job_postings.salary_year_avg > 70000 and quarter_1_job_postings.job_title_short = 'Data Analyst'
order by quarter_1_job_postings.salary_year_avg desc