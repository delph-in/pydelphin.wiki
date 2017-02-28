
 > [[Home]] ▸ [[Tutorials]] ▸ **Command-line Tutorial**

While PyDelphin primarily exists as a library to be used by other
software, for convenience it also provides a top-level script for some
common actions. There are two ways to call this script, depending on how
you installed PyDelphin:

- `delphin.sh` - if you've downloaded the PyDelphin source files, this
  script is available in the top directory of the code
- `delphin` - if you've installed PyDelphin via `pip`, it is available
  system-wide as `delphin` (without the `.sh`)

For this tutorial, it is assumed you've installed PyDelphin via `pip`
and thus use the second form.

The `delphin` command has several subcommands, described below.

# convert

The `convert` subcommand enables conversion of various \*MRS
representations. You provide `--from` and `--to` arguments to select
the representations (the default for both is `simplemrs`). Here is an
example of converting SimpleMRS to JSON-serialized DMRS:

```bash
$ echo '[ "It rains." TOP: h0 RELS: < [ _rain_v_1<3:8> LBL: h1 ARG0: e2 ] > HCONS: < h0 qeq h1 > ]' \
  | delphin convert --to dmrs-json
[{"surface": "It rains.", "links": [{"to": 10000, "rargname": null, "from": 0, "post": "H"}], "nodes": [{"sortinfo": {"cvarsort": "e"}, "lnk": {"to": 8, "from": 3}, "nodeid": 10000, "predicate": "_rain_v_1"}]}]

```

As the default for `--from` and `--to` is `simplemrs`, it can be used to
easily "pretty-print" an MRS (if you execute this in a terminal, you'll
notice syntax highlighting as well):

```bash
$ echo '[ "It rains." TOP: h0 RELS: < [ _rain_v_1<3:8> LBL: h1 ARG0: e2 ] > HCONS: < h0 qeq h1 > ]' \
  | delphin convert --pretty-print
[ "It rains."
  TOP: h0
  RELS: < [ _rain_v_1<3:8> LBL: h1 ARG0: e2 ] >
  HCONS: < h0 qeq h1 > ]

```

Some formats are export-only, such as `dmrs-tikz`:

```bash
$ echo '[ "It rains." TOP: h0 RELS: < [ _rain_v_1<3:8> LBL: h1 ARG0: e2 ] > HCONS: < h0 qeq h1 > ]' \
  | delphin convert --to dmrs-tikz
\documentclass{standalone}

\usepackage{tikz-dependency}
\usepackage{relsize}
[...]

```

See `delphin convert --help` for more information.

# select

The select command selects data from an [incr tsdb()] profile. For
example, if you want to get the `i-id` and `i-input` fields from a
profile, do this:

```bash
$ delphin select item:i-id@i-input ~/grammars/jacy/tsdb/gold/mrs/
11@雨 が 降っ た ．
21@太郎 が 吠え た ．
[..]

```

The `--join` command is useful for getting data from separate tables
that are linked by a common key. A common use of `--join` is for `parse`
and `result` tables:

```bash
$ delphin select --join parse,result parse:i-id@result:mrs ~/grammars/jacy/tsdb/gold/mrs/
11@[ LTOP: h1 INDEX: e2 ... ]
[..]

```

The select command, as well as mkprof and compare, can take filters or
applicators to affect the data that is selected. If you want to, for
example, remove the spaces in i-input, you can use `--apply` to apply a
Python expression to the field. The expression is applied on every
column specified, and the variable `x` is the value at the current
column.

```bash
$ delphin select --apply 'item:i-input=x.replace(" ","")' \
                 item:i-id@i-input \
                 ~/grammars/jacy/tsdb/gold/mrs/
11@雨が降った．
21@太郎が吠えた．
[..]
```

The `--filter` option is defined much like `--apply`, but instead of
changing the value of a cell, it filters the results that are returned.
The expression should, therefore, return a value that can be evaluated
as True or False. The command below finds all items that have the word
"雨":

```bash
$ delphin select --filter 'item:i-input="雨" in x' \
                 item:i-id@i-input \
                 ~/grammars/jacy/tsdb/gold/mrs/
11@雨 が 降っ た ．
71@太郎 が タバコ を 次郎 に 雨 が 降る と 賭け た ．
81@太郎 が 雨 が 降っ た こと を 知っ て い た ．
```

In addition to `x`, the variable `row` is available for `--apply` and
`--filter` expressions, and takes the shape of a dictionary containing
all data in a row of the table.

See `delphin select --help` for more information.

# mkprof

Rather than selecting data to send to stdout, you can also output a
new [incr tsdb()] profile with the `mkprof` command. If a profile is
given via the `--source` option, the relations file of the source
profile is used by default, and you may use filters and applicators to
alter the data used in creating the new profile. Otherwise, the
`--relations` option is required, and the input may be a file of
sentences via the `--input` option, or a stream of sentences via stdin.
Sentences via file or stdin can be prefixed with an asterisk, in which
case they are considered ungrammatical (`i-wf` is set to `0`). Here is
an example:

```bash
$ echo -e "A dog barks.\n*Dog barks a." \
  | delphin mkprof \
      --relations ~/logon/lingo/lkb/src/tsdb/skeletons/english/Relations \
      newprof
9746   bytes  relations
67     bytes  item

```

Using filters, sub-profiles can be created, which may be useful for
testing different parameters. For example, to create a sub-profile
with only items whose i-length is less than 10, do this:

```bash
$ delphin mkprof --filter 'item:i-length=int(x) < 10' \
                 --source ~/grammars/jacy/tsdb/gold/mrs/ \
                 mrs-short
9067   bytes  relations
12515  bytes  item

```

See `delphin mkprof --help` for more information.

# compare

The compare command is a lightweight way to compare bags of MRSs, e.g.,
to detect changes in a profile run with different versions of the
grammar.

```bash
$ delphin compare ~/grammars/jacy/tsdb/current/mrs/ \
                  ~/grammars/jacy/tsdb/gold/mrs/
11  <1,0,1>
21  <1,0,1>
31  <3,0,1>
[..]

```

See `delphin compare --help` for more information.

Also, the [gTest](https://github.com/goodmami/gtest) application is a
more fully-featured profile comparer, as is
[\[incr tsdb()\]](http://moin.delph-in.net/ItsdbTop) itself.
