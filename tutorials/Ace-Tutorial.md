
 > [[Home]] ▸ [[Tutorials]] ▸ **ACE Tutorial**

[ACE][] is one of the most efficient parser/generators for DELPH-IN
grammars, and has an impressively fast start-up time. pyDelphin tries to
make it easier to use ACE from Python with the
[delphin.interfaces.ace][] wrapper, which provides functions and classes
for compiling grammars, parsing, and generating.

In this tutorial, `delphin.interfaces.ace` is assumed to be imported as
`ace`, as in the following:

```python
>>> from delphin.interfaces import ace

```

## Compiling a Grammar

The [ace.compile()](Interfaces#ace_compile) function can be used to
compile a grammar from its source. It takes two arguments, the location
of the ACE configuration file and the path of the compiled grammar to be
written. For instance (assume the current working directory is the
grammar directory):

```python
>>> ace.compile('ace/config.tdl', 'zhs.dat')

```

This is equivalent to running the following from the commandline (again,
from the grammar directory):

```bash
[/home/goodmami/zhong/cmn/zhs/]$ ace -g ace/config.tdl -G zhs.dat
```

All of the following topics assume that a compiled grammar exists.

## Parsing

The ACE interface handles the interaction between Python and ACE, giving
ACE the arguments to parse and then interpreting the output back into
Python data structures.

The easiest way to parse a single sentence is with the [ace.parse()][]
function. Its first argument is the path to the compiled grammar, and
the second is the string to parse:

```python
>>> response = ace.parse('zhs.dat', '狗 叫 了')
>>> len(response['RESULTS'])
8
>>> response['RESULTS'][0]['MRS']
'[ LTOP: h0 INDEX: e2 [ e SF: prop-or-ques E.ASPECT: perfective ] RELS: < [ "_狗_n_1_rel"<0:1> LBL: h4 ARG0: x3 [ x SPECI: + SF: prop COG-ST: uniq-or-more PNG.PERNUM: pernum PNG.GENDER: gender PNG.ANIMACY: animacy ] ]  [ generic_q_rel<-1:-1> LBL: h5 ARG0: x3 RSTR: h6 BODY: h7 ]  [ "_叫_v_3_rel"<2:3> LBL: h1 ARG0: e2 ARG1: x3 ARG2: x8 [ x SPECI: bool SF: prop COG-ST: cog-st PNG.PERNUM: pernum PNG.GENDER: gender PNG.ANIMACY: animacy ] ] > HCONS: < h0 qeq h1 h6 qeq h4 > ICONS: < e2 non-focus x8 > ]'

```

Notice that the response is a Python dictionary. These objects are
described in the [ACE API documentation](Interfaces#response-objects).

A sequence of sentences can be parsed, yielding a sequence of results,
using [ace.parse_from_iterable()][]:

```python
>>> for response in ace.parse_from_iterable('zhs.dat', ['狗 叫 了', '狗 叫']):
...     print(len(response['RESULTS']))
...
8
5

```

Both [ace.parse()][] and [ace.parse_from_iterable()][] use the
[ace.AceParser][] class for interacting with ACE. This class can also be
instantiated directly and interacted with as long as the process is
open, but don't forget to close the process when done.

```python
>>> parser = ace.AceParser('zhs.dat')
>>> len(parser.interact('狗 叫 了')['RESULTS'])
8
>>> parser.close()
0

```

The class can also be used as a context manager, which removes the need
to explicitly close the ACE process.

```python
>>> with ace.AceParser('zhs.dat') as parser:
...     print(len(parser.interact('狗 叫 了')['RESULTS']))
...
8

```

The [ace.AceParser][] class and [ace.parse()][] and
[ace.parse_from_iterable()][] functions all take additional arguments
for affecting how ACE is accessed. Those are detailed
[below](#additionalarguments).


## Generating

Generating sentences from semantics parallels the way parsing is done,
but rather than a sentence, the [SimpleMrs][] serialization of the
semantics is given as input.

You can generate from a single semantic representation with
[ace.generate()][]:

```python
>>> m = '''
... [ LTOP: h0
...   RELS: < [ "_rain_v_1_rel" LBL: h1 ARG0: e2 [ e TENSE: pres ] ] >
...   HCONS: < h0 qeq h1 > ]'''
>>> response = ace.generate('erg.dat', m)
>>> response['RESULTS'][0]['SENT']
'It rains.'

```

Again, the response is a Python dictionary, described in the [ACE API
documentation](Interfaces#response-objects).

You can also generate from a list of MRSs with
[ace.generate_from_iterable()][]:

```python
>>> responses = list(ace.generate_from_iterable('erg.dat', [m, m]))
>>> len(responses)
2

```

Or instantiate a generation process with [ace.AceGenerator][]:

```python
>>> generator = ace.AceGenerator('erg.dat')
>>> generator.interact(m)['RESULTS'][0]['SENT']
'It rains.'
>>> generator.close()

```

And the process can be used as a context manager:

```python
>>> with ace.AceGenerator('erg.dat') as generator:
...     print(generator.iteract(m)['RESULTS'][0]['SENT'])
...
'It rains.'

```

## Additional Arguments

The [ace.parse()][], [ace.parse_from_iterable()][], [ace.generate()][],
and [ace.generate_from_iterable()][] functions share several keyword
arguments with the [ace.AceParser][] and [ace.AceGenerator][] classes,
respectively. These additional arguments can be used to affect how ACE
is called or the environment used when calling it. They are:

| parameter  | argument value |
| ---------- | -------------- |
| cmdargs    | A list of commandline arguments to ACE, e.g., `['-n', '5']` |
| executable | The path to the ACE executable (not necessarily the ACE binary---it could be a wrapper, but should take the same arguments) |
| env        | A dictionary of environment variables. |

For example, if ACE is at `/opt/ace-0.9.20/ace` and one wants to only report
the top 10 parses, the following can be used:

```python
>>> ace.parse(
...     'eng.dat',
...     'Dogs bark and cats sleep soundly.',
...      cmdargs=['-n', '10'],
...      executable='/opt/ace-0.9.20/ace'
... )

```

## Troubleshooting

Some environments have an encoding that isn't compatible with what ACE
expects. One way to mitigate this issue is to pass in the appropriate
environment variables via the `env` parameter. For example:

```python
>>> import os
>>> env = os.environ
>>> env['LANG'] = 'en_US.UTF8'
>>> ace.parse('zhs.dat', '狗 叫 了', env=env)

```

[ACE]: http://sweaglesw.org/linguistics/ace/
[delphin.interfaces.ace]: Interfaces#ACE
[ace.parse()]: Interfaces#ace_parse
[ace.parse_from_iterable()]: Interfaces#ace_parse_from_iterable
[ace.AceParser]: Interfaces#aceparser
[ace.generate()]: Interfaces#ace_generate
[ace.generate_from_iterable()]: Interfaces#ace_generate_from_iterable
[ace.AceGenerator]: Interfaces#acegenerator
[SimpleMrs]: Mrs-Serialization#simplemrs
