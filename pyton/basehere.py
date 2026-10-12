# basehere.py - the database of this machine, for a program of NinuxOS (v3.1.75; T108).
#
#   from based import db_ask
#   from basehere import db_open, db_now
#   s = db_open()
#   r = db_ask(s, "select name, age from people where age > 30 order by 1", db_now())
#   for line in r["rows"]: ...
#
# db_open joins pyton/based.py to the system: the database's own place on the disk (base_room, base_read,
# base_write) and, for a disk that has none and for tables made before there was one, the texts of the cabinet.
# A program that uses it also names, in its own imports, something of basedisk, sql and tables - based.py is
# written with them. This file is the only one of the database that calls the system, so it is not run under
# real Python.


def _bh_room():
    return base_room()


def _bh_read(at, sectors):
    return base_read(at, sectors)


def _bh_write(at, text):
    return base_write(at, text)


def _bh_has(name):
    return meta_of(name, "type") == "text"


def _bh_load(name):
    return load_text(name)


def _bh_save(name, text):
    save_text(name, text)
    return 1


def db_open():
    return db_start([_bh_room, _bh_read, _bh_write], [_bh_has, _bh_load, _bh_save])


def db_now():
    return [int(system("year")), int(system("month")), int(system("day")), int(system("hour")), int(system("minute")), int(system("second"))]
