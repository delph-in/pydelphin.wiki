 
 > [[Home]] ▸ [[API Reference]] ▸ **Interfaces**

The `delphin.interfaces` package contains modules for interacting with
external tools through pyDelphin.

# ACE

`delphin.interfaces.ace`


## Classes


### AceProcess

ace.**AceProcess**(_grm_, _cmdargs=None_, _executable=None_, _env=None_, _\*\*kwargs_)


### AceParser

ace.**AceParser**(_grm_, _cmdargs=None_, _executable=None_, _env=None_, _\*\*kwargs_)


### AceGenerator

ace.**AceGenerator**(_grm_, _cmdargs=None_, _executable=None_, _env=None_, _\*\*kwargs_)


## Functions

<a name="ace_compile" href="Interfaces#ace_compile">#</a>
ace.**compile**(_cfg_path_, _out_path_, _log=None_)

<a name="ace_parse" href="Interfaces#ace_parse">#</a>
ace.**parse**(_dat_file_, _datum_, _\*\*kwargs_)

<a name="ace_parse_from_iterable" href="Interfaces#ace_parse_from_iterable">#</a>
ace.**parse_from_iterable**(_dat_file_, _data_, _\*\*kwargs_)

<a name="ace_generate" href="Interfaces#ace_generate">#</a>
ace.**generate**(_dat_file_, _datum_, _\*\*kwargs_)

<a name="ace_generate_from_iterable" href="Interfaces#ace_generate_from_iterable">#</a>
ace.**generate_from_iterable**(_dat_file_, _data_, _\*\*kwargs_)
