SELECT
    job_id,job_title,salary_year_avg,
case
    when salary_year_avg >= 100000 then 'High Salary'
    when salary_year_avg >= 60000 and salary_year_avg < 100000 then 'Standard Salary'
    else 'Low Salary'
end as salary_category
from
    job_postings_fact
where
    salary_year_avg is not null and
    job_title_short = 'Data Analyst'
order BY
    salary_year_avg DESC;


SELECT
    count(job_work_from_home) as work_from_home_count,
    case
        when job_work_from_home = 'Yes' then 'Work From Home'
        when job_work_from_home = 'No' then 'Onsite'
        else 'Hybrid'
    end as work_arrangement
    count(company_id) as company_count distinct

    SELECT
    job_title,
    job_location
from
    job_postings_fact

