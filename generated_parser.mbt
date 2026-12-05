///|
/// Strict generated-recognizer adapter. A real synthetic `entry EOF` call
/// supplies the complete-input context to committed ANTLR prediction. Retain
/// the existing strict callback contract: publish parser actions only on success.
pub fn Grammar::parse_generated(
  self : Grammar,
  source : String,
  start_rule~ : Int32 = 0,
  work_limit~ : Int32 = 1_000_000,
  predicate? : ParserPredicate,
  lexer_predicate? : LexerPredicate,
  lexer_context_predicate? : LexerContextPredicate,
  lexer_action? : LexerAction,
  parser_action? : ParserAction,
) -> RuleContext raise RuntimeError {
  guard start_rule >= 0 && start_rule < self.parser.starts.length() else {
    raise InvalidArgument("unknown start rule")
  }
  let rule = self.parser.starts.length()
  let start = self.parser.states.length()
  let states = self.parser.states.copy()
  states.push({
    kind: 2,
    rule,
    non_greedy: false,
    precedence: false,
    edges: [
      {
        kind: 3,
        a: self.parser.starts[start_rule],
        b: start_rule,
        c: 0,
        target: start + 1,
      },
    ],
  })
  states.push({
    kind: 1,
    rule,
    non_greedy: false,
    precedence: false,
    edges: [{ kind: 5, a: 0, b: 0, c: 1, target: start + 2, }],
  })
  states.push({
    kind: 7,
    rule,
    non_greedy: false,
    precedence: false,
    edges: [],
  })
  let starts = self.parser.starts.copy()
  starts.push(start)
  let rules = self.rules.copy()
  rules.push("__complete_input")
  let grammar = { ..self, parser: { ..self.parser, states, starts, }, rules, }
  let pending : Array[ParserActionEvent] = []
  let queued : ParserAction? = parser_action.map(_ => {
    event => pending.push(event)
  })
  let parsed = grammar.parse_default(
    source,
    start_rule=rule,
    work_limit~,
    predicate?,
    lexer_predicate?,
    lexer_context_predicate?,
    lexer_action?,
    parser_action?=queued,
  )
  if parsed.diagnostics.get(0) is Some(error) {
    let line = error.line.unwrap_or(parsed.next_token.line)
    let column = error.column.unwrap_or(parsed.next_token.column)
    if error.code == "lexical_error" {
      raise LexicalError(line, column, error.message)
    }
    let expected : Array[Int32] = []
    for kind in -1..<=self.parser.max_token {
      if error.expected.contains(self.token_name(kind)) {
        expected.push(kind)
      }
    }
    raise SyntaxError(line, column, expected)
  }
  if parsed.next_token.kind != -1 {
    raise SyntaxError(parsed.next_token.line, parsed.next_token.column, [-1])
  }
  guard parsed.context.rules(self.rules[start_rule]).get(0) is Some(context) else {
    raise InvalidAtn("strict entry did not return the requested rule")
  }
  if parser_action is Some(execute) {
    for event in pending {
      execute(event)
    }
  }
  context
}
