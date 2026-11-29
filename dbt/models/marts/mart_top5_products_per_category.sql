select * from (
    select p.category, p.product_name,
           sum(f.total_amount) as revenue,
           row_number() over (partition by p.category order by sum(f.total_amount) desc) as rn
    from {{ ref('fact_sales') }} f
    join {{ ref('dim_product') }} p on f.product_id = p.product_id
    group by p.category, p.product_name
)
where rn <= 5