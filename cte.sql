


with remote_jobs_skills as(
select skill_id, count(*) as total_jobs_per_skill
from skills_job_dim

inner join job_postings_fact as job_postings on skills_job_dim.job_id = job_postings.job_id
where job_postings.job_work_from_home = 'True'
and job_postings.job_title_short = 'Data Analyst'
group by skill_id
)

select  
    skills.skill_id,
    skills.skills,
    total_jobs_per_skill

from remote_jobs_skills

inner join skills_dim as skills ON remote_jobs_skills.skill_id = skills.skill_id
order by total_jobs_per_skill desc
limit 5