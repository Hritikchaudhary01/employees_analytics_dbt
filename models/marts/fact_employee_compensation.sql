{{config(materialized='table')}}

select 
    emp_id,
    emp_name,
    salary,
    updated_at
    from {{ref('stg_employees')}}