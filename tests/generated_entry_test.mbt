///|
test "generated recognizer forwards arguments and contextual attribute bindings" {
  let parser = @attributes.AttributesParser::new()
  let parsed = parser.recognize("2 3", semantics=attribute_bindings())
  assert_true(parsed.diagnostics.is_empty())
  assert_eq(parsed.frame.unwrap().int_value("total"), Some(16))
  let failed = parser.recognize(
    "2",
    start_rule=1,
    arguments=Map([("seed", Json::number(-3))]),
    semantics=attribute_bindings(),
  )
  assert_false(failed.diagnostics.is_empty())
  // Reusing a recognizer must not retain the failed invocation's attributes.
  let repeated = parser.recognize("2 3", semantics=attribute_bindings())
  assert_eq(repeated.frame.unwrap().int_value("total"), Some(16))
}

///|
test "generated recognizer executes named lifecycle actions" {
  let parsed = @lifecycle.LifecycleParser::new().recognize(
    "x",
    semantics=lifecycle_bindings(),
  )
  assert_true(parsed.diagnostics.is_empty())
  assert_eq(parsed.frame.unwrap().int_value("total"), Some(1111))
}

///|
test "generated recognizer exposes recovered trees and live diagnostics" {
  let reported : Array[@runtime.Diagnostic] = []
  let parsed = @typed.TypedParser::new().recognize("x=1; y==2;", diagnostic=diagnostic => {
    reported.push(diagnostic)
  })
  assert_false(reported.is_empty())
  @debug.assert_eq(reported, parsed.diagnostics)
  assert_false(parsed.tree.error_tokens().is_empty())
  assert_eq(parsed.context.rules("entry").length(), 2)
}
