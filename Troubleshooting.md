This page is for documenting difficulties and workarounds with PyDelphin. If the problem is a bug in PyDelphin, please also file an [issue](../../issues).

## Parsing errors with delphin.interfaces.ace on Mac

If you are parsing on a Mac using Ace 0.9.24 and PyDelphin 0.6.0, you may encounter an error on parsing:

```python
> ace.parse('/Users/David/Documents/School/DELPH-IN/erg/erg-1214-osx-0.9.24.dat', 'The man jumped.')
```

The error of the following type

```python
> delphin.lib.pegre.PegreChoiceError: At position 0: 
>   At position 0: 
>   At position 0: Expected to match: -?(0|[1-9]\d*)(\.\d+[eE][-+]?|\.|[eE][-+]?)\d+
>   At position 0: Expected to match: -?\d+
>   At position 0: 
>   At position 0: Expected to match: "[^"\\]*(?:\\.[^"\\]*)*"
>   At position 0: Expected to match: (?:[^"\s\(\)\[\]\{\}\\;]+|\\.)+
>   At position 12: Expected to match: \)\s*
```

may be solved by adding to the parse command tsdbinfo=False, e.g.

```python
> ace.parse('/Users/David/Documents/School/DELPH-IN/erg/erg-1214-osx-0.9.24.dat', 'The man jumped.', tsdbinfo=False)
```

The presumed source of the error (under investigation) is interleaving the stdout and stderr of the Ace parser.