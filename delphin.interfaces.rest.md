> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [interfaces](delphin.interfaces#1) ▸ **rest**
  
Client access to the RESTful API for DELPH-IN data.  

This module provides classes and functions for making requests to
servers that implement the DELPH-IN web API described here:  

```
http://moin.delph-in.net/ErgApi
```  

Basic access is available via the parse() and parse_from_iterable()
functions:  

```python
>>> from delphin.interfaces import rest
>>> url = 'http://erg.delph-in.net/rest/0.9/'
>>> rest.parse('Abrams slept.', server=url)
ParseResponse({'input': 'Abrams slept.', 'tcpu': 0.05, ...
>>> rest.parse_from_iterable(['Abrams slept.', 'It rained.'], server=url)
<generator object parse_from_iterable at 0x7f546661c258>
```  

If *server* is not provided, the default ERG server (as used above) is
used by default. Request parameters (described at
http://moin.delph-in.net/ErgApi) can be provided via the *params*
argument.  

These functions both instantiate and use the DelphinRestClient class,
which manages the connections to a server. It can be used directly:  

```python
>>> client = rest.DelphinRestClient(server=url)
>>> client.parse('Dogs chase cats.')
ParseResponse({'input': 'Dogs chase cats.', ...
```  

The server responds with JSON data, which is parsed to a dictionary.
The responses from DelphinRestClient.parse() are then wrapped in
ParseResponse objects, which provide two methods for inspecting the
results. `ParseResponse.result(i)` returns the *i*th result
(0-indexed), and `ParseResponse.results()` returns the list of all
results. The benefit of using these methods is that it wraps the
result dictionary in a ParseResult object, which provides methods for
automatically deserializing derivations, EDS, MRS, or DMRS data. For
example:  

```python
>>> r = client.parse('Dogs chase cats', params={'mrs':'json'})
>>> r.result(0)
ParseResult({'result-id': 0, 'score': 0.5938, ...
>>> r.result(0)['mrs']
{'variables': {'h1': {'type': 'h'}, 'x6': ...
>>> r.result(0).mrs()
<Xmrs object (udef dog chase udef cat) at 140000394933248>
```  

If pyDelphin does not support deserialization for a format provided by
the server (e.g. LaTeX output), the original string would be returned
(i.e. the same as via dict-access).  

Requires: requests (https://pypi.python.org/pypi/requests)  




## Classes and Functions

#### ParseResponse

<a name="ParseResponse-init" href="#ParseResponse-init">`#`</a>
delphin.interfaces.rest.**ParseResponse**(_?_)
  
A wrapper around the response dictionary for more convenient
access to results.  




**Methods**

* <a name="ParseResponse-results" href="#ParseResponse-results">`#`</a>
  ParseResponse.**results**()
    
  Return ParseResult objects for each result.  
  
  
* <a name="ParseResponse-result" href="#ParseResponse-result">`#`</a>
  ParseResponse.**result**(_i_)
    
  Return a ParseResult object for the *i*th result.  
  
  

--
#### ParseResult

<a name="ParseResult-init" href="#ParseResult-init">`#`</a>
delphin.interfaces.rest.**ParseResult**(_?_)
  
A wrapper around a result dictionary to automate deserialization
for supported formats. A ParseResult is still a dictionary, so the
raw data can be obtained using dict access.  




**Methods**

* <a name="ParseResult-derivation" href="#ParseResult-derivation">`#`</a>
  ParseResult.**derivation**()
    
  Deserialize and return a Derivation object for UDF- or
  JSON-formatted derivation data; otherwise return the original
  string.  
  
  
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
  
  

--
#### DelphinRestClient

<a name="DelphinRestClient-init" href="#DelphinRestClient-init">`#`</a>
delphin.interfaces.rest.**DelphinRestClient**(_server='http://erg.delph-in.net/rest/0.9/'_)
  
A class for managing requests to a DELPH-IN web API server.  




**Methods**

* <a name="DelphinRestClient-parse" href="#DelphinRestClient-parse">`#`</a>
  DelphinRestClient.**parse**(_sentence, params=None, headers=None_)
    
  Request a parse of *sentence* and return the response.  
  
  **Args**
  
  * `sentence` (str) - sentence to be parsed  
  * `params` (dict) - a dictionary of request parameters  
  * `headers` (dict) - a dictionary of additional request headers  
  
  **Returns**
  
  A ParseResponse containing the results, if the request was
  successful.  
  
  **Raises**
  
  A requests.HTTPError is raised if the status code was not
  200.  
  
  

--
<a name="parse" href="#parse">`#`</a>
delphin.interfaces.rest.**parse**(_input, server='http://erg.delph-in.net/rest/0.9/', params=None, headers=None_)
  
Request a parse of *input* on *server* and return the response.  


**Args**

* `input` (str) - sentence to be parsed  
* `server` (str) - the url for the server (the default LOGON server
  is used by default)  
* `params` (dict) - a dictionary of request parameters  
* `headers` (dict) - a dictionary of additional request headers  

**Returns**

A ParseResponse containing the results, if the request was
successful.  


**Raises**

A requests.HTTPError is raised if the status code was not 200.  



<a name="parse_from_iterable" href="#parse_from_iterable">`#`</a>
delphin.interfaces.rest.**parse_from_iterable**(_inputs, server='http://erg.delph-in.net/rest/0.9/', params=None, headers=None_)
  
Request parses for all *inputs*.  


**Args**

* `inputs` (iterable) - sentences to parse  
* `server` (str) - the url for the server (the default LOGON server
  is used by default)  
* `params` (dict) - a dictionary of request parameters  
* `headers` (dict) - a dictionary of additional request headers  

**Yields**

ParseResponse objects for each successful response.  


**Raises**

A requests.HTTPError is raised for the first response with
a status code that is not 200.  




