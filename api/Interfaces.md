
 > [[Home]] ▸ [[API Reference]] ▸ **Interfaces**

The `delphin.interfaces` package contains modules for interacting with
external tools through pyDelphin.

# ACE

`delphin.interfaces.ace`


## Classes


### AceProcess

<a name="ace_AceProcess" href="Interfaces#ace_AceProcess">#</a>
ace.**AceProcess**(_grm_, _cmdargs=None_, _executable=None_, _env=None_, _\*\*kwargs_)

Prepare and open a new ACE process. The _grm_ argument is a path to a
compiled grammar. _cmdargs_ (default: `[]`) is a list of additional
commandline arguments (and their values) passed to ACE. The executable
(e.g., binary or wrapper script) that runs ACE is given by _executable_
(default: `ace`). The _env_ argument (default: `None`)) is a dictionary
of environment variables to be used for the spawned ACE process.

The AceProcess class is not meant to be instantiated directly, but
rather via subclasses that define a `receive()` method.

> NOTE: ACE options that change the format of the output (e.g. `-T`,
> `-f`) should not be used, as it will break the ability of pyDelphin to
> interpret the output from ACE.

<a name="ace_AceProcess_send" href="Interfaces#ace_AceProcess_send">#</a>
ace.AceProcess.**send**(_datum_)

Send _datum_ to the stdin stream of the ACE process.

<a name="ace_AceProcess_receive" href="Interfaces#ace_AceProcess_receive">#</a>
ace.AceProcess.**receive**()

Return the stdout stream of the ACE process.

> NOTE: Trying to read from this when the stdout stream is empty will
> cause the process to hang while waiting for the next string. The
> subclasses of AceProcess override `receive()` so and only read lines
> until they recognize the end of an ACE response, and then return a
> [response dictionary](#response-objects).

<a name="ace_AceProcess_interact" href="Interfaces#ace_AceProcess_interact">#</a>
ace.AceProcess.**interact**(_datum_)

Send _datum_ to the stdin of the ACE process, receive the [response
dictionary](#response-objects), set the `INPUT` key to _datum_, and
return the response. Note that the `INPUT` key is not set if you use
[send()](#ace_AceProcess_send) and [receive()](#ace_AceProcess_receive)
separately.

<a name="ace_AceProcess_close" href="Interfaces#ace_AceProcess_close">#</a>
ace.AceProcess.**close**()

Close the ACE process.


### AceParser

<a name="ace_AceParser" href="Interfaces#ace_AceParser">#</a>
ace.**AceParser**(_grm_, _cmdargs=None_, _executable=None_, _env=None_, _\*\*kwargs_)

Open an ACE process for parsing. See [ace.AceProcess](#ace_AceProcess).

<a name="ace_AceParser_send" href="Interfaces#ace_AceParser_send">#</a>
ace.AceParser.**send**(_datum_)

See [ace.AceProcess.send()](#ace_AceProcess_send).

<a name="ace_AceParser_receive" href="Interfaces#ace_AceParser_receive">#</a>
ace.AceParser.**receive**()

Read and interpret the ACE parsing output, put the results and other
information in a [response dictionary](#response-objects), then return
the dictionary.

<a name="ace_AceParser_interact" href="Interfaces#ace_AceParser_interact">#</a>
ace.AceParser.**interact**(_datum_)

See [ace.AceProcess.interact()](#ace_AceProcess_interact).

<a name="ace_AceParser_close" href="Interfaces#ace_AceParser_close">#</a>
ace.AceParser.**close**()

See [ace.AceProcess.close()](#ace_AceProcess_close).


### AceGenerator

<a name="ace_AceGenerator" href="Interfaces#ace_AceGenerator">#</a>
ace.**AceGenerator**(_grm_, _cmdargs=None_, _executable=None_, _env=None_, _\*\*kwargs_)

Open an ACE process for generation. The `-e` option is implied and
therefore doesn't need to be specified on _cmdargs_. See
[ace.AceProcess](#ace_AceProcess).

<a name="ace_AceGenerator_send" href="Interfaces#ace_AceGenerator_send">#</a>
ace.AceGenerator.**send**(_datum_)

See [ace.AceProcess.send()](#ace_AceProcess_send).

<a name="ace_AceGenerator_receive" href="Interfaces#ace_AceGenerator_receive">#</a>
ace.AceGenerator.**receive**()

Read and interpret the ACE generation output, put the results and other
information in a [response dictionary](#response-objects), then return
the dictionary.

<a name="ace_AceGenerator_interact" href="Interfaces#ace_AceGenerator_interact">#</a>
ace.AceGenerator.**interact**(_datum_)

See [ace.AceProcess.interact()](#ace_AceProcess_interact).

<a name="ace_AceGenerator_close" href="Interfaces#ace_AceGenerator_close">#</a>
ace.AceGenerator.**close**()

See [ace.AceProcess.close()](#ace_AceProcess_close).


## Functions

<a name="ace_compile" href="Interfaces#ace_compile">#</a>
ace.**compile**(_cfg_path_, _out_path_, _log=None_)

Use ACE to compile the grammar whose ACE configuration file is at
_cfg_path_ and the compiled grammar will be written to _out_path_. By
default, logging messages from ACE are sent to stderr, but they can be
redirected to the _log_ stream.

<a name="ace_parse" href="Interfaces#ace_parse">#</a>
ace.**parse**(_dat_file_, _datum_, _\*\*kwargs_)

Parse a single _datum_ (e.g. a sentence) with the compiled grammar at
_dat_file_ and return a [response dictionary](#response-objects).
Additional keyword arguments are those allowed by
[ace.AceParser](#ace_AceParser). For example:

```python
>>> response = ace.parse(dat_file, datum, **kwargs)

```

This is similar to:

```python
>>> with ace.AceParser(dat_file, **kwargs) as parser:
...     response = parser.interact(datum)
...

```

<a name="ace_parse_from_iterable" href="Interfaces#ace_parse_from_iterable">#</a>
ace.**parse_from_iterable**(_dat_file_, _data_, _\*\*kwargs_)

Parse an iterable of _data_ (e.g. sentences) with the compiled grammar
at _dat_file_ and yield a [response dictionary](#response-objects) for
each. Additional keyword arguments are those allowed by
[ace.AceParser](#ace_AceParser). For example:

```python
>>> responses = ace.parse_from_iterable(dat_file, data, **kwargs)

```

This is similar to:

```python
>>> with ace.AceParser(dat_file, **kwargs) as parser:
...     responses = (parser.interact(datum) for datum in data)
...

```

<a name="ace_generate" href="Interfaces#ace_generate">#</a>
ace.**generate**(_dat_file_, _datum_, _\*\*kwargs_)

Generate from a single _datum_ (a SimpleMrs serialization) with the
compiled grammar at _dat_file_ and return a [response
dictionary](#response-objects). Additional keyword arguments are those
allowed by [ace.AceGenerator](#ace_AceGenerator). For example:

```python
>>> response = ace.generate(dat_file, datum, **kwargs)

```

This is similar to:

```python
>>> with ace.AceGenerator(dat_file, **kwargs) as generator:
...     response = generator.interact(datum)
...

```

<a name="ace_generate_from_iterable" href="Interfaces#ace_generate_from_iterable">#</a>
ace.**generate_from_iterable**(_dat_file_, _data_, _\*\*kwargs_)

Generate from an iterable of _data_ (SimpleMrs serializations) with the
compiled grammar at _dat_file_ and yield a [response
dictionary](#response-objects) for each. Additional keyword arguments are
those allowed by [ace.AceGenerator](#ace_AceGenerator). For example:

```python
>>> responses = ace.generate_from_iterable(dat_file, data, **kwargs)

```

This is similar to:

```python
>>> with ace.AceGenerator(dat_file, **kwargs) as generator:
...     responses = (generator.interact(datum) for datum in data)
...

```

## Response Objects

Both parsing and generation yield dictionaries containing the
interpreted output from ACE. The fields are:

| key        | value | notes |
| ---------- | ----- | ----- |
| 'INPUT'    | The datum sent to ACE for processing. | A sentence for parsing, or a SimpleMrs serialization of an MRS for generation. |
| 'SENT'     | The input sentence that ACE reports. | This is only set for parsing, and is likely the same as INPUT (differences might indicate a problem in the inter-process communication, such as encoding). |
| 'RESULTS'  | A list of dictionaries containing results data. | For parsing, the dicts have `'DERIV'` and `'MRS'` keys; for generation they have `'SENT'`. The list is empty for unsuccessful parses or realizations. |
| 'NOTES'    | A list of informational messages from ACE. | These do not indicate problems. |
| 'WARNINGS' | A list of warnings from ACE. | If the RESULTS list is empty, check these. |
| 'ERRORS'   | A list of errors from ACE. | If the RESULTS list is empty, check these. |
