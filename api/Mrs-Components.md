
> [[Home]] ▸ [[API Reference]] ▸ [[Mrs]] ▸ **Components**

`delphin.mrs.components`


## Classes

### MrsVariable

components.**MrsVariable**(_vid_, _sort_, _properties=None_)

components.MrsVariable.**from_string**(_varstring_)

##### Behavior

* Comparisons
* Casting to integer
* Hashing
* String representations

##### Members and Properties

<a name="MrsVariable_vid" href="Mrs-Components#MrsVariable_vid">#</a>
components.MrsVariable.**vid**

<a name="MrsVariable_sort" href="Mrs-Components#MrsVariable_sort">#</a>
components.MrsVariable.**sort**

<a name="MrsVariable_properties" href="Mrs-Components#MrsVariable_properties">#</a>
components.MrsVariable.**properties**

...

##### Static Methods

<a name="MrsVariable_sort_vid_split" href="Mrs-Components#MrsVariable_sort_vid_split">#</a>
components.MrsVariable.**sort_vid_split**(_varstring_)


### VarGenerator

components.**VarGenerator**(_starting_vid=1_)

##### Members and Properties

<a name="VarGenerator_vid" href="Mrs-Components#VarGenerator_vid">#</a>
components.VarGenerator.**vid**

##### Methods

<a name="VarGenerator_new" href="Mrs-Components#VarGenerator_new">#</a>
components.VarGenerator.**new**(_sort_, _properties=None_)


### Lnk

components.**Lnk**(_data_, _type_)

components.Lnk.**charspan**(_start_, _end_)
components.Lnk.**chartspan**(_start_, _end_)
components.Lnk.**tokens**(_tokens_)
components.Lnk.**edge**(_edge_)

##### Class Attributes

<a name="Lnk_CHARSPAN" href="Mrs-Components#Lnk_CHARSPAN">#</a>
components.Lnk.**CHARSPAN**

<a name="Lnk_CHARTSPAN" href="Mrs-Components#Lnk_CHARTSPAN">#</a>
components.Lnk.**CHARTSPAN**

<a name="Lnk_TOKENS" href="Mrs-Components#Lnk_TOKENS">#</a>
components.Lnk.**TOKENS**

<a name="Lnk_EDGE" href="Mrs-Components#Lnk_EDGE">#</a>
components.Lnk.**EDGE**

##### Behavior

* Comparisons
* String representations

##### Members and Properties

<a name="Lnk_data" href="Mrs-Components#Lnk_data">#</a>
components.Lnk.**data**

<a name="Lnk_type" href="Mrs-Components#Lnk_type">#</a>
components.Lnk.**type**


### Hook

components.**Hook**(_top=None_, _index=None_, _xarg=None_, _ltop=None_)

##### Members and Properties

<a name="Hook_top" href="Mrs-Components#Hook_top">#</a>
components.Hook.**top**

<a name="Hook_index" href="Mrs-Components#Hook_index">#</a>
components.Hook.**index**

<a name="Hook_xarg" href="Mrs-Components#Hook_xarg">#</a>
components.Hook.**xarg**

<a name="Hook_ltop" href="Mrs-Components#Hook_ltop">#</a>
components.Hook.**ltop**

##### Behavior

* Comparisons
* String Representations


### Argument

components.**Argument**(_nodeid_, _argname_, _value_)

components.Argument.**mrs_argument**(_argname_, _value_)

##### Class Attributes

<a name="Argument_INTRINSIC_ARG" href="Mrs-Components#Argument_INTRINSIC_ARG">#</a>
components.Argument.**INTRINSIC_ARG**

<a name="Argument_VARIABLE_ARG" href="Mrs-Components#Argument_VARIABLE_ARG">#</a>
components.Argument.**VARIABLE_ARG**

<a name="Argument_HANDLE_ARG" href="Mrs-Components#Argument_HANDLE_ARG">#</a>
components.Argument.**HANDLE_ARG**

<a name="Argument_LABEL_ARG" href="Mrs-Components#Argument_LABEL_ARG">#</a>
components.Argument.**LABEL_ARG**

<a name="Argument_HCONS_ARG" href="Mrs-Components#Argument_HCONS_ARG">#</a>
components.Argument.**HCONS_ARG**

<a name="Argument_CONSTANT_ARG" href="Mrs-Components#Argument_CONSTANT_ARG">#</a>
components.Argument.**CONSTANT_ARG**

##### Behavior

* Comparisons
* String Representations

##### Members and Properties

<a name="Argument_nodeid" href="Mrs-Components#Argument_nodeid">#</a>
components.Argument.**nodeid**

<a name="Argument_argname" href="Mrs-Components#Argument_argname">#</a>
components.Argument.**argname**

<a name="Argument_value" href="Mrs-Components#Argument_value">#</a>
components.Argument.**value**

<a name="Argument_type" href="Mrs-Components#Argument_type">#</a>
components.Argument.**type**

##### Methods

<a name="Argument_infer_argument_type" href="Mrs-Components#Argument_infer_argument_type">#</a>
components.Argument.**infer_argument_type**(_xmrs=None_)


### Link

components.**Link**(_start_, _end_, _argname=None_, _post=None_)

##### Behavior

* String representations

##### Members and Properties

<a name="Link_start" href="Mrs-Components#Link_start">#</a>
components.Link.**start**

<a name="Link_end" href="Mrs-Components#Link_end">#</a>
components.Link.**end**

<a name="Link_argname" href="Mrs-Components#Link_argname">#</a>
components.Link.**argname**

<a name="Link_post" href="Mrs-Components#Link_post">#</a>
components.Link.**post**


### HandleConstraint

components.**HandleConstraint**(_hi_, _relation_, _lo_)

components.HandleConstraint.**qeq**(_hi_, _lo_)

##### Class Attributes

<a name="HandleConstraint_QEQ" href="Mrs-Components#HandleConstraint_QEQ">#</a>
components.HandleConstraint.**QEQ**

<a name="HandleConstraint_LHEQ" href="Mrs-Components#HandleConstraint_LHEQ">#</a>
components.HandleConstraint.**LHEQ**

<a name="HandleConstraint_OUTSCOPES" href="Mrs-Components#HandleConstraint_OUTSCOPES">#</a>
components.HandleConstraint.**OUTSCOPES**

##### Behavior

* Comparisons
* String representation

##### Members and Properties

<a name="HandleConstraint_hi" href="Mrs-Components#HandleConstraint_hi">#</a>
components.HandleConstraint.**hi**

<a name="HandleConstraint_relation" href="Mrs-Components#HandleConstraint_relation">#</a>
components.HandleConstraint.**relation**

<a name="HandleConstraint_lo" href="Mrs-Components#HandleConstraint_lo">#</a>
components.HandleConstraint.**lo**


### IndividualConstraint

components.**IndividualConstraint**(_target_, _relation_, _clause_)

##### Behavior

* Comparisons

##### Members and Properties

<a name="IndividualConstraint_target" href="Mrs-Components#IndividualConstraint_target">#</a>
components.IndividualConstraint.**target**

<a name="IndividualConstraint_relation" href="Mrs-Components#IndividualConstraint_relation">#</a>
components.IndividualConstraint.**relation**

<a name="IndividualConstraint_clause" href="Mrs-Components#IndividualConstraint_clause">#</a>
components.IndividualConstraint.**clause**


### Pred

components.**Pred**(_predtype_, _lemma=None_, _pos=None_, _sense=None_)

components.Pred.**stringpred**(_predstr_)
components.Pred.**grammarpred**(_predstr_)
components.Pred.**string_or_grammar_pred**(_predstr_)
components.Pred.**realpred**(_lemma_, _pos_, _sense=None_)

##### Class Attributes

<a name="Pred_pred_re" href="Mrs-Components#Pred_pred_re">#</a>
components.Pred.**pred_re**

<a name="Pred_STRINGPRED" href="Mrs-Components#Pred_STRINGPRED">#</a>
components.Pred.**STRINGPRED**

<a name="Pred_GRAMMARPRED" href="Mrs-Components#Pred_GRAMMARPRED">#</a>
components.Pred.**GRAMMARPRED**

<a name="Pred_REALPRED" href="Mrs-Components#Pred_REALPRED">#</a>
components.Pred.**REALPRED**

##### Behavior

* Comparisons
* Hashing
* String representations

##### Members and Properties

<a name="Pred_type" href="Mrs-Components#Pred_type">#</a>
components.Pred.**type**

<a name="Pred_lemma" href="Mrs-Components#Pred_lemma">#</a>
components.Pred.**lemma**

<a name="Pred_pos" href="Mrs-Components#Pred_pos">#</a>
components.Pred.**pos**

<a name="Pred_sense" href="Mrs-Components#Pred_sense">#</a>
components.Pred.**sense**

<a name="Pred_string" href="Mrs-Components#Pred_string">#</a>
components.Pred.**string**

##### Static Methods

<a name="Pred_split_pred_string" href="Mrs-Components#Pred_split_pred_string">#</a>
components.Pred.**split_pred_string**(_predstr_)

<a name="Pred_is_valid_pred_string" href="Mrs-Components#Pred_is_valid_pred_string">#</a>
components.Pred.**is_valid_pred_string**(_predstr_)

