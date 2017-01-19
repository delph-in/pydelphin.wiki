> [[Home]] ▸ [[API Reference]] ▸ [delphin](delphin) ▸ [extra](delphin.extra) ▸ **highlight**


Pygments-based highlighting lexers for DELPH-IN formats.

Requires: pygments



# Classes and Functions

## TdlLexer

<a name="TdlLexer" href="#TdlLexer">`#`</a>
delphin.extra.highlight.**TdlLexer**(_args, kwds_)


A Pygments-based Lexer for Typed Description Language.



## SimpleMrsLexer

<a name="SimpleMrsLexer" href="#SimpleMrsLexer">`#`</a>
delphin.extra.highlight.**SimpleMrsLexer**(_args, kwds_)


A Pygments-based Lexer for the SimpleMRS serialization format.


Methods:

* <a name="SimpleMrsLexer-get_tokens_unprocessed" href="#SimpleMrsLexer-get_tokens_unprocessed">`#`</a>
  SimpleMrsLexer.**get_tokens_unprocessed**(_text_)
  
  Split ``text`` into (tokentype, text) pairs.
  
  ``stack`` is the inital stack (default: ``['root']``)
  
  


