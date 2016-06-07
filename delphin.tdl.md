> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ **tdl**
  
Classes and functions for parsing and inspecting TDL.  

This module makes it easy to inspect what is written on definitions in
Typed Description Language (TDL), but it doesn't interpret type
hierarchies (such as by performing unification, subsumption
calculations, or creating GLB types). That is, while it wouldn't be
useful for creating a parser, it is useful if you want to statically
inspect the types in a grammar and the constraints they apply.  




## Classes and Functions

#### TdlDefinition

<a name="TdlDefinition-init" href="#TdlDefinition-init">`#`</a>
delphin.tdl.**TdlDefinition**(_supertypes=None, featvals=None, comment=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

* <a name="TdlDefinition-default" href="#TdlDefinition-default">`#`</a>
  TdlDefinition.**default**()
    
* <a name="TdlDefinition-local_constraints" href="#TdlDefinition-local_constraints">`#`</a>
  TdlDefinition.**local_constraints**()
    

--
#### TdlConsList

<a name="TdlConsList-init" href="#TdlConsList-init">`#`</a>
delphin.tdl.**TdlConsList**(_supertypes=None, featvals=None, comment=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

* <a name="TdlConsList-default" href="#TdlConsList-default">`#`</a>
  TdlConsList.**default**()
    
* <a name="TdlConsList-local_constraints" href="#TdlConsList-local_constraints">`#`</a>
  TdlConsList.**local_constraints**()
    
* <a name="TdlConsList-values" href="#TdlConsList-values">`#`</a>
  TdlConsList.**values**()
    

--
#### TdlDiffList

<a name="TdlDiffList-init" href="#TdlDiffList-init">`#`</a>
delphin.tdl.**TdlDiffList**(_supertypes=None, featvals=None, comment=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

* <a name="TdlDiffList-default" href="#TdlDiffList-default">`#`</a>
  TdlDiffList.**default**()
    
* <a name="TdlDiffList-local_constraints" href="#TdlDiffList-local_constraints">`#`</a>
  TdlDiffList.**local_constraints**()
    
* <a name="TdlDiffList-values" href="#TdlDiffList-values">`#`</a>
  TdlDiffList.**values**()
    

--
#### TdlType

<a name="TdlType-init" href="#TdlType-init">`#`</a>
delphin.tdl.**TdlType**(_identifier, definition, coreferences=None_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

* <a name="TdlType-default" href="#TdlType-default">`#`</a>
  TdlType.**default**()
    
* <a name="TdlType-local_constraints" href="#TdlType-local_constraints">`#`</a>
  TdlType.**local_constraints**()
    

--
#### TdlInflRule

<a name="TdlInflRule-init" href="#TdlInflRule-init">`#`</a>
delphin.tdl.**TdlInflRule**(_identifier, affix=None, kwargs_)
  
A TdlDefinition is like a TypedFeatureStructure but each structure
may have a list of supertypes instead of a type. It also allows for
comments.  




**Methods**

* <a name="TdlInflRule-default" href="#TdlInflRule-default">`#`</a>
  TdlInflRule.**default**()
    
* <a name="TdlInflRule-local_constraints" href="#TdlInflRule-local_constraints">`#`</a>
  TdlInflRule.**local_constraints**()
    

--
<a name="tokenize" href="#tokenize">`#`</a>
delphin.tdl.**tokenize**(_s_)
  
<a name="lex" href="#lex">`#`</a>
delphin.tdl.**lex**(_stream_)
  
Yield (line_no, event, obj)  



<a name="parse" href="#parse">`#`</a>
delphin.tdl.**parse**(_f_)
  
<a name="parse_typedef" href="#parse_typedef">`#`</a>
delphin.tdl.**parse_typedef**(_tokens_)
  
<a name="parse_affixes" href="#parse_affixes">`#`</a>
delphin.tdl.**parse_affixes**(_tokens_)
  
<a name="parse_conjunction" href="#parse_conjunction">`#`</a>
delphin.tdl.**parse_conjunction**(_tokens_)
  
<a name="parse_avm" href="#parse_avm">`#`</a>
delphin.tdl.**parse_avm**(_tokens_)
  
<a name="parse_attr_val" href="#parse_attr_val">`#`</a>
delphin.tdl.**parse_attr_val**(_tokens_)
  
<a name="parse_cons_list" href="#parse_cons_list">`#`</a>
delphin.tdl.**parse_cons_list**(_tokens_)
  
<a name="parse_diff_list" href="#parse_diff_list">`#`</a>
delphin.tdl.**parse_diff_list**(_tokens_)
  