<a name="Pred_normalize_pred_string" href="Mrs-Components#Pred_normalize_pred_string">#</a>
components.Pred.**normalize_pred_string**(_predstr_)

##### Methods

<a name="Pred_short_form" href="Mrs-Components#Pred_short_form">#</a>
components.Pred.**short_form**()

<a name="Pred_is_quantifier" href="Mrs-Components#Pred_is_quantifier">#</a>
components.Pred.**is_quantifier**()


### Node

components.**Node**(_nodeid_, _pred_, _sortinfo=None_, _lnk=None_, _surface=None_, _base=None_, _carg=None_)

##### Behavior

* Comparisons
* String representation

##### Members and Properties

<a name="Node_nodeid" href="Mrs-Components#Node_nodeid">#</a>
components.Node.**nodeid**

<a name="Node_pred" href="Mrs-Components#Node_pred">#</a>
components.Node.**pred**

<a name="Node_cvarsort" href="Mrs-Components#Node_cvarsort">#</a>
components.Node.**cvarsort**

<a name="Node_sortinfo" href="Mrs-Components#Node_sortinfo">#</a>
components.Node.**sortinfo**

<a name="Node_properties" href="Mrs-Components#Node_properties">#</a>
components.Node.**properties**

<a name="Node_lnk" href="Mrs-Components#Node_lnk">#</a>
components.Node.**lnk**

<a name="Node_surface" href="Mrs-Components#Node_surface">#</a>
components.Node.**surface**

<a name="Node_base" href="Mrs-Components#Node_base">#</a>
components.Node.**base**

<a name="Node_carg" href="Mrs-Components#Node_carg">#</a>
components.Node.**carg**

##### Methods

<a name="Node_get_property" href="Mrs-Components#Node_get_property">#</a>
components.Node.**get_property**()

<a name="Node_is_quantifier" href="Mrs-Components#Node_is_quantifier">#</a>
components.Node.**is_quantifier**()


### ElementaryPredication

components.**ElementaryPredication**(_pred_, _label_, _nodeid=None_, _args=None_, _lnk=None_, _surface=None_, _base=None_)

components.ElementaryPredication.**from_node**(_label_, _node_, _args=None_)

##### Behavior

* Comparisons
* String representation

##### Members and Properties

<a name="ElementaryPredication_nodeid" href="Mrs-Components#ElementaryPredication_nodeid">#</a>
components.ElementaryPredication.**nodeid**

<a name="ElementaryPredication_label" href="Mrs-Components#ElementaryPredication_label">#</a>
components.ElementaryPredication.**label**

<a name="ElementaryPredication_intrinsic_variable" href="Mrs-Components#ElementaryPredication_intrinsic_variable">#</a>
components.ElementaryPredication.**intrinsic_variable**

<a name="ElementaryPredication_sortinfo" href="Mrs-Components#ElementaryPredication_sortinfo">#</a>
components.ElementaryPredication.**sortinfo**

<a name="ElementaryPredication_properties" href="Mrs-Components#ElementaryPredication_properties">#</a>
components.ElementaryPredication.**properties**

<a name="ElementaryPredication_pred" href="Mrs-Components#ElementaryPredication_pred">#</a>
components.ElementaryPredication.**pred**

<a name="ElementaryPredication_args" href="Mrs-Components#ElementaryPredication_args">#</a>
components.ElementaryPredication.**args**

<a name="ElementaryPredication_lnk" href="Mrs-Components#ElementaryPredication_lnk">#</a>
components.ElementaryPredication.**lnk**

<a name="ElementaryPredication_surface" href="Mrs-Components#ElementaryPredication_surface">#</a>
components.ElementaryPredication.**surface**

<a name="ElementaryPredication_base" href="Mrs-Components#ElementaryPredication_base">#</a>
components.ElementaryPredication.**base**

<a name="ElementaryPredication_carg" href="Mrs-Components#ElementaryPredication_carg">#</a>
components.ElementaryPredication.**carg**

##### Methods

<a name="ElementaryPredication_get_arg" href="Mrs-Components#ElementaryPredication_get_arg">#</a>
components.ElementaryPredication.**get_arg**(_rargname_)

<a name="ElementaryPredication_arg_value" href="Mrs-Components#ElementaryPredication_arg_value">#</a>
components.ElementaryPredication.**arg_value**(_rargname_)

<a name="ElementaryPredication_add_argument" href="Mrs-Components#ElementaryPredication_add_argument">#</a>
components.ElementaryPredication.**add_argument**(_rargname_)

<a name="ElementaryPredication_is_quantifier" href="Mrs-Components#ElementaryPredication_is_quantifier">#</a>
components.ElementaryPredication.**is_quantifier**(_rargname_)
