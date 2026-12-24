use aoc2026
go

create table d01 (
    id int identity(1, 1) primary key,
    container_id int not null,
)
go

exec aoc2026.load_from_file 'd01', 'container_id', '/aoc2026/d01.txt'

declare @top_3 aoc2026.t_int_list, @last_3 aoc2026.t_int_list

insert into @top_3
select top 3 container_id
from d01
group by container_id
order by count(*) desc

insert into @last_3
select top 3 container_id
from d01
group by container_id
order by count(*)

select aoc2026.product(@top_3) p1, aoc2026.product(@last_3) p2
