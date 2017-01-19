> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ **tokens**




# Classes and Functions

## YyToken

<a name="YyToken" href="#YyToken">`#`</a>
delphin.tokens.**YyToken**(_id, start, end, lnk, paths, form, surface, ipos, lrules, pos_)


YyToken(id, start, end, lnk, paths, form, surface, ipos, lrules, pos)




## YyTokenLattice

<a name="YyTokenLattice" href="#YyTokenLattice">`#`</a>
delphin.tokens.**YyTokenLattice**(_tokens_)


A lattice of YY Tokens.

Args:
* tokens - a list of YyToken objects


Methods:

* <a name="YyTokenLattice-from_string" href="#YyTokenLattice-from_string">`#`</a>
  YyTokenLattice.**from_string**()
  
  Decode from the YY token lattice format.
  
  
* <a name="YyTokenLattice-from_list" href="#YyTokenLattice-from_list">`#`</a>
  YyTokenLattice.**from_list**()
  
  Decode from a list as from YyTokenLattice.to_list().
  
  
* <a name="YyTokenLattice-to_list" href="#YyTokenLattice-to_list">`#`</a>
  YyTokenLattice.**to_list**()
  
  Encode the token lattice as a list suitable for JSON serialization.
  
  


