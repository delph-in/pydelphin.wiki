> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [interfaces](delphin.interfaces) ▸ **base**




# Classes and Functions

## ParseResult

<a name="ParseResult" href="#ParseResult">`#`</a>
delphin.interfaces.base.**ParseResult**(_?_)


A wrapper around a result dictionary to automate deserialization
for supported formats. A ParseResult is still a dictionary, so the
raw data can be obtained using dict access.


Methods:

* <a name="ParseResult-derivation" href="#ParseResult-derivation">`#`</a>
  ParseResult.**derivation**()
  
  Deserialize and return a Derivation object for UDF- or
  JSON-formatted derivation data; otherwise return the original
  string.
  
  
* <a name="ParseResult-tree" href="#ParseResult-tree">`#`</a>
  ParseResult.**tree**()
  
  Deserialize and return a labeled syntax tree. The tree data
  may be a standalone datum, or embedded in the derivation.
  
  
* <a name="ParseResult-mrs" href="#ParseResult-mrs">`#`</a>
  ParseResult.**mrs**()
  
  Deserialize and return an Mrs object for simplemrs or
  JSON-formatted MRS data; otherwise return the original string.
  
  
* <a name="ParseResult-eds" href="#ParseResult-eds">`#`</a>
  ParseResult.**eds**()
  
  Deserialize and return an Eds object for native- or
  JSON-formatted EDS data; otherwise return the original string.
  
  
* <a name="ParseResult-dmrs" href="#ParseResult-dmrs">`#`</a>
  ParseResult.**dmrs**()
  
  Deserialize and return a Dmrs object for JSON-formatted DMRS
  data; otherwise return the original string.
  
  

## ParseResponse

<a name="ParseResponse" href="#ParseResponse">`#`</a>
delphin.interfaces.base.**ParseResponse**(_?_)


A wrapper around the response dictionary for more convenient
access to results.


Methods:

* <a name="ParseResponse-results" href="#ParseResponse-results">`#`</a>
  ParseResponse.**results**()
  
  Return ParseResult objects for each result.
  
  
* <a name="ParseResponse-result" href="#ParseResponse-result">`#`</a>
  ParseResponse.**result**(_i_)
  
  Return a ParseResult object for the *i*th result.
  
  
* <a name="ParseResponse-tokens" href="#ParseResponse-tokens">`#`</a>
  ParseResponse.**tokens**(_tokenset='internal'_)
  
  Deserialize and return a YyTokenLattice object for the
  initial or internal token set, if provided, from the YY
  format or the JSON-formatted data; otherwise return the
  original string.
  
  Args:
  * tokenset - either `initial` or `internal` (default: `internal`)
  
  


