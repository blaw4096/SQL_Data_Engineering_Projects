/*
Question: What are the most in-demand skills for data engineers?
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = FALSE
GROUP BY 
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 10;

/*
SQL and Python are the are the most in-demand skills, both ~200,000 each - nearly double the next cloest skill.
Cloud platforms also round out the top skills, with azure at ~114,000 and aws at ~112,000.
Apache spark is completes the top 5 with ~94,000 postings, highlighting the importance of big data processing skills.

Key Takeaways:
- SQL and Python remain foundational skills for data engineers
- Cloud platforms (azure, aws) are critical for moderate data engineering
- Big data tools (Java, Scala, Spark) and data pipeline tools (databricks, snowflake) show growing demand
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │       203911 │
│ python     │       195326 │
│ azure      │       114679 │
│ aws        │       112382 │
│ spark      │        94105 │
│ java       │        62390 │
│ databricks │        54829 │
│ snowflake  │        51740 │
│ scala      │        50775 │
│ kafka      │        49995 │
└────────────┴──────────────┘
/*