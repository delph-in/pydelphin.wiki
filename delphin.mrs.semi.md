> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [mrs](delphin.mrs) ▸ **semi**


Semantic Interfaces (SEM-I) describe the inventory of semantic
components in a grammar, include variables, properties, roles, and
predicates. This information can be used for validating semantic
structures or for filling out missing information in incomplete
representations.



# Classes and Functions

## Variable

<a name="Variable" href="#Variable">`#`</a>
delphin.mrs.semi.**Variable**(_type, supertypes, proplist_)


Variable(type, supertypes, proplist)


Methods:

* <a name="Variable-from_dict" href="#Variable-from_dict">`#`</a>
  Variable.**from_dict**()
  
  
* <a name="Variable-to_dict" href="#Variable-to_dict">`#`</a>
  Variable.**to_dict**()
  
  

## Role

<a name="Role" href="#Role">`#`</a>
delphin.mrs.semi.**Role**(_rargname, value, proplist=None, optional=False_)


Role(rargname, value, proplist, optional)


Methods:

* <a name="Role-from_dict" href="#Role-from_dict">`#`</a>
  Role.**from_dict**()
  
  
* <a name="Role-to_dict" href="#Role-to_dict">`#`</a>
  Role.**to_dict**()
  
  

## Property

<a name="Property" href="#Property">`#`</a>
delphin.mrs.semi.**Property**(_type, supertypes_)


Property(type, supertypes)


Methods:

* <a name="Property-from_dict" href="#Property-from_dict">`#`</a>
  Property.**from_dict**()
  
  
* <a name="Property-to_dict" href="#Property-to_dict">`#`</a>
  Property.**to_dict**()
  
  

## Predicate

<a name="Predicate" href="#Predicate">`#`</a>
delphin.mrs.semi.**Predicate**(_predicate, supertypes, synopses_)


Predicate(predicate, supertypes, synopses)


Methods:

* <a name="Predicate-from_dict" href="#Predicate-from_dict">`#`</a>
  Predicate.**from_dict**()
  
  
* <a name="Predicate-to_dict" href="#Predicate-to_dict">`#`</a>
  Predicate.**to_dict**()
  
  

## SemI

<a name="SemI" href="#SemI">`#`</a>
delphin.mrs.semi.**SemI**(_variables=None, properties=None, roles=None, predicates=None_)


A semantic interface.

SEM-Is describe the semantic inventory for a grammar. These include
the variable types, valid properties for variables, valid roles
for predications, and a lexicon of predicates with associated roles.

Args:
* variables - a mapping of (var, Variable)
* properties - a mapping of (prop, Property)
* roles - a mapping of (role, Role)
* predicates - a mapping of (pred, Predicate)


Methods:

* <a name="SemI-from_dict" href="#SemI-from_dict">`#`</a>
  SemI.**from_dict**()
  
  Instantiate a SemI from a dictionary representation.
  
  
* <a name="SemI-to_dict" href="#SemI-to_dict">`#`</a>
  SemI.**to_dict**()
  
  Return a dictionary representation of the SemI.
  
  

<a name="load" href="#load">`#`</a>
delphin.mrs.semi.**load**(_fn_)


Read the SEM-I beginning at the filename *fn* and return the SemI.

Args:
* fn - the filename of the top file for the SEM-I. Note: this must
  be a filename and not a file-like object.

Returns:

The SemI defined by *fn*



