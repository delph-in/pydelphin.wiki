# pyDelphin Wiki

Welcome to the wiki documentation of
[pyDelphin](https://github.com/goodmami/pydelphin). PyDelphin is a
[Python3](http://python.org) package with classes and functions for
interacting with [DELPH-IN](http://delph-in.net) representations, such
as Minimal Recursion Semantics (MRS), [incr tsdb()] profiles, and TDL
code.

## Getting Started

Requirements and installation instructions, along with simple usage
examples, are on
[pyDelphin's project page](https://github.com/goodmami/pydelphin).

## Packages

The pyDelphin libraries are all under the
[`delphin`](https://github.com/goodmami/pydelphin/tree/master/delphin)
package.

package | purpose
------- | -------
[`delphin.interfaces`](delphin.interfaces) | Python bindings for external tools like ACE
[`delphin.itsdb`](delphin.itsdb)           | Querying or operating on [incr tsdb()] profiles
[`delphin.mrs`](delphin.mrs)               | Reading, writing, and interacting with \*MRS data
[`delphin.tdl`](delphin.tdl)               | Parsing and querying TDL code
[`delphin.extra`](delphin.extra)           | Helpful extras, like [Pygments](http://pygments.org)-based syntax highlighters