> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ **repp**


A Regular-Expression Preprocessor (REPP) is a method of applying a
system of regular expressions for transformation and tokenization while
retaining character indices from the original input string.



# Classes and Functions

## REPPResult

<a name="REPPResult" href="#REPPResult">`#`</a>
delphin.repp.**REPPResult**(_string, startmap, endmap_)


REPPResult(string, startmap, endmap)



## REPPStep

<a name="REPPStep" href="#REPPStep">`#`</a>
delphin.repp.**REPPStep**(_input, output, operation, applied, startmap, endmap_)


REPPStep(input, output, operation, applied, startmap, endmap)



## REPP

<a name="REPP" href="#REPP">`#`</a>
delphin.repp.**REPP**(_name=None, modules=None, active=None_)


A Regular Expression Pre-Processor (REPP).

The normal way to create a new REPP is to read a .rpp file via the
REPP.from_file() classmethod. For REPPs that are defined in code,
there is the REPP.from_string() classmethod, which parses the same
definitions but does not require file I/O. Both methods, as does
the class's __init__() method, allow for pre-loaded and named
external *modules* to be provided, which allow for external group
calls (also see REPP.from_file() for implicit module loading). By
default, all external submodules are deactivated, but they can be
activated by adding the module names to *active* or, later, via
the REPP.activate() method.

A third classmethod, REPP.from_config(), reads a PET-style
configuration file (e.g., repp.set) which may specify the
available and active modules, and therefore does not take the
*modules* and *active* parameters.

Args:
* name - the name assigned to this module
* modules - a mapping from identifiers to REPP modules
* active - an iterable of default module activations


Methods:

* <a name="REPP-from_config" href="#REPP-from_config">`#`</a>
  REPP.**from_config**(_directory=None_)
  
  Instantiate a REPP from a PET-style .set configuration file.
  
  The *path* parameter points to the configuration file.
  Submodules are loaded from *directory*. If *directory* is not
  given, it is the directory part of *path*.
  
  Args:
  * path - the path to the REPP configuration file
  * directory - the directory in which to search for submodules
  
  
* <a name="REPP-from_file" href="#REPP-from_file">`#`</a>
  REPP.**from_file**(_directory=None, modules=None, active=None_)
  
  Instantiate a REPP from a .rpp file.
  
  The *path* parameter points to the top-level module. Submodules
  are loaded from *directory*. If *directory* is not given, it is
  the directory part of *path*.
  
  A REPP module may utilize external submodules, which may be
  defined in two ways. The first method is to map a module name
  to an instantiated REPP instance in *modules*. The second
  method assumes that an external group call `>abc` corresponds
  to a file `abc.rpp` in *directory* and loads that file. The
  second method only happens if the name (e.g., `abc`) does not
  appear in *modules*. Only one module may define a tokenization
  pattern.
  
  Args:
  * path - the path to the base REPP file to load
  * directory - the directory in which to search for submodules
  * modules - a mapping from identifiers to REPP modules
  * active - an iterable of default module activations
  
  
* <a name="REPP-from_string" href="#REPP-from_string">`#`</a>
  REPP.**from_string**(_name=None, modules=None, active=None_)
  
  Instantiate a REPP from a string.
  
  Args:
  * name - the name of the REPP module
  * modules - a mapping from identifiers to REPP modules
  * active - an iterable of default module activations
  
  
* <a name="REPP-activate" href="#REPP-activate">`#`</a>
  REPP.**activate**(_mod_)
  
  Set external module *mod* to active.
  
  
* <a name="REPP-deactivate" href="#REPP-deactivate">`#`</a>
  REPP.**deactivate**(_mod_)
  
  Set external module *mod* to inactive.
  
  
* <a name="REPP-apply" href="#REPP-apply">`#`</a>
  REPP.**apply**(_s, active=None_)
  
  Apply the REPP's rewrite rules to the input string *s*.
  
  Args:
  * s - the input string to process
  * active - a collection of external module names that may be
    applied if called
  
  Returns:
  
  a [REPPResult] object containing the processed string and
  characterization maps
  
  
* <a name="REPP-trace" href="#REPP-trace">`#`</a>
  REPP.**trace**(_s, active=None, verbose=False_)
  
  Rewrite string *s* like apply(), but yield each rewrite step.
  
  Args:
  * s - the input string to process
  * active - a collection of external module names that may be
    applied if called
  * verbose - if `False`, only output rules or groups that
    matched the input
  
  Yields:
  
  a [REPPStep] object for each intermediate rewrite step, and
  finally a [REPPResult] object after the last rewrite
  
  
* <a name="REPP-tokenize" href="#REPP-tokenize">`#`</a>
  REPP.**tokenize**(_s, pattern=None, active=None_)
  
  Rewrite and tokenize the input string *s*.
  
  Args:
  * s - the input string to process
  * pattern - the regular expression pattern on which to split
    tokens; defaults to `[  ]+`
  * active - a collection of external module names that may be
    applied if called
  
  Returns:
  
  a YyTokenLattice containing the tokens and their
  characterization information
  
  


