with sale as (
    select * from {{ ref('bronz_sale') }}
),

customer as (
    select * from {{ ref('bronz_dim_customer') }}
)   ,

product as (
    select * from {{ ref('bronz_dim_product') }}
)


select 
    s.sales_id,
    s.date_sk,
    s.net_amount,
    c.last_name,
    p.product_name
from sale s
left join customer c on s.customer_sk=c.customer_sk
left join product p on s.product_sk=p.product_sk

