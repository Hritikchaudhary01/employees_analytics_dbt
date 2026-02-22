
{{ config(materialized='view') }}

select 
    emp_id,
    upper(emp_name) as emp_name,
    upper(dept) as department,
    salary,
    updated_at
from {{ source('raw', 'employees_raw') }}