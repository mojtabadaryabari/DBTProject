

with dupquery as
(select *,
row_number() over(partition by id order by modifiedtime) as row_num
from
{{source('source', 'item')}}
)



select * from dupquery
where row_num=1






