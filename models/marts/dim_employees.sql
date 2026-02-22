{{config(materialized='table')}}

select 
distinct emp_id,emp_name,
department from {{ref('stg_employees')}}
