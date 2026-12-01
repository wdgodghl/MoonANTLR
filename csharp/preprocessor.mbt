// Adapted from grammars-v4 csharp/v6/Java/CSharpPreprocessorParserBase.java.
// This file is distributed under EPL-1.0. See LICENSE in this package.

///|
fn boolean(value : Json) -> Bool {
  match value {
    True => true
    _ => false
  }
}

///|
fn conditions(shared : Map[String, Json]) -> Array[Json] {
  match shared.get("conditions") {
    Some(Array(values)) => values.copy()
    _ => [Json::boolean(true)]
  }
}

///|
fn expression_text(frame : @runtime.RuleFrame) -> String? {
  match frame.values.get("value") {
    Some(String(value)) => Some(value)
    _ => None
  }
}

///|
fn child_text(frame : @runtime.RuleFrame, index : Int32) -> String? {
  match frame.children.get(index) {
    Some(child) => expression_text(child)
    None => None
  }
}

///|
fn expression_truth(value : String?) -> Bool raise @runtime.RuntimeError {
  match value {
    Some(value) => value == "true"
    None => raise @runtime.InvalidArgument("NullPointerException")
  }
}

///|
fn bindings(
  trace : Array[Json],
  probe~ : BoundaryObservation? = None,
) -> @runtime.RuleSemantics raise @runtime.RuntimeError {
  let sources = @preprocessor.parser_action_sources()
  let vocabulary = @preprocessor.grammar().vocabulary
  let mut symbol_kind = -2
  for index, name in vocabulary {
    if name == "CONDITIONAL_SYMBOL" {
      symbol_kind = index
    }
  }
  {
    ..@runtime.RuleSemantics::new(),
    action: (event, action) => {
      let source = match sources.get(action) {
        Some(source) => source
        None => raise @runtime.InvalidArgument("unknown CSharp action")
      }
      let frame = event.frame
      let stack = conditions(frame.shared)
      let failure = try {
        if event.rule == 2 {
          let left = child_text(frame, 0)
          let right = child_text(frame, 1)
          let value : String? = if source.contains("ExpressionTrue") {
            Some("true")
          } else if source.contains("ExpressionFalse") {
            Some("false")
          } else if source.contains("ExpressionConditionalSymbol") {
            let symbol = match event.context.tokens(symbol_kind).get(0) {
              Some(token) => token.text
              None => raise @runtime.InvalidArgument("NullPointerException")
            }
            Some(
              if boolean(
                  frame.shared
                  .get("symbol:" + symbol)
                  .unwrap_or(Json::boolean(false)),
                ) {
                "true"
              } else {
                "false"
              },
            )
          } else if source.contains("ExpressionConditionalOpenParens") {
            left
          } else {
            let result = if source.contains("ExpressionConditionalBang") {
              !expression_truth(left)
            } else if source.contains("ExpressionConditionalEq") {
              left == right
            } else if source.contains("ExpressionConditionalNe") {
              left != right
            } else if source.contains("ExpressionConditionalAnd") {
              expression_truth(left) && expression_truth(right)
            } else if source.contains("ExpressionConditionalOr") {
              expression_truth(left) || expression_truth(right)
            } else {
              raise @runtime.InvalidArgument("unknown CSharp expression action")
            }
            Some(if result { "true" } else { "false" })
          }
          frame.values["value"] = match value {
            Some(value) => Json::string(value)
            None => Json::null()
          }
        } else if event.rule == 0 {
          let mut value = Json::boolean(stack.all(item => boolean(item)))
          if source.contains("DirectiveDefine") ||
            source.contains("DirectiveUndef") {
            let symbol = match event.context.tokens(symbol_kind).get(0) {
              Some(token) => token.text
              None => raise @runtime.InvalidArgument("NullPointerException")
            }
            frame.shared["symbol:" + symbol] = Json::boolean(
              source.contains("DirectiveDefine"),
            )
          } else if source.contains("DirectiveIf") {
            let condition = expression_truth(child_text(frame, 0))
            value = Json::boolean(condition && stack.all(item => boolean(item)))
            stack.push(Json::boolean(condition))
          } else if source.contains("DirectiveElif") ||
            source.contains("DirectiveElse") {
            let previous = match stack.last() {
              Some(value) => boolean(value)
              None => raise @runtime.InvalidArgument("NullPointerException")
            }
            if !previous {
              ignore(stack.pop())
              let condition = if source.contains("DirectiveElif") {
                expression_truth(child_text(frame, 0))
              } else {
                true
              }
              value = Json::boolean(
                condition && stack.all(item => boolean(item)),
              )
              stack.push(Json::boolean(condition))
            } else {
              value = Json::boolean(false)
            }
          } else if source.contains("DirectiveEndif") {
            if stack.pop() is None {
              raise @runtime.InvalidArgument("NoSuchElementException")
            }
            value = stack.last().unwrap_or(Json::null())
          }
          frame.values["value"] = value
        }
        None
      } catch {
        error => Some(error)
      }
      // Java mutations preceding a host exception remain observable.
      frame.shared["conditions"] = Json::array(stack)
      let helper_name = String::from_array(
        source
        .to_array()
        .filter(c => (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z')),
      )
      let helper_name = if helper_name.has_prefix("this") {
        helper_name[4:].to_owned()
      } else {
        helper_name
      }
      let symbols : Array[String] = []
      for key, value in frame.shared {
        if key.has_prefix("symbol:") && boolean(value) {
          symbols.push(key[7:].to_owned())
        }
      }
      symbols.sort_by((a, b) => a.lexical_compare(b))
      if probe is Some(observation) {
        observation.condition_state = {
          "conditions": Json::array(conditions(frame.shared)),
          "symbols": Json::array(symbols.map(Json::string)),
        }
        observation.preprocessor.push({
          "method": Json::string(helper_name),
          "offset": boundary_number(event.next_token.start),
          "value": frame.values.get("value").unwrap_or(Json::null()),
          "conditions": Json::array(conditions(frame.shared)),
          "symbols": Json::array(symbols.map(Json::string)),
          "frame": boundary_frame(frame, event.context),
          "error": match failure {
            Some(error) => Json::string(boundary_error(error))
            None => Json::null()
          },
        })
      }
      if failure is Some(error) {
        raise error
      }
      trace.push({
        "method": Json::string(helper_name),
        "offset": Json::number(event.next_token.start.to_double()),
        "value": frame.values.get("value").unwrap_or(Json::null()),
        "conditions": Json::array(conditions(frame.shared)),
        "symbols": Json::array(symbols.map(value => Json::string(value))),
      })
      frame
    },
  }
}

///|
/// Evaluate each directive in order, with isolated state for each source.
pub(all) struct PreprocessorResult {
  tokens : Array[@runtime.Token]
  original_tokens : Array[@runtime.Token]
  directives : Array[Bool]
  lexical_errors : Array[@runtime.RuntimeError]
  trace : Array[Json]
}

///|
/// Evaluate directives and remove inactive source tokens.
fn prepare(
  source : String,
  recover_lexer : Bool,
  probe~ : BoundaryObservation? = None,
) -> PreprocessorResult raise @runtime.RuntimeError {
  let lexed = lex(source, recover_lexer, None, probe~)
  let tokens = lexed.tokens
  if probe is Some(observation) {
    observation.condition_state = { "conditions": [true], "symbols": ["DEBUG"] }
  }
  let grammar = @preprocessor.grammar()
  let trace : Array[Json] = []
  let semantics = bindings(trace, probe~)
  let result : Array[Bool] = []
  let output : Array[@runtime.Token] = []
  let mut active = true
  let mut shared = Map([("symbol:DEBUG", Json::boolean(true))])
  let mut offset = 0
  while offset < tokens.length() - 1 {
    if tokens[offset].channel != 3 {
      if active {
        output.push(tokens[offset])
      }
      offset += 1
      continue
    }
    let parsed = grammar.parse_default_tokens(
      tokens[offset:].to_owned(),
      semantics~,
      channel=3,
      shared~,
      diagnostic=diagnostic => {
        if probe is Some(observation) {
          boundary_diagnostic(
            observation,
            "parser",
            diagnostic.line.unwrap_or(1),
            diagnostic.column.unwrap_or(0),
          )
        }
      },
    )
    if probe is None && !parsed.diagnostics.is_empty() {
      let diagnostic = parsed.diagnostics[0]
      raise @runtime.SyntaxError(
        diagnostic.line.unwrap_or(1),
        diagnostic.column.unwrap_or(0),
        [],
      )
    }
    let frame = match parsed.frame {
      Some(frame) => frame
      None => raise @runtime.InvalidArgument("missing CSharp frame")
    }
    let value = @preprocessor.CSharpPreprocessorParserPreprocessor_directiveContextAttributes::from_frame(
        frame,
      ).attr_value
    if probe is Some(observation) {
      let mut next = tokens.length() - 1
      for index in offset..<tokens.length() {
        if tokens[index] == parsed.next_token {
          next = index
          break
        }
      }
      observation.results.push({
        "value": match value {
          Some(value) => Json::boolean(value)
          None => Json::null()
        },
        "tree": Json::string(parsed.tree.to_sexpr()),
        "frame": boundary_frame(frame, parsed.context),
        "next": boundary_number(next),
      })
    }
    active = match value {
      Some(value) => value
      None =>
        if probe is Some(_) {
          false
        } else {
          raise @runtime.InvalidArgument("NullPointerException")
        }
    }
    result.push(active)
    shared = frame.shared
    let end = match parsed.context.span() {
      Some((_, end)) => end
      None => tokens[offset].start
    }
    let previous = offset
    while offset < tokens.length() - 1 && tokens[offset].start < end {
      offset += 1
    }
    if offset == previous {
      raise @runtime.InvalidArgument("IllegalStateException")
    }
  }
  match tokens.last() {
    Some(eof) => output.push(eof)
    None => raise @runtime.InvalidArgument("missing CSharp EOF")
  }
  {
    tokens: output,
    original_tokens: tokens,
    directives: result,
    lexical_errors: lexed.errors,
    trace,
  }
}

///|
pub fn directives(source : String) -> Array[Bool] raise @runtime.RuntimeError {
  preprocess(source).directives
}

///|
/// Strict Boolean convenience API. Use observe_boundary for nullable Java
/// attributes and the state of malformed/recovered directives.
pub fn preprocess(
  source : String,
  recover_lexer~ : Bool = false,
) -> PreprocessorResult raise @runtime.RuntimeError {
  prepare(source, recover_lexer)
}
