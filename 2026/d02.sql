use aoc2026
go

drop table if exists color
go

create table color(
    id int identity(1, 1) primary key,
    initial char(1) not null,
    seq char(6) not null,
    constraint uq_color_initial unique (initial),
)
go

insert into color
values ('r', 'oygbvr'),
       ('o', 'ygbvro'),
       ('y', 'gbvroy'),
       ('g', 'bvroyg'),
       ('b', 'vroygb'),
       ('v', 'roygbv')
go

declare @prog varchar(max)
select @prog = replace(bulkcolumn, char(10), '')
from openrowset(bulk '/aoc2026/d02.txt', single_clob) as _
declare @curr_initial char(1), @last_waypoint char(1) = 'r', @dist_p1 int = 0, @i int = 1, @prog_len int = len(@prog)
while @i <= @prog_len
begin
    set @curr_initial = substring(@prog, @i, 1)
    if @curr_initial = @last_waypoint set @dist_p1 += 6
    else select @dist_p1 += charindex(@curr_initial, seq) from color where initial = @last_waypoint
    set @last_waypoint = @curr_initial
    set @i += 1
end

/*
-- First solve by input observation:
declare @rs int, @os int, @ys int, @gs int, @bs int, @vs int
select @rs = aoc2026.occurrences(@prog, 'r'),
       @os = aoc2026.occurrences(@prog, 'o'),
       @ys = aoc2026.occurrences(@prog, 'y'),
       @gs = aoc2026.occurrences(@prog, 'g'),
       @bs = aoc2026.occurrences(@prog, 'b'),
       @vs = aoc2026.occurrences(@prog, 'v')
select (@rs - 1) * 6 + 5,
       (@vs - 1) * 6 + 4,
       (@gs - 1) * 6 + 5,
       (@ys - 1) * 6 + 5,
        @os      * 6
select (@rs - 1) * 6 + 5
     + (@vs - 1) * 6 + 4
     + (@gs - 1) * 6 + 5
     + (@ys - 1) * 6 + 5
     +  @os      * 6
select @rs, @vs, @bs, @os, @ys, @gs
*/

declare @last int = (select min(id) from color where initial != 'r' and aoc2026.occurrences(@prog, initial) > 0), @dist_p2 int
select @dist_p2 = sum(
    case when aoc2026.occurrences(@prog, initial) = 0 then 0
         else (aoc2026.occurrences(@prog, initial) - iif(id != @last, 1, 0)) * 6
              + case
                    when id = @last then 0
                    when aoc2026.occurrences(@prog, substring(seq, len(seq) - 1, 1)) > 0 then 5
                    when aoc2026.occurrences(@prog, substring(seq, len(seq) - 2, 1)) > 0 then 4
                    when aoc2026.occurrences(@prog, substring(seq, len(seq) - 3, 1)) > 0 then 3
                    when aoc2026.occurrences(@prog, substring(seq, len(seq) - 4, 1)) > 0 then 2
                    when aoc2026.occurrences(@prog, substring(seq, len(seq) - 5, 1)) > 0 then 1
                end
    end
)
from color

select @dist_p1 p1, @dist_p2 p2
