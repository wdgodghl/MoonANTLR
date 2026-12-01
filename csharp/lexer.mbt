// Adapted from grammars-v4 csharp/v6/Java/CSharpLexerBase.java.
// This file is distributed under EPL-1.0. See LICENSE in this package.

///|
priv struct StringState {
  strings : Array[Bool]
  braces : Array[Int32]
  mut level : Int32
  mut verbatim : Bool
}

///|
/// Tokenize using the unchanged upstream C# grammar and ported host methods.
fn lex(
  source : String,
  recover : Bool,
  trace : Array[Json]?,
  probe~ : BoundaryObservation? = None,
) -> @runtime.LexResult raise @runtime.RuntimeError {
  let state : StringState = {
    strings: [],
    braces: [],
    level: 0,
    verbatim: false,
  }
  let names = @syntax.lexer_rule_names()
  let cursor = @runtime.deserialize(@syntax.lexer_data()).lexer_cursor(
    source,
    recover~,
    lexer_predicate=(rule, _, _, _) => {
      match names[rule] {
        "REGULAR_CHAR_INSIDE" | "REGULAR_STRING_INSIDE" => !state.verbatim
        "VERBATIUM_DOUBLE_QUOTE_INSIDE" | "VERBATIUM_INSIDE_STRING" =>
          state.verbatim
        _ => false
      }
    },
    lexer_action=(event, input) => {
      let failure = try {
        match names[event.rule] {
          "INTERPOLATED_REGULAR_STRING_START"
          | "INTERPOLATED_VERBATIUM_STRING_START" => {
            state.level += 1
            state.verbatim = names[event.rule] ==
              "INTERPOLATED_VERBATIUM_STRING_START"
            state.strings.push(state.verbatim)
          }
          "OPEN_BRACE" =>
            if state.level > 0 {
              if state.braces.pop() is Some(count) {
                state.braces.push(count + 1)
              } else {
                raise @runtime.InvalidArgument("NoSuchElementException")
              }
            }
          "CLOSE_BRACE" =>
            if state.level > 0 {
              let previous = match state.braces.pop() {
                Some(value) => value
                None => raise @runtime.InvalidArgument("NoSuchElementException")
              }
              let count = previous - 1
              state.braces.push(count)
              if count == 0 {
                ignore(state.braces.pop())
                event.emission = @runtime.Skip
                event.pop_mode()
              }
            }
          "COLON" =>
            if state.level > 0 {
              let chars = input.to_array()
              let mut index = event.offset
              let mut format = true
              // The original helper narrows LA(ind) to Java's 16-bit char for
              // this comparison, while ':' and ')' below compare the full int.
              while index < chars.length() &&
                    chars[index].to_int() % 65536 != 125 {
                if chars[index] == ':' || chars[index] == ')' {
                  format = false
                  break
                }
                index += 1
              }
              if index >= chars.length() && format {
                raise @runtime.InvalidArgument("ArrayIndexOutOfBoundsException")
              }
              if format {
                event.set_mode(2)
              }
            }
          "OPEN_BRACE_INSIDE" => state.braces.push(1)
          "DOUBLE_QUOTE_INSIDE" => {
            state.level -= 1
            if state.strings.pop() is None {
              raise @runtime.InvalidArgument("NoSuchElementException")
            }
            state.verbatim = state.strings.last().unwrap_or(false)
          }
          "CLOSE_BRACE_INSIDE" =>
            if state.braces.pop() is None {
              raise @runtime.InvalidArgument("NoSuchElementException")
            }
          _ => ()
        }
        None
      } catch {
        error => Some(error)
      }
      if probe is Some(observation) {
        let helper_name = match names[event.rule] {
          "INTERPOLATED_REGULAR_STRING_START" =>
            "OnInterpolatedRegularStringStart"
          "INTERPOLATED_VERBATIUM_STRING_START" =>
            "OnInterpolatedVerbatiumStringStart"
          "OPEN_BRACE" => "OnOpenBrace"
          "CLOSE_BRACE" => "OnCloseBrace"
          "COLON" => "OnColon"
          "OPEN_BRACE_INSIDE" => "OpenBraceInside"
          "DOUBLE_QUOTE_INSIDE" => "OnDoubleQuoteInside"
          "CLOSE_BRACE_INSIDE" => "OnCloseBraceInside"
          _ => "unknown"
        }
        observation.lexer.push({
          "method": Json::string(helper_name),
          "offset": boundary_number(event.offset),
          "strings": Json::array(state.strings.map(Json::boolean)),
          "braces": Json::array(state.braces.map(boundary_number)),
          "verbatim": Json::boolean(state.verbatim),
          "level": boundary_number(state.level),
          "mode": boundary_number(event.mode),
          "modes": Json::array(event.mode_stack.map(boundary_number)),
          "error": match failure {
            Some(error) => Json::string(boundary_error(error))
            None => Json::null()
          },
        })
      }
      if failure is Some(error) {
        raise error
      }
      if trace is Some(events) {
        let helper_name = match names[event.rule] {
          "INTERPOLATED_REGULAR_STRING_START" =>
            "OnInterpolatedRegularStringStart"
          "INTERPOLATED_VERBATIUM_STRING_START" =>
            "OnInterpolatedVerbatiumStringStart"
          "OPEN_BRACE" => "OnOpenBrace"
          "CLOSE_BRACE" => "OnCloseBrace"
          "COLON" => "OnColon"
          "OPEN_BRACE_INSIDE" => "OpenBraceInside"
          "DOUBLE_QUOTE_INSIDE" => "OnDoubleQuoteInside"
          "CLOSE_BRACE_INSIDE" => "OnCloseBraceInside"
          _ => "unknown"
        }
        events.push({
          "method": Json::string(helper_name),
          "offset": Json::number(event.offset.to_double()),
          "strings": Json::array(
            state.strings.map(value => Json::boolean(value)),
          ),
          "braces": Json::array(
            state.braces.map(value => Json::number(value.to_double())),
          ),
          "mode": Json::number(event.mode.to_double()),
        })
      }
    },
  )
  let tokens : Array[@runtime.Token] = []
  let failure = try {
    while true {
      let token = cursor.next_token()
      tokens.push(token)
      if probe is Some(observation) {
        observation.tokens.push(token)
      }
      if token.kind == -1 {
        break
      }
    }
    None
  } catch {
    error => Some(error)
  }
  if probe is Some(observation) {
    let (offset, line, column) = cursor.position()
    let (mode, modes) = cursor.mode_state()
    observation.lexer_state = {
      "offset": boundary_number(offset),
      "line": boundary_number(line),
      "column": boundary_number(column),
      "mode": boundary_number(mode),
      "modes": Json::array(modes.map(boundary_number)),
      "strings": Json::array(state.strings.map(Json::boolean)),
      "braces": Json::array(state.braces.map(boundary_number)),
      "verbatim": Json::boolean(state.verbatim),
      "level": boundary_number(state.level),
    }
    for error in cursor.diagnostics() {
      if error is @runtime.LexicalError(line, column, _) {
        boundary_diagnostic(observation, "lexer", line, column)
      }
    }
  }
  if failure is Some(error) {
    raise error
  }
  { tokens, errors: cursor.diagnostics(), }
}

///|
pub fn tokenize(
  source : String,
) -> Array[@runtime.Token] raise @runtime.RuntimeError {
  lex(source, false, None).tokens
}

///|
pub fn tokenize_recovering(
  source : String,
) -> @runtime.LexResult raise @runtime.RuntimeError {
  lex(source, true, None)
}

///|
pub(all) struct LexerTraceResult {
  result : @runtime.LexResult
  events : Array[Json]
}

///|
pub fn tokenize_traced(
  source : String,
  recover~ : Bool = false,
) -> LexerTraceResult raise @runtime.RuntimeError {
  let events : Array[Json] = []
  { result: lex(source, recover, Some(events)), events, }
}
