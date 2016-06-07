pyDelphin is a [Python3](http://python.org) package with classes and functions
for interacting with [DELPH-IN](http://delph-in.net) representations, such
as Minimal Recursion Semantics (MRS), [incr tsdb()] profiles, and TDL
code.

## Documentation

* [Getting Started][] - requirements and installation
* [[API Reference]] - pyDelphin code documentation
  * [[delphin.interfaces]] - Python bindings for external tools like ACE
  * [[delphin.itsdb]] - querying or operating on [incr tsdb()] profiles
  * [[delphin.derivation]] - working with UDF derivation trees
  * [[delphin.mrs]] - reading, writing, converting, and interacting with \*MRS data
  * [[delphin.tdl]] - parsing and querying TDL code
  * [[delphin.extra]] - Helpful extras, like [Pygments](http://pygments.org)-based
    syntax highlighters
* [[Tutorials]] - practical examples and instructions
  * [[Ace Tutorial]] - Interacting with the ACE processor from Python
  * [[Itsdb Tutorial]] - Getting started working with [incr tsdb()] profiles
  * [[Command-line Tutorial]] - Perform basic operations from the command line
* [Getting Involved][] - how to report issues and contribute code

## See Also...

* The [README](../tree/master/README.md)
* The [DELPH-IN Wiki](http://moin.delph-in.net/)
* [ACE](http://sweaglesw.com/linguistics/ace/) - the Answer Constraint Engine,
  an efficient processor for DELPH-IN HPSG grammars
* [Demophin](https://github.com/goodmami/demophin) - a web demo powered by
  pyDelphin and ACE

[Getting Started]: ../tree/master/README.md#installation-and-requirements
[Getting Involved]: ../tree/master/CONTRIBUTING.md

${ doc.render("API-Reference.mako", page="API Reference")}\
${ doc.render("_Footer.mako", page="_Footer")}