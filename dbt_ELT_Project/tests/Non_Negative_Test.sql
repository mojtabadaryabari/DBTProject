select * from
{{ ref('bronz_sale') }}
where net_amount<0