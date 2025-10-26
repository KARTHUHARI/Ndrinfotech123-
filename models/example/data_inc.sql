{{ config(materialized= 'incremental', unique_key='d_date') }}

select * from raw.jaffle_shop.Incremental_table
where d_date <= '2025-10-27'
 
 {% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    and d_date > (select max(d_date) from {{ this }}) 
 {% endif %}



 