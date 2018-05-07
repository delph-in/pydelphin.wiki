> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [interfaces](delphin.interfaces) ▸ **ace**


An interface for the ACE processor.

This module provides classes and functions for managing interactive
communication with an open ACE process.

The [AceParser], [AceTransferer], and [AceGenerator] classes are used
for parsing, transferring, and generating with ACE. All are subclasses
of [AceProcess], which connects to ACE in the background, sends it data
via its stdin, and receives responses via its stdout. Responses from ACE
are interpreted so the data is more accessible in Python.

:warning: *Instantiating [AceParser], [AceTransferer], or [AceGenerator]
opens ACE in a subprocess, so take care to [close](#AceProcess-close)
the process when finished (or, alternatively, instantiate the class in a
context manager).*

Interpreted responses are stored in a dictionary-like [ParseResponse]
object. When queried like a dictionary, these objects return the raw
response strings. When queried via its methods, the PyDelphin models of
the data are returned. The response objects may contain a number of
[ParseResult] objects. These objects similarly provide raw-string
access via dictionary keys and PyDelphin-model access via methods. Here
is an example of parsing a sentence with [AceParser]:

```python
>>> with AceParser('erg-1214-x86-64-0.9.24.dat') as parser:
...     response = parser.interact('Cats sleep.')
...     print(response.result(0)['mrs'])
...     print(response.result(0).mrs())
... 
[ LTOP: h0 INDEX: e2 [ e SF: prop TENSE: pres MOOD: indicative PROG: - PERF: - ] RELS: < [ udef_q<0:4> LBL: h4 ARG0: x3 [ x PERS: 3 NUM: pl IND: + ] RSTR: h5 BODY: h6 ]  [ _cat_n_1<0:4> LBL: h7 ARG0: x3 ]  [ _sleep_v_1<5:11> LBL: h1 ARG0: e2 ARG1: x3 ] > HCONS: < h0 qeq h1 h5 qeq h7 > ]
<Xmrs object (udef cat sleep) at 139880862399696>
```

Functions exist for non-interactive communication with ACE: [parse()]
and [parse_from_iterable()] open and close an AceParser instance;
[transfer()] and [transfer_from_iterable()] open and close an
AceTransferer instance; and [generate()] and [generate_from_iterable()]
open and close an [AceGenerator] instance. Note that these functions
open a new ACE subprocess every time they are called, so if you have
many items to process, it is more efficient to use
[parse_from_iterable()], [transfer_from_iterable()], or
[generate_from_iterable()] than the single-item versions.

Requires: ACE (http://sweaglesw.org/linguistics/ace/)

[AceProcess]: #AceProcess
[AceParser]: #AceParser
[AceTransferer]: #AceTransferer
[AceGenerator]: #AceGenerator
[parse()]: #parse
[parse_from_iterable()]: #parse_from_iterable
[transfer()]: #transfer
[transfer_from_iterable()]: #transfer_from_iterable
[generate()]: #generate
[generate_from_iterable()]: #generate_from_iterable
[ParseResponse]: delphin.interfaces.base#ParseResponse
[ParseResult]: delphin.interfaces.base#ParseResult



# Classes and Functions

## AceProcess

<a name="AceProcess" href="#AceProcess">`#`</a>
delphin.interfaces.ace.**AceProcess**(_grm, cmdargs=None, executable=None, env=None, tsdbinfo=True, kwargs_)


The base class for interfacing ACE.

This manages most subprocess communication with ACE, but does not
interpret the response returned via AceProcess.receive().
Subclasses override receive() to interpret the task-specific
response formats.

Args:
* grm - the path to the compiled grammar file
* cmdargs (list) - a list of command-line arguments for ACE;
  note that arguments and their values should be
  separate entries, e.g. ['-n', '5']
* executable - the path to the ACE binary; if `None`, ACE is
  assumed to be callable via `ace`
* env (dict) - environment variables to pass to the ACE
  subprocess
* tsdbinfo - if True and ACE is compatible, gather additional
  information from ACE's --tsdb-stdout option


Methods:

* <a name="AceProcess-send" href="#AceProcess-send">`#`</a>
  AceProcess.**send**(_datum_)
  
  Send *datum* (e.g. a sentence or MRS) to ACE.
  
  
* <a name="AceProcess-receive" href="#AceProcess-receive">`#`</a>
  AceProcess.**receive**()
  
  Return the stdout response from ACE.
  
  Warning:
  
  Reading beyond the last line of stdout from ACE can cause
  the process to hang while it waits for the next line.
  
  
* <a name="AceProcess-interact" href="#AceProcess-interact">`#`</a>
  AceProcess.**interact**(_datum_)
  
  Send *datum* to ACE and return the response.
  
  
* <a name="AceProcess-close" href="#AceProcess-close">`#`</a>
  AceProcess.**close**()
  
  Close the ACE process.
  
  

## AceParser

<a name="AceParser" href="#AceParser">`#`</a>
delphin.interfaces.ace.**AceParser**(_grm, cmdargs=None, executable=None, env=None, tsdbinfo=True, kwargs_)


A class for managing parse requests with ACE.

See [AceProcess] for initialization parameters.


Methods:

* <a name="AceParser-send" href="#AceParser-send">`#`</a>
  AceParser.**send**(_datum_)
  
  Send *datum* (e.g. a sentence or MRS) to ACE.
  
  
* <a name="AceParser-receive" href="#AceParser-receive">`#`</a>
  AceParser.**receive**()
  
  Return the stdout response from ACE.
  
  Warning:
  
  Reading beyond the last line of stdout from ACE can cause
  the process to hang while it waits for the next line.
  
  
* <a name="AceParser-interact" href="#AceParser-interact">`#`</a>
  AceParser.**interact**(_datum_)
  
  Send *datum* to ACE and return the response.
  
  
* <a name="AceParser-close" href="#AceParser-close">`#`</a>
  AceParser.**close**()
  
  Close the ACE process.
  
  

## AceTransferer

<a name="AceTransferer" href="#AceTransferer">`#`</a>
delphin.interfaces.ace.**AceTransferer**(_grm, cmdargs=None, executable=None, env=None, tsdbinfo=False, kwargs_)


A class for managing transfer requests with ACE.

See [AceProcess] for initialization parameters.


Methods:

* <a name="AceTransferer-send" href="#AceTransferer-send">`#`</a>
  AceTransferer.**send**(_datum_)
  
  Send *datum* (e.g. a sentence or MRS) to ACE.
  
  
* <a name="AceTransferer-receive" href="#AceTransferer-receive">`#`</a>
  AceTransferer.**receive**()
  
  Return the stdout response from ACE.
  
  Warning:
  
  Reading beyond the last line of stdout from ACE can cause
  the process to hang while it waits for the next line.
  
  
* <a name="AceTransferer-interact" href="#AceTransferer-interact">`#`</a>
  AceTransferer.**interact**(_datum_)
  
  Send *datum* to ACE and return the response.
  
  
* <a name="AceTransferer-close" href="#AceTransferer-close">`#`</a>
  AceTransferer.**close**()
  
  Close the ACE process.
  
  

## AceGenerator

<a name="AceGenerator" href="#AceGenerator">`#`</a>
delphin.interfaces.ace.**AceGenerator**(_grm, cmdargs=None, executable=None, env=None, tsdbinfo=True, kwargs_)


A class for managing realization requests with ACE.

See [AceProcess] for initialization parameters.


Methods:

* <a name="AceGenerator-send" href="#AceGenerator-send">`#`</a>
  AceGenerator.**send**(_datum_)
  
  Send *datum* (e.g. a sentence or MRS) to ACE.
  
  
* <a name="AceGenerator-receive" href="#AceGenerator-receive">`#`</a>
  AceGenerator.**receive**()
  
  Return the stdout response from ACE.
  
  Warning:
  
  Reading beyond the last line of stdout from ACE can cause
  the process to hang while it waits for the next line.
  
  
* <a name="AceGenerator-interact" href="#AceGenerator-interact">`#`</a>
  AceGenerator.**interact**(_datum_)
  
  Send *datum* to ACE and return the response.
  
  
* <a name="AceGenerator-close" href="#AceGenerator-close">`#`</a>
  AceGenerator.**close**()
  
  Close the ACE process.
  
  

<a name="compile" href="#compile">`#`</a>
delphin.interfaces.ace.**compile**(_cfg_path, out_path, executable=None, env=None, log=None_)


Use ACE to compile a grammar.

Args:
* cfg_path - the path to the ACE config file
* out_path - the path where the compiled grammar will be written
* executable - the path to the ACE binary; if `None`, ACE is
  assumed to be callable via `ace`
* env (dict) - environment variables to pass to the ACE
  subprocess
* log - if given, the path where ACE's stdout and stderr compile
  messages will be written


<a name="parse_from_iterable" href="#parse_from_iterable">`#`</a>
delphin.interfaces.ace.**parse_from_iterable**(_grm, data, kwargs_)


Parse each sentence in *data* with ACE using *grm*.

Args:
* grm - the path to the grammar image
* data (iterable) - the sentences to parse
* kwargs - additional keyword arguments to pass to the AceParser


<a name="parse" href="#parse">`#`</a>
delphin.interfaces.ace.**parse**(_grm, datum, kwargs_)


Parse sentence *datum* with ACE using *grm*.

Args:
* grm - the path to the grammar image
* datum - the sentence to parse
* kwargs - additional keyword arguments to pass to the AceParser


<a name="transfer_from_iterable" href="#transfer_from_iterable">`#`</a>
delphin.interfaces.ace.**transfer_from_iterable**(_grm, data, kwargs_)


Transfer from each MRS in *data* with ACE using *grm*.

Args:
* grm - the path to the grammar image
* data (iterable) - the SimpleMRS strings to transfer from
* kwargs - additional keyword arguments to pass to the
  AceTransferer


<a name="transfer" href="#transfer">`#`</a>
delphin.interfaces.ace.**transfer**(_grm, datum, kwargs_)


Transfer from the MRS *datum* with ACE using *grm*.

Args:
* grm - the path to the grammar image
* datum - the SimpleMRS string to transfer from
* kwargs - additional keyword arguments to pass to the
  AceTransferer


<a name="generate_from_iterable" href="#generate_from_iterable">`#`</a>
delphin.interfaces.ace.**generate_from_iterable**(_grm, data, kwargs_)


Generate from each MRS in *data* with ACE using *grm*.

Args:
* grm - the path to the grammar image
* data (iterable) - the SimpleMRS strings to generate from
* kwargs - additional keyword arguments to pass to the
  AceGenerator


<a name="generate" href="#generate">`#`</a>
delphin.interfaces.ace.**generate**(_grm, datum, kwargs_)


Generate from the MRS *datum* with ACE using *grm*.

Args:
* grm - the path to the grammar image
* datum - the SimpleMRS string to generate from
* kwargs - additional keyword arguments to pass to the
  AceGenerator



