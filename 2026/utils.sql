drop database if exists aoc2026
go

create database aoc2026
go

use aoc2026
go

create schema aoc2026
go

create procedure aoc2026.load_from_file
    @table sysname,
    @column sysname,
    @file nvarchar(16),
    @row_terminator nvarchar(2) = '\n'
as
begin
    declare @view nvarchar(max) =
        'create view load_from_file as select '
      + quotename(@column) + ' from ' + quotename(@table)
    declare @sql nvarchar(max) =
        'bulk insert load_from_file from ' + quotename(@file, '''')
      + ' with (rowterminator = ' + quotename(@row_terminator, '''') + ')'
    exec sp_executesql @view
    exec sp_executesql @sql
    drop view load_from_file
end
go

create type aoc2026.t_int_list as table(n int)
go

create function aoc2026.product(
    @ns t_int_list readonly
)
returns bigint
as
begin
    return (select cast(round(exp(sum(log(n))), 0) as bigint) from @ns)
end
go

create function aoc2026.occurrences(
    @str varchar(max),
    @c char(1)
)
returns int
as
begin
    return len(@str) - len(replace(@str, @c, ''))
end
go
