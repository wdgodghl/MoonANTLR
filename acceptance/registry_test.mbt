///|
test "registry split parser forwards Lexer host callbacks" {
  let calls : Array[Int32] = []
  let parser = @splithostenabled.SplitHostEnabledParser::new()
  let enabled = parser.recognize("if ifs", lexer_context_predicate=_ => true, lexer_action=(
    event,
    _,
  ) => calls.push(event.offset))
  assert_true(enabled.diagnostics.is_empty())
  @debug.assert_eq(calls, [2])
  assert_eq(enabled.context.tokens(1)[0].text, "if")
  let disabled = parser.recognize(
    "if ifs",
    lexer_context_predicate=_ => false,
    lexer_action=(_, _) => (),
  )
  assert_true(disabled.context.tokens(1).is_empty())
  assert_eq(disabled.context.tokens(2).length(), 2)
}

///|
test "registry EOF lexer competition and missing final item recovery" {
  let grammar = @eoffinallist.grammar()
  @debug.assert_eq(grammar.tokenize("a\nb").map(token => token.kind), [
    1, 3, 2, -1,
  ])
  let parser = @eoffinallist.EofFinalListParser::new()
  assert_eq(parser.parse_start("a\nb").raw().get_text(), "a\nb<EOF>")
  let recovered = parser.recognize("a\n")
  assert_eq(
    recovered.tree.to_sexpr(),
    "(start \"a\" \"\\n\" (error \"<missing LAST>\") <EOF>)",
  )
  assert_eq(recovered.diagnostics.length(), 1)
}

///|
test "registry generated parser preserves committed predicate failure" {
  let parser = @eofcommittedpredicate.EofCommittedPredicateParser::new()
  let accepted = try {
    ignore(parser.parse_start("a", predicate=(_, _, _) => false))
    true
  } catch {
    _ => false
  }
  assert_false(accepted)
  let recovered = parser.recognize("a", predicate=(_, _, _) => false)
  assert_false(recovered.diagnostics.is_empty())
}

///|
test "registry JSON and malformed JSON recovery" {
  let grammar = @json_grammar.grammar()
  assert_true(grammar.parse("{\"a\":1}").to_sexpr().contains("a"))
  let recovered = grammar.parse_default("{\"a\":}")
  assert_false(recovered.diagnostics.is_empty())
}

///|
test "registry arithmetic Visitor" {
  let base = @typed.TypedVisitor::new(
    terminal=token => {
      match token.text {
        "1" => 1
        "2" => 2
        "3" => 3
        _ => 0
      }
    },
    rule=(_, values) => values.fold(init=0, (a, b) => a + b),
  )
  let visitor = {
    ..base,
    visit_alt_Number: Some((_, values) => values[0]),
    visit_alt_Sum: Some((_, values) => values[0] + values[2]),
    visit_alt_Product: Some((_, values) => values[0] * values[2]),
  }
  assert_eq(
    visitor.visit(@typed.TypedParser::new().parse_expression("1+2*3").raw()),
    7,
  )
}

///|
test "registry CSV quoted newline and escaped quote" {
  let records = @csv.read("a,\"b\nc\",\"d\"\"e\"\n")
  @debug.assert_eq(records, [["a", "b\nc", "d\"e"]])
}

///|
test "registry CSharp conditional compilation and recovery" {
  let source = "#if false\nthis is invalid CSharp;\n#else\nclass C {}\n#endif\n"
  let parsed = @csharp.parse(source)
  assert_true(parsed.context.get_text().contains("classC{}"))
  assert_false(parsed.context.get_text().contains("invalid"))
  @debug.assert_eq(@csharp.directives("#define X\n#if X\n#else\n#endif\n"), [
    true, true, false, true,
  ])
  let recovered = @csharp.parse_recovering("class C { int x }")
  assert_false(recovered.diagnostics.is_empty())
  assert_true(recovered.context.get_text().contains("x"))
}

///|
test "registry failed host action diagnostics and instance isolation" {
  let failed = @csharp.observe_boundary("#if !\n#endif\n", rule="directives")
  match failed {
    { "termination": String(error), "diagnostics": Array(diagnostics), .. } => {
      assert_eq(error, "NullPointerException")
      assert_false(diagnostics.is_empty())
    }
    _ => fail("missing failed-action observation")
  }
  @debug.assert_eq(@csharp.directives("#if X\n#else\n#endif\n"), [
    false, true, true,
  ])
}

///|
test "registry nullable attributes and lexer observation interfaces" {
  let frame : @runtime.RuleFrame = {
    values: Map([("value", Json::null())]),
    shared: Map([]),
    children: [],
  }
  @debug.assert_eq(frame.bool_value("value"), None)
  @debug.assert_eq(frame.string_value("value"), None)
  @debug.assert_eq(frame.int_value("value"), None)
  @debug.assert_eq(frame.double_value("value"), None)
  let cursor = @runtime.deserialize(@json_grammar.lexer_data()).lexer_cursor(
    "1",
  )
  ignore(cursor.next_token())
  @debug.assert_eq(cursor.position(), (1, 1, 1))
  @debug.assert_eq(cursor.mode_state(), (0, []))
}
