PyDelphin is a [Python](http://python.org) package with classes and functions
for interacting with [DELPH-IN](http://delph-in.net) representations, such
as Minimal Recursion Semantics (MRS), [incr tsdb()] profiles, and TDL
code.

## Documentation

* [Installation][]
* [[Tutorials]] - practical examples and instructions
  * [[Command-line Tutorial]] - how to use the `delphin` utility
  * [[Ace Tutorial]] - Interacting with the ACE processor from Python
  * [[Itsdb Tutorial]] - How to work with [incr tsdb()] profiles
  * [[Snippets]] - Useful bits of code
* [[API Reference]] - PyDelphin code documentation
  * [[delphin.interfaces]] - Python interfaces for external tools
    * [[delphin.interfaces.ace]] - parse and generate with ACE
    * [[delphin.interfaces.rest]] - request parse results from a web service
  * [[delphin.itsdb]] - querying or operating on [incr tsdb()] profiles
  * [[delphin.derivation]] - working with UDF derivation trees
  * [[delphin.mrs]] - reading, writing, converting, and interacting with \*MRS data
    * [[delphin.mrs.xmrs]] - internal \*MRS objects
    * [[delphin.mrs.query]] - inspect \*MRS objects
    * [[delphin.mrs.simplemrs]] - the SimpleMRS format
    * [[delphin.mrs.dmrx]] - the XML format for DMRS
    * [[delphin.mrs.eds]] - Elementary Dependency Structures
    * [[delphin.mrs.penman]] - the PENMAN encoding for \*MRS
    * [[(more...)|delphin.mrs#modules]]
  * [[delphin.tdl]] - parsing and querying TDL code
  * [[delphin.extra]] - Helpful extras, like [Pygments](http://pygments.org)-based
    syntax highlighters
* [Getting Involved][] - how to report issues and contribute code

## See Also...

* The [README](../tree/master/README.md)
* The [DELPH-IN Wiki](http://moin.delph-in.net/)
* [ACE](http://sweaglesw.com/linguistics/ace/) - the Answer Constraint Engine,
  an efficient processor for DELPH-IN HPSG grammars
* [Demophin](https://github.com/goodmami/demophin) - a web demo powered by
  PyDelphin and ACE

[Installation]: ../tree/master/README.md#installation-and-requirements
[Getting Involved]: ../tree/master/CONTRIBUTING.md

${ doc.render("API-Reference.mako", page="API Reference")}\
${ doc.render("_Footer.mako", page="_Footer")}
