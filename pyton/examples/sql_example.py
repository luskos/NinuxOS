# sql_example.py - pyton/sql.py: the language of PostgreSQL over tables kept as PyTon values.
# Runs the same under real Python (see pyton/test.py).
from sql import sql

db = {}


def run(text):
    try:
        r = sql(db, text)
    except ValueError as err:
        print("ERROR:", err)
        return 0
    if len(r["columns"]) > 0:
        print(" | ".join(r["columns"]))
        for row in r["rows"]:
            cells = []
            for v in row:
                if v is None:
                    cells.append("")
                elif v is True:
                    cells.append("t")
                elif v is False:
                    cells.append("f")
                else:
                    cells.append(str(v))
            print(" | ".join(cells))
    print(r["note"])
    return 1


run("CREATE TABLE people (name text, town varchar(40), age integer, pay numeric(8, 2))")
run("insert into people (name, town, age, pay) values ('Maria', 'Sofia', 34, 2100.5), ('Ivan', 'Plovdiv', 9, null), ('Elena', null, 51, 3300)")
run("INSERT INTO people VALUES ('O''Neil', 'Varna', 34, 1800)")
run("select * from people")
run("select name, age from people where age > 30 order by age desc")
run("select name, age * 2 + 1 as twice, pay / 2 from people where town is not null order by name limit 2")
run("select name from people where town = 'Sofia' or (age < 10 and not pay is not null)")
run("select name || ' of ' || town as who from people where town like '%ov%' or name like '_van'")
run("select name from people where pay > 2000")
run("select count(*) from people where pay is null")
run("select name, town = 'Sofia' as there, 7 / 2, -7 / 2, 7 / 2.0 from people order by town")
run("update people set age = age + 1, town = 'Burgas' where name = 'Ivan'")
run("select id, name, town, age from people where id = 2")
run("delete from people where age >= 51")
run("select count(*) from people")
run("insert into people (name) values ('late')")
run("select id, name from people order by id desc limit 1")
run("select nothing from people")
run("select * from nobody")
run("select name from people where age = 'old'")
run("select name frm people")
run("select 1 / 0 from people")
run("create table people (x int)")
run("drop table people")
run("select * from people")
print("-- a strict table, and a free one")
run("create table strict_one (name text, age integer, pay real, here boolean) strict")
run("insert into strict_one (name, age, pay, here) values ('Maria', 34, 2100.5, true), ('Ivan', 9, 3, null)")
run("insert into strict_one (name, age) values ('Elena', 'old')")
run("insert into strict_one (name, age) values (7, 51)")
run("update strict_one set age = 'ten' where name = 'Ivan'")
run("update strict_one set here = 1")
run("select name, age, pay, here from strict_one order by age")
run("create table free_one (name text, age integer)")
run("insert into free_one (name, age) values ('Elena', 'old'), (7, 51)")
run("select name, age from free_one")
print("-- all or nothing")
run("begin")
run("insert into strict_one (name, age) values ('Petar', 40)")
run("delete from free_one")
run("create table made_inside (x int)")
run("select count(*) from strict_one")
run("rollback")
run("select count(*) from strict_one")
run("select count(*) from free_one")
run("select * from made_inside")
run("start transaction")
run("update strict_one set age = age + 1")
run("commit")
run("select name, age from strict_one order by age")
run("commit")
run("begin")
run("begin")
run("abort")
print("-- several tables, groups")
run("create table towns (name text, land text, people integer)")
run("insert into towns (name, land, people) values ('Sofia', 'BG', 1280000), ('Plovdiv', 'BG', 340000), ('Varna', 'BG', 330000), ('Wien', 'AT', 1980000)")
run("create table folk (name text, town text, age integer, pay real)")
run("insert into folk (name, town, age, pay) values ('Maria', 'Sofia', 34, 2100.5), ('Ivan', 'Plovdiv', 9, null), ('Elena', 'Sofia', 51, 3300), ('Petar', 'Varna', 40, 1800), ('Anna', 'Graz', 28, 2500)")
run("select folk.name, towns.land, people from folk join towns on folk.town = towns.name order by folk.name")
run("select f.name, t.name as town, t.land from folk f left join towns t on f.town = t.name order by t.land desc, f.name")
run("select name from folk join towns on folk.town = towns.name")
run("select count(*), sum(age), avg(age), min(pay), max(pay), count(pay) from folk")
run("select town, count(*) as heads, sum(age) as years from folk group by town order by heads desc, town")
run("select t.land, count(*) as heads, max(f.age) from folk f join towns t on f.town = t.name group by t.land having count(*) > 0 order by t.land")
run("select town, count(*) from folk group by town having count(*) > 1")
run("select distinct land from towns order by land")
run("select name, people from towns order by people desc limit 2 offset 1")
run("select count(*) from folk where age > 100")
run("select max(age) from folk where age > 100")
run("select name from folk where count(*) > 1")
run("select f.name from folk f join nobody n on f.name = n.name")
