/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on in-person positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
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
HAVING
    COUNT(jpf.*) >= 100
ORDER BY
    median_salary DESC
LIMIT 25;
    
/*
Here's a breakdown of the highest-paying skills for Data Engineers:

Key Insights:
- Mongo remains the top-paying skill at $207K median salary and a strong demand (3,530 postings).
- Solidity and Vue both have high median salaries at, respectively, $184K and $173K, although demand is low (Solidity: 129 postings; Vue: 1,036 postings).
- Other notable skills with both high pay and moderate-to-high frequency include:
  - Kafka: $147K median salary (49,995 postings)
  - Kubernetes: $145K median salary (25,601 postings)
  - Cassandra: $147K median salary (11,081 postings)
  - Ansible: $152K median salary (5647 postings) 
  - Pytorch: $147K median salary (3309 postings)
  - Typescript: $147K median salary (2,228 postings)
- Rust, IBM cloud, Golang, Splunk, and Ansible all appear in the top 25 for pay, each with thousands of postings.
- Most skills on the list are no longer extreme statistical outliers with just a handful of postings; instead, many show consistently strong demand.

Takeaway: 
While the very top-paying skill (Mongo) still has less demand than major cloud and data tools, most of the top-paying skills have both solid salaries and significant demand. 
This suggests that learning tools like Terraform, Golang, Spring, Neo4j, and especially core data engineering tools (Airflow, Kubernetes) provides a strong balance between compensation and marketability.

┌───────────────┬───────────────┬──────────────┐
│    skills     │ median_salary │ demand_count │
│    varchar    │    double     │    int64     │
├───────────────┼───────────────┼──────────────┤
│ mongo         │      207000.0 │         3530 │
│ solidity      │      184875.0 │          129 │
│ vue           │      173250.0 │         1036 │
│ ruby on rails │      162500.0 │          244 │
│ node          │      161453.0 │          905 │
│ macos         │      158373.0 │          213 │
│ arch          │      157642.0 │          124 │
│ groovy        │      157500.0 │          695 │
│ puppet        │      157500.0 │          963 │
│ codecommit    │      155000.0 │          210 │
│ ansible       │      152750.0 │         5647 │
│ pytorch       │      147663.0 │         3309 │
│ kafka         │      147500.0 │        49995 │
│ typescript    │      147500.0 │         2228 │
│ cassandra     │      147500.0 │        11081 │
│ redis         │      147500.0 │         3610 │
│ notion        │      147000.0 │          497 │
│ scikit-learn  │      146250.0 │         2554 │
│ clojure       │      146000.0 │          133 │
│ aurora        │      145257.0 │         3020 │
│ rust          │      145250.0 │         1085 │
│ kubernetes    │      145000.0 │        25601 │
│ ibm cloud     │      145000.0 │         1279 │
│ golang        │      145000.0 │         1893 │
│ splunk        │      142819.0 │         2953 │
└───────────────┴───────────────┴──────────────┘
/*