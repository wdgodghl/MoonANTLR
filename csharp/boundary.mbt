///|
/// Test observations are computed from the same committed host bindings used
/// by the public parser. No reference answers are consulted at runtime.
priv struct BoundaryObservation {
  tokens : Array[@runtime.Token]
  lexer : Array[Json]
  preprocessor : Array[Json]
  results : Array[Json]
  diagnostics : Array[Json]
  mut lexer_state : Json
  mut condition_state : Json
}

///|
fn boundary_number(value : Int32) -> Json {
  Json::number(value.to_double())
}

///|
fn boundary_error(error : @runtime.RuntimeError) -> String {
  match error {
    @runtime.InvalidArgument(message) => message
    @runtime.LimitExceeded(_) => "LimitExceeded"
    @runtime.LexicalError(_, _, _) => "LexicalError"
    @runtime.SyntaxError(_, _, _) => "SyntaxError"
    _ => "RuntimeError"
  }
}

///|
fn boundary_frame(
  frame : @runtime.RuleFrame,
  context : @runtime.RuleContext,
) -> Json {
  let contexts : Array[@runtime.RuleContext] = []
  for child in context.children {
    if child is @runtime.RuleChild(rule) {
      contexts.push(rule)
    }
  }
  let children : Array[Json] = []
  for index, child in frame.children {
    if index < contexts.length() {
      children.push(boundary_frame(child, contexts[index]))
    }
  }
  let rule = match context.name {
    "preprocessor_directive" => 0
    "directive_new_line_or_sharp" => 1
    _ => 2
  }
  {
    "rule": boundary_number(rule),
    "value": frame.values.get("value").unwrap_or(Json::null()),
    "children": Json::array(children),
  }
}

///|
fn boundary_diagnostic(
  probe : BoundaryObservation,
  stage : String,
  line : Int32,
  column : Int32,
) -> Unit {
  probe.diagnostics.push(
    Json::array([
      Json::string(stage),
      boundary_number(line),
      boundary_number(column),
    ]),
  )
}

///|
/// Observe malformed C# input without losing partial tokens, attributes or
/// action state when a host action fails. Convenience parsing APIs still raise.
pub fn observe_boundary(source : String, rule~ : String = "tokens") -> Json {
  let probe : BoundaryObservation = {
    tokens: [],
    lexer: [],
    preprocessor: [],
    results: [],
    diagnostics: [],
    lexer_state: Json::null(),
    condition_state: Json::null(),
  }
  let termination = try {
    if rule == "directives" {
      ignore(prepare(source, true, probe=Some(probe)))
    } else {
      let lexed = lex(source, true, None, probe=Some(probe))
      if rule != "tokens" {
        let grammar = @syntax.grammar()
        let mut start = -1
        for index, name in grammar.rules {
          if name == rule {
            start = index
          }
        }
        if start < 0 {
          raise @runtime.InvalidArgument("unknown C# rule")
        }
        let parsed = grammar.parse_default_tokens(
          lexed.tokens,
          start_rule=start,
          semantics=syntax_bindings(),
          diagnostic=diagnostic => {
            boundary_diagnostic(
              probe,
              "parser",
              diagnostic.line.unwrap_or(1),
              diagnostic.column.unwrap_or(0),
            )
          },
        )
        let mut next = 0
        for index, token in lexed.tokens {
          if token == parsed.next_token {
            next = index
          }
        }
        probe.results.push({
          "tree": Json::string(parsed.tree.to_sexpr()),
          "next": boundary_number(next),
        })
      }
    }
    "ok"
  } catch {
    error => boundary_error(error)
  }
  let tokens : Array[Json] = []
  for index, token in probe.tokens {
    tokens.push(
      Json::array([
        boundary_number(index),
        boundary_number(token.kind),
        Json::string(token.text),
        boundary_number(token.start),
        boundary_number(token.end),
        boundary_number(token.line),
        boundary_number(token.column),
        boundary_number(token.channel),
      ]),
    )
  }
  {
    "termination": Json::string(termination),
    "tokens": Json::array(tokens),
    "lexer": Json::array(probe.lexer),
    "preprocessor": Json::array(probe.preprocessor),
    "results": Json::array(probe.results),
    "diagnostics": Json::array(probe.diagnostics),
    "lexer_state": probe.lexer_state,
    "condition_state": if rule == "directives" {
      probe.condition_state
    } else {
      Json::null()
    },
  }
}
