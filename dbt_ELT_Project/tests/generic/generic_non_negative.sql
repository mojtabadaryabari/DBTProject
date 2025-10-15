{%test generic_non_neg_test(model,col)%}

select * from
{{model}}

where col<0

{%endtest%}

