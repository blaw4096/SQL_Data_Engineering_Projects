/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on in-person Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.salary_year_avg) AS demand_count,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((LN(COUNT(jpf.*)) * MEDIAN(jpf.salary_year_avg))/1_000_000, 2) AS optimal_score
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.salary_year_avg IS NOT NULL
    AND jpf.job_work_from_home = FALSE
GROUP BY 
    sd.skills
HAVING
    COUNT(jpf.*) >= 100
ORDER BY
    optimal_score DESC
LIMIT 25;

/*
Here's a breakdown of the most optimal skills for Data Engineers, based on both high demand and high salaries:

Top Skills by Optimal Score:
- Python leads the list with a $132K median salary and 195,8713 postings, resulting in the highest overall "optimal score".
- Spark and SQL dominate demand (over 3,000 postings each), with strong median salaries of $138K and $125K, respectively.
- AWS (3,623 postings, $133K median), Kafka (1,699 postings, $147K median), and Azure (3,138 postings, $126K median) are all highly sought-after cloud and big data technologies.
- Airflow offers high compensation ($141K median) and solid demand (1,232 postings).
- Tools like Snowflake, Redshift, and Databricks each have 1,500-2,000 postings and median salaries between $128–$140K.

DevOps & Engineering Tools:
- Kubernetes ($145K) and Docker ($140K) stand out for their mix of demand and top median salaries.

Noteworthy Languages:
- Java (2,166 postings, $138K median) and Scala (247 postings, $137K median) remain strong choices for well-paid data engineering roles.

Databases & Cloud:
- GCP ($133K/984 postings), Hadoop ($140K/1,753 postings), and NoSQL ($135K/1,448 postings) add to a well-rounded data engineering skill set.
- Tableau, Pyspark, and BigQuery each deliver competitive salaries and meet the threshold for demand.

Summary:
Skills that consistently appear near the top balance a strong combination of market demand (job security) and financial benefit. Python, Mongo, Spark, Kafka, and SQL are particularly strategic for both immediate opportunities and longer-term career growth in data engineering.

┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ python     │      132000.0 │         5871 │             8.7 │          1.15 │
│ mongo      │      207000.0 │          229 │             5.4 │          1.12 │
│ spark      │      138100.0 │         3018 │             8.0 │          1.11 │
│ kafka      │      147500.0 │         1699 │             7.4 │           1.1 │
│ sql        │      125150.0 │         6027 │             8.7 │          1.09 │
│ aws        │      133500.0 │         3623 │             8.2 │          1.09 │
│ java       │      138100.0 │         2166 │             7.7 │          1.06 │
│ hadoop     │      140000.0 │         1753 │             7.5 │          1.05 │
│ scala      │      140000.0 │         1719 │             7.4 │          1.04 │
│ snowflake  │      135000.0 │         2035 │             7.6 │          1.03 │
│ redshift   │      140000.0 │         1449 │             7.3 │          1.02 │
│ azure      │      126200.0 │         3138 │             8.1 │          1.02 │
│ airflow    │      141960.0 │         1232 │             7.1 │          1.01 │
│ nosql      │      135000.0 │         1448 │             7.3 │          0.98 │
│ kubernetes │      145000.0 │          782 │             6.7 │          0.97 │
│ databricks │      128500.0 │         1517 │             7.3 │          0.94 │
│ docker     │      140000.0 │          777 │             6.7 │          0.93 │
│ gcp        │      133500.0 │          984 │             6.9 │          0.92 │
│ cassandra  │      147500.0 │          484 │             6.2 │          0.91 │
│ mysql      │      137500.0 │          772 │             6.6 │          0.91 │
│ tableau    │      124820.0 │         1220 │             7.1 │          0.89 │
│ flow       │      132750.0 │          838 │             6.7 │          0.89 │
│ oracle     │      125000.0 │         1039 │             6.9 │          0.87 │
│ pyspark    │      131000.0 │          765 │             6.6 │          0.87 │
│ bigquery   │      135000.0 │          598 │             6.4 │          0.86 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
/*