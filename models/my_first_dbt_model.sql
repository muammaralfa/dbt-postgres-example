
/*
    Welcome to your first dbt model!
    Did you know that you can also configure models directly within SQL files?
    This will override configurations stated in dbt_project.yml

    Try changing "table" to "view" below
*/

{{ 
    config(
        materialized='table',
        alias='my_first_dbt_model'
    ) 
}}

select * 
from {{ source('public', 'users') }} 
where signup_date is not null
order by signup_date
