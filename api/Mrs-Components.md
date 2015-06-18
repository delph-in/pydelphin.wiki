
> [[Home]] ▸ [[API Reference]] ▸ [[Mrs]] ▸ **Components**

`delphin.mrs.components`


## Classes

### VarGenerator

components.**VarGenerator**(_starting_vid=1_)

##### Members and Properties

<a name="VarGenerator_vid" href="Mrs-Components#VarGenerator_vid">#</a>
components.VarGenerator.**vid**

The current available variable id integer.


<a name="VarGenerator_store" href="Mrs-Components#VarGenerator_store">#</a>
components.VarGenerator.**store**

The dictionary of generated variables mapped to their property
dictionaries.


##### Methods

<a name="VarGenerator_new" href="Mrs-Components#VarGenerator_new">#</a>
components.VarGenerator.**new**(_sort_, _properties=None_)

Return a variable string with the given _sort_ and the stored
[vid](#VarGenerator_vid). This variable string is kept in the
variable [store](#VarGenerator_store), mapped to _properties_.
If _properties_ is `None`, an empty dictionary is stored.


### Lnk

components.**Lnk**(_type_, _data_)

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

<a name="Lnk_type" href="Mrs-Components#Lnk_type">#</a>
components.Lnk.**type**


<a name="Lnk_data" href="Mrs-Components#Lnk_data">#</a>
components.Lnk.**data**


### Link

components.**Link**(_start_, _end_, _argname_, _post_)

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

components.**IndividualConstraint**(_left_, _relation_, _right_)

##### Behavior

* Comparisons

##### Members and Properties

<a name="IndividualConstraint_left" href="Mrs-Components#IndividualConstraint_left">#</a>
components.IndividualConstraint.**left**

<a name="IndividualConstraint_relation" href="Mrs-Components#IndividualConstraint_relation">#</a>
components.IndividualConstraint.**relation**

<a name="IndividualConstraint_right" href="Mrs-Components#IndividualConstraint_right">#</a>
components.IndividualConstraint.**right**


### Pred

components.**Pred**(_type_, _lemma_, _pos_, _sense_, _string_)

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

##### Methods

<a name="Pred_short_form" href="Mrs-Components#Pred_short_form">#</a>
components.Pred.**short_form**()

<a name="Pred_is_quantifier" href="Mrs-Components#Pred_is_quantifier">#</a>
components.Pred.**is_quantifier**()


### Node

components.**Node**(_nodeid_, _pred_, _sortinfo=None_,
                    _lnk=None_, _surface=None_, _base=None_, _carg=None_)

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

<a name="Node_lnk" href="Mrs-Components#Node_lnk">#</a>
components.Node.**lnk**

<a name="Node_surface" href="Mrs-Components#Node_surface">#</a>
components.Node.**surface**

<a name="Node_base" href="Mrs-Components#Node_base">#</a>
components.Node.**base**

<a name="Node_carg" href="Mrs-Components#Node_carg">#</a>
components.Node.**carg**

##### Methods

<a name="Node_is_quantifier" href="Mrs-Components#Node_is_quantifier">#</a>
components.Node.**is_quantifier**()


### ElementaryPredication

components.**ElementaryPredication**(_nodeid_, _pred_, _label_, _args=None_,
                                     _lnk=None_, _surface=None_, _base=None_)

##### Behavior

* Comparisons
* String representation

##### Members and Properties

<a name="ElementaryPredication_nodeid" href="Mrs-Components#ElementaryPredication_nodeid">#</a>
components.ElementaryPredication.**nodeid**

<a name="ElementaryPredication_pred" href="Mrs-Components#ElementaryPredication_pred">#</a>
components.ElementaryPredication.**pred**

<a name="ElementaryPredication_label" href="Mrs-Components#ElementaryPredication_label">#</a>
components.ElementaryPredication.**label**

<a name="ElementaryPredication_args" href="Mrs-Components#ElementaryPredication_args">#</a>
components.ElementaryPredication.**args**

<a name="ElementaryPredication_lnk" href="Mrs-Components#ElementaryPredication_lnk">#</a>
components.ElementaryPredication.**lnk**

<a name="ElementaryPredication_surface" href="Mrs-Components#ElementaryPredication_surface">#</a>
components.ElementaryPredication.**surface**

<a name="ElementaryPredication_base" href="Mrs-Components#ElementaryPredication_base">#</a>
components.ElementaryPredication.**base**

<a name="ElementaryPredication_intrinsic_variable" href="Mrs-Components#ElementaryPredication_intrinsic_variable">#</a>
components.ElementaryPredication.**intrinsic_variable**

<a name="ElementaryPredication_properties" href="Mrs-Components#ElementaryPredication_properties">#</a>
components.ElementaryPredication.**properties**

<a name="ElementaryPredication_carg" href="Mrs-Components#ElementaryPredication_carg">#</a>
components.ElementaryPredication.**carg**

##### Methods

<a name="ElementaryPredication_add_argument" href="Mrs-Components#ElementaryPredication_add_argument">#</a>
components.ElementaryPredication.**add_argument**(_rargname_, _value_)

<a name="ElementaryPredication_is_quantifier" href="Mrs-Components#ElementaryPredication_is_quantifier">#</a>
components.ElementaryPredication.**is_quantifier**()


## Functions

<a name="sort_vid_split" href="Mrs-Components#sort_vid_split">#</a>
components.**sort_vid_split**(_varstring_)

<a name="var_sort" href="Mrs-Components#var_sort">#</a>
components.**var_sort**(_varstring_)

<a name="var_id" href="Mrs-Components#var_id">#</a>
components.**var_id**(_varstring_)

<a name="links" href="Mrs-Components#links">#</a>
components.**links**(_xmrs_)

<a name="hcons" href="Mrs-Components#hcons">#</a>
components.**hcons**(_xmrs_)

<a name="icons" href="Mrs-Components#icons">#</a>
components.**icons**(_xmrs_)

<a name="nodes" href="Mrs-Components#nodes">#</a>
components.**nodes**(_xmrs_)

<a name="eps" href="Mrs-Components#eps">#</a>
components.**elementarypredications**(_xmrs_)


<a name="split_pred_string" href="Mrs-Components#split_pred_string">#</a>
components.**split_pred_string**(_predstr_)

<a name="is_valid_pred_string" href="Mrs-Components#is_valid_pred_string">#</a>
components.**is_valid_pred_string**(_predstr_)

<a name="normalize_pred_string" href="Mrs-Components#normalize_pred_string">#</a>
components.**normalize_pred_string**(_predstr_)
