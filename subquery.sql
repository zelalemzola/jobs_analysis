
-- with skills_mentioned as (
-- select skill_id, count(*) as total_jobs_per_skill
-- from skills_job_dim
-- group by skill_id
-- order by total_jobs_per_skill desc
-- limit 5
-- )

-- select skills.skills
-- from skills_mentioned
-- left join skills_dim as skills on skills_mentioned.skill_id = skills.skill_id



select skills.skills
from (
select skill_id, count(*) as total_jobs_per_skill
from skills_job_dim
group by skill_id
order by total_jobs_per_skill desc
limit 5
) as skills_mentioned
left join skills_dim as skills on skills_mentioned.skill_id = skills.skill_id
order by skills_mentioned.total_jobs_per_skill desc