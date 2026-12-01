# C# grammar migration

This package ports the host logic for the original grammars-v4 C# grammar at
commit `7bb150f62f54e587f18e323b71fa0309bdec5056`. The three upstream grammar
files are preserved under `grammars/csharp`. Generated packages contain the
full lexer, parser and preprocessor grammar.

The helpers port the preprocessor return values and condition state, eight
Lexer action helpers, two Lexer predicate helpers, twenty-two preprocessor
action helpers, the local-variable contextual predicate and the three Token
adjacency predicates. Dispatch uses original rule names and generated action
source metadata. Parsing uses the semantic frame entry and retains the complete
original Token buffer for index-sensitive predicates. The preprocessor and
syntax parser use the committed semantic execution and default recovery entry.

Public entry points are `tokenize(source)`, `directives(source)`,
`preprocess(source)`, `parse(source, rule="compilation_unit")` and
`parse_recovering(source, rule="compilation_unit")`.
Preprocessing filters inactive tokens and keeps original positions. State is
fresh for each source. The original default DEBUG symbol is preserved.

Run `moon run examples/csharp` for a complete example. Regenerate the 39
Java input cases and 19 recovery comparisons with
`python tools/csharp_oracle.py --jar /path/to/antlr-4.13.2-complete.jar`.
They compare Token types, text, positions and channels, directive return values
and parser trees. Invalid predicate examples compare rejection.

This package and the derived grammar artifacts are under EPL-1.0, with the
license text in LICENSE. They derive from the grammar and Java helpers credited
to Christian Wulf, Ivan Kochurkin and Positive Technologies in the original
grammar headers. Core MoonANTLR code remains under BSD-3-Clause.

The fixed Java grammar/helper sources are verified by original Git blob hashes in
`source-inventory.json`. An additional 58 malformed/boundary comparisons preserve
partial tokens, original token indices, failed/successful action state, modes,
condition stacks, nullable attributes, full trees, diagnostic positions and
termination types. `observe_boundary(source, rule="directives")` preserves the
nullable Java Boolean result and recovered state. Existing `directives` and
`preprocess` remain strict non-null Boolean convenience APIs; a Java null result
cannot be represented by their return type and raises a typed error.

The original Java `OnColon` scans past EOF until integer overflow produces
ArrayIndexOutOfBoundsException. MoonBit detects the inevitable read-only failure
at EOF, preserving the same observable state and exception category. No stream
guard, modified grammar or fabricated reference result is used. Other host
stack/null failures likewise terminate instead of aborting the whole process.

This is a bounded, tested migration of the fixed grammar. It does not prove
compatibility for every C# program or arbitrary host code. Resource budgets,
manual host-language migration, and diagnostic wording differences remain
explicit limitations; see `docs/CSHARP_MIGRATION.md` and the final receipts.
