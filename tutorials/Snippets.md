
 > [[Home]] ▸ [[Tutorials]] ▸ **Snippets**

This is a collection of small bits of code to illustrate PyDelphin
usage.

# MRS

## MRS to DMRS conversion (file based)

```python
from delphin.mrs import simplemrs, dmrx
xs = simplemrs.load('corpus.mrs')
dmrx.dump(open('corpus.xml', 'w'), xs)
```

## MRS to DMRS conversion (string based)

```python
from delphin.mrs import simplemrs, dmrx
xs = simplemrs.loads('[ TOP: h0 ... ]', single=True)
ds = dmrx.dumps(xs, single=True)
```

# ACE

## Requesting a parse from ACE

```python
from delphin.interfaces import ace
response = ace.parse('path/to/grammar.dat', 'Dogs bark.')
for result in response.results():
    x = result.mrs()
```

## Starting an interactive ACE parser

```python
from delphin.interfaces import ace
with ace.AceParser('path/to/grammar.dat') as parser:
    for sent in list_of_sentences:
        response = parser.interact(sent)
```
