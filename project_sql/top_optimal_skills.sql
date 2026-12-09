

with skills_demand as(
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills,
        count(skills_job_dim.job_id) as demand_count
    from job_postings_fact
    inner join skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
    inner join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    where
        job_title_short = 'Data Analyst'and 
        job_work_from_home = 'true'  and
        salary_year_avg is not NULL
    group by 
        skills_dim.skill_id

), avg_salary as (
    SELECT 
        skills_dim.skill_id,
        skills,
        round(avg(salary_year_avg),0) as avg_salary
    from job_postings_fact
    inner join skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
    inner join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
    where 
        job_title_short = 'Data Analyst'
        and salary_year_avg is not NULL and 
        job_work_from_home = 'true'
    group by 
    skills_dim.skill_id

)


select 
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
from skills_demand
inner join avg_salary on skills_demand.skill_id  = avg_salary.skill_id
order by demand_count desc, avg_salary DESC
limit 25
