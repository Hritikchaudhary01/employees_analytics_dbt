{% snapshot employees_salary_snapshot %}

{{
    config(
        target_schema='audit',
        unique_key='emp_id',
        strategy='check',
        check_cols=['salary']
    )
}}

select
    emp_id,
    emp_name,
    salary
from {{ ref('fact_employee_compensation') }}

{% endsnapshot %}