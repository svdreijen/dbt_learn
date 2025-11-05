SELECT 
  id as customer_id,
  first_name,
  last_name

from {{ source('default_raw', 'jaffle_shop_customers')}}
