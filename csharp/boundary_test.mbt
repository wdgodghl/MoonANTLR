// Generated from the unchanged C# Java grammar, including malformed inputs.

///|
test "CSharp boundary unclosed-strings-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"unterminated\",2,14,1,2,0],[2,-1,\"<EOF>\",14,14,1,14,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":14,\"line\":1,\"column\":14,\"mode\":1,\"modes\":[0],\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"unterminated", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary unclosed-strings-02" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,124,\"$@\\\"\",0,3,1,0,0],[1,178,\"unterminated\\nnext line\",3,25,1,3,0],[2,-1,\"<EOF>\",25,25,2,9,0]],\"lexer\":[{\"method\":\"OnInterpolatedVerbatiumStringStart\",\"offset\":3,\"strings\":[true],\"braces\":[],\"verbatim\":true,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":25,\"line\":2,\"column\":9,\"mode\":1,\"modes\":[0],\"strings\":[true],\"braces\":[],\"verbatim\":true,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$@\"unterminated\nnext line", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary unclosed-strings-03" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"value=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,-1,\"<EOF>\",10,10,1,10,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":10,\"line\":1,\"column\":10,\"mode\":0,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"value={1", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary unclosed-strings-04" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,124,\"$@\\\"\",0,3,1,0,0],[1,178,\"value=\",3,9,1,3,0],[2,116,\"1\",10,11,1,10,0],[3,7,\"\\n\",11,12,1,11,1],[4,114,\"next\",12,16,2,0,0],[5,-1,\"<EOF>\",16,16,2,4,0]],\"lexer\":[{\"method\":\"OnInterpolatedVerbatiumStringStart\",\"offset\":3,\"strings\":[true],\"braces\":[],\"verbatim\":true,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":10,\"strings\":[true],\"braces\":[1],\"verbatim\":true,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":16,\"line\":2,\"column\":4,\"mode\":0,\"modes\":[0,1],\"strings\":[true],\"braces\":[1],\"verbatim\":true,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$@\"value={1\nnext", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary unclosed-strings-05" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"value=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"value={1}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary brace-balance-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,176,\"\\\"\",4,5,1,4,0],[2,-1,\"<EOF>\",5,5,1,5,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":4,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":5,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":5,\"line\":1,\"column\":5,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(@csharp.observe_boundary("$\"{}\"", rule="tokens"), expected)
}

///|
test "CSharp boundary brace-balance-02" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,177,\"}\",5,6,1,5,0],[3,176,\"\\\"\",6,7,1,6,0],[4,-1,\"<EOF>\",7,7,1,7,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":5,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":7,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":7,\"line\":1,\"column\":7,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1}}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary brace-balance-03" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,66,\"new\",3,6,1,3,0],[2,7,\" \",6,7,1,6,1],[3,68,\"object\",7,13,1,7,0],[4,7,\" \",13,14,1,13,1],[5,125,\"{\",14,15,1,14,0],[6,126,\"}\",15,16,1,15,0],[7,176,\"\\\"\",17,18,1,17,0],[8,-1,\"<EOF>\",18,18,1,18,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnOpenBrace\",\"offset\":15,\"strings\":[false],\"braces\":[2],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":16,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":17,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":18,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":18,\"line\":1,\"column\":18,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{new object {}}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary brace-balance-04" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,66,\"new\",3,6,1,3,0],[2,7,\" \",6,7,1,6,1],[3,68,\"object\",7,13,1,7,0],[4,7,\" \",13,14,1,13,1],[5,125,\"{\",14,15,1,14,0],[6,7,\" \",15,16,1,15,1],[7,126,\"}\",16,17,1,16,0],[8,-1,\"<EOF>\",18,18,1,18,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnOpenBrace\",\"offset\":15,\"strings\":[false],\"braces\":[2],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":17,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[[\"lexer\",1,17]],\"lexer_state\":{\"offset\":18,\"line\":1,\"column\":18,\"mode\":0,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{new object { }\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary brace-balance-05" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,133,\":\",4,5,1,4,0],[3,180,\"00\",5,7,1,5,0],[4,180,\"}}\",7,9,1,7,0],[5,180,\"\\\"\",9,10,1,9,0],[6,-1,\"<EOF>\",10,10,1,10,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":10,\"line\":1,\"column\":10,\"mode\":2,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:00}}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary brace-balance-06" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,133,\":\",4,5,1,4,0],[3,180,\"00\",5,7,1,5,0],[4,180,\"}}\",7,9,1,7,0],[5,176,\"\\\"\",10,11,1,10,0],[6,-1,\"<EOF>\",11,11,1,11,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null},{\"method\":\"OnCloseBraceInside\",\"offset\":10,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":11,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":11,\"line\":1,\"column\":11,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:00}}}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary nested-format-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"outer=\",2,8,1,2,0],[2,7,\" \",9,10,1,9,1],[3,123,\"$\\\"\",10,12,1,10,0],[4,177,\"inner=\",12,18,1,12,0],[5,116,\"1\",19,20,1,19,0],[6,176,\"\\\"\",21,22,1,21,0],[7,7,\" \",22,23,1,22,1],[8,176,\"\\\"\",24,25,1,24,0],[9,-1,\"<EOF>\",25,25,1,25,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":12,\"strings\":[false,false],\"braces\":[1],\"verbatim\":false,\"level\":2,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":19,\"strings\":[false,false],\"braces\":[1,1],\"verbatim\":false,\"level\":2,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":21,\"strings\":[false,false],\"braces\":[1],\"verbatim\":false,\"level\":2,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":22,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":24,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":25,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":25,\"line\":1,\"column\":25,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"outer={ $\"inner={1}\" }\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary nested-format-02" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,124,\"$@\\\"\",0,3,1,0,0],[1,178,\"outer=\",3,9,1,3,0],[2,7,\" \",10,11,1,10,1],[3,123,\"$\\\"\",11,13,1,11,0],[4,177,\"inner=\",13,19,1,13,0],[5,116,\"1\",20,21,1,20,0],[6,176,\"\\\"\",22,23,1,22,0],[7,7,\" \",23,24,1,23,1],[8,178,\"\\nend\",25,29,1,25,0],[9,176,\"\\\"\",29,30,2,3,0],[10,-1,\"<EOF>\",30,30,2,4,0]],\"lexer\":[{\"method\":\"OnInterpolatedVerbatiumStringStart\",\"offset\":3,\"strings\":[true],\"braces\":[],\"verbatim\":true,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":10,\"strings\":[true],\"braces\":[1],\"verbatim\":true,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":13,\"strings\":[true,false],\"braces\":[1],\"verbatim\":false,\"level\":2,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":20,\"strings\":[true,false],\"braces\":[1,1],\"verbatim\":false,\"level\":2,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":22,\"strings\":[true,false],\"braces\":[1],\"verbatim\":false,\"level\":2,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":23,\"strings\":[true],\"braces\":[1],\"verbatim\":true,\"level\":1,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":25,\"strings\":[true],\"braces\":[],\"verbatim\":true,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":30,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":30,\"line\":2,\"column\":4,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "$@\"outer={ $\"inner={1}\" }\nend\"",
      rule="tokens",
    ),
    expected,
  )
}

///|
test "CSharp boundary nested-format-03" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"outer=\",2,8,1,2,0],[2,7,\" \",9,10,1,9,1],[3,124,\"$@\\\"\",10,13,1,10,0],[4,178,\"inner=\",13,19,1,13,0],[5,7,\" \",20,21,1,20,1],[6,123,\"$\\\"\",21,23,1,21,0],[7,177,\"deep=\",23,28,1,23,0],[8,116,\"2\",29,30,1,29,0],[9,176,\"\\\"\",31,32,1,31,0],[10,7,\" \",32,33,1,32,1],[11,176,\"\\\"\",34,35,1,34,0],[12,7,\" \",35,36,1,35,1],[13,176,\"\\\"\",37,38,1,37,0],[14,-1,\"<EOF>\",38,38,1,38,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnInterpolatedVerbatiumStringStart\",\"offset\":13,\"strings\":[false,true],\"braces\":[1],\"verbatim\":true,\"level\":2,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":20,\"strings\":[false,true],\"braces\":[1,1],\"verbatim\":true,\"level\":2,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":23,\"strings\":[false,true,false],\"braces\":[1,1],\"verbatim\":false,\"level\":3,\"mode\":0,\"modes\":[0,1,0,1],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":29,\"strings\":[false,true,false],\"braces\":[1,1,1],\"verbatim\":false,\"level\":3,\"mode\":1,\"modes\":[0,1,0,1,0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":31,\"strings\":[false,true,false],\"braces\":[1,1],\"verbatim\":false,\"level\":3,\"mode\":1,\"modes\":[0,1,0,1,0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":32,\"strings\":[false,true],\"braces\":[1,1],\"verbatim\":true,\"level\":2,\"mode\":1,\"modes\":[0,1,0,1,0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":34,\"strings\":[false,true],\"braces\":[1],\"verbatim\":true,\"level\":2,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":35,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0,1,0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":37,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":38,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":38,\"line\":1,\"column\":38,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "$\"outer={ $@\"inner={ $\"deep={2}\" }\" }\"",
      rule="tokens",
    ),
    expected,
  )
}

///|
test "CSharp boundary nested-format-04" {
  let expected = @json.parse(
    "{\"termination\":\"ArrayIndexOutOfBoundsException\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":\"ArrayIndexOutOfBoundsException\"}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":5,\"line\":1,\"column\":5,\"mode\":0,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:00\"", rule="tokens"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary nested-format-05" {
  let expected = @json.parse(
    "{\"termination\":\"ArrayIndexOutOfBoundsException\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":\"ArrayIndexOutOfBoundsException\"}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":5,\"line\":1,\"column\":5,\"mode\":0,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:abc", rule="tokens"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary nested-format-06" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,133,\":\",4,5,1,4,0],[3,180,\"(\",5,6,1,5,0],[4,176,\"\\\"\",7,8,1,7,0],[5,-1,\"<EOF>\",8,8,1,8,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null},{\"method\":\"OnCloseBraceInside\",\"offset\":7,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":8,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":8,\"line\":1,\"column\":8,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:(}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary nested-format-07" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,133,\":\",4,5,1,4,0],[3,114,\"foo\",5,8,1,5,0],[4,133,\":\",8,9,1,8,0],[5,180,\"bar\",9,12,1,9,0],[6,176,\"\\\"\",13,14,1,13,0],[7,-1,\"<EOF>\",14,14,1,14,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OnColon\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null},{\"method\":\"OnCloseBraceInside\",\"offset\":13,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":14,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":14,\"line\":1,\"column\":14,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:foo:bar}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary nested-format-08" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,133,\":\",4,5,1,4,0],[3,114,\"foo\",5,8,1,5,0],[4,130,\")\",8,9,1,8,0],[5,114,\"bar\",9,12,1,9,0],[6,176,\"\\\"\",13,14,1,13,0],[7,-1,\"<EOF>\",14,14,1,14,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":13,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":14,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":14,\"line\":1,\"column\":14,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:foo)bar}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary multiline-diagnostics-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,7,\"\\n\\n\",0,2,1,0,1],[1,123,\"$\\\"\",2,4,3,0,0],[2,177,\"a\",4,5,3,2,0],[3,116,\"1\",6,7,3,4,0],[4,133,\":\",7,8,3,5,0],[5,180,\"00\",8,10,3,6,0],[6,180,\"}}\",10,12,3,8,0],[7,180,\"\\\"\",12,13,3,10,0],[8,-1,\"<EOF>\",13,13,3,11,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":4,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":6,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":8,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":13,\"line\":3,\"column\":11,\"mode\":2,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("\n\n$\"a{1:00}}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary multiline-diagnostics-02" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,7,\"\\n\",0,1,1,0,1],[1,124,\"$@\\\"\",1,4,2,0,0],[2,178,\"a\\nb\",4,7,2,3,0],[3,116,\"1\",8,9,3,2,0],[4,133,\":\",9,10,3,3,0],[5,180,\"00\",10,12,3,4,0],[6,180,\"}}\",12,14,3,6,0],[7,180,\"\\\"\",14,15,3,8,0],[8,-1,\"<EOF>\",15,15,3,9,0]],\"lexer\":[{\"method\":\"OnInterpolatedVerbatiumStringStart\",\"offset\":4,\"strings\":[true],\"braces\":[],\"verbatim\":true,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":8,\"strings\":[true],\"braces\":[1],\"verbatim\":true,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":10,\"strings\":[true],\"braces\":[1],\"verbatim\":true,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":15,\"line\":3,\"column\":9,\"mode\":2,\"modes\":[0,1],\"strings\":[true],\"braces\":[1],\"verbatim\":true,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("\n$@\"a\nb{1:00}}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary multiline-diagnostics-03" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,7,\"\\n\",0,1,1,0,1],[1,123,\"$\\\"\",1,3,2,0,0],[2,177,\"a\\n\",3,5,2,2,0],[3,116,\"1\",8,9,3,3,0],[4,176,\"\\\"\",10,11,3,5,0],[5,-1,\"<EOF>\",11,11,3,6,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":3,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":8,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":10,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":11,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[[\"lexer\",3,0]],\"lexer_state\":{\"offset\":11,\"line\":3,\"column\":6,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("\n$\"a\n\\q{1}\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary multiline-diagnostics-04" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,7,\"\\n\",0,1,1,0,1],[1,26,\"class\",1,6,2,0,0],[2,7,\" \",6,7,2,5,1],[3,114,\"C\",7,8,2,6,0],[4,7,\" \",8,9,2,7,1],[5,125,\"{\",9,10,2,8,0],[6,7,\" \",10,11,2,9,1],[7,7,\" \",12,13,2,11,1],[8,55,\"int\",13,16,2,12,0],[9,7,\" \",16,17,2,15,1],[10,114,\"x\",17,18,2,16,0],[11,134,\";\",18,19,2,17,0],[12,7,\"\\n \",19,21,2,18,1],[13,7,\" \",22,23,3,2,1],[14,126,\"}\",23,24,3,3,0],[15,-1,\"<EOF>\",24,24,3,4,0]],\"lexer\":[{\"method\":\"OnOpenBrace\",\"offset\":10,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":24,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[[\"lexer\",2,10],[\"lexer\",3,1]],\"lexer_state\":{\"offset\":24,\"line\":3,\"column\":4,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("\nclass C { 💥 int x;\n 💥 }", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary multiline-diagnostics-05" {
  let expected = @json.parse(
    "{\"termination\":\"ArrayIndexOutOfBoundsException\",\"tokens\":[[0,7,\"\\n\\n\",0,2,1,0,1],[1,123,\"$\\\"\",2,4,3,0,0],[2,116,\"1\",5,6,3,3,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":4,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":7,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[0,1],\"error\":\"ArrayIndexOutOfBoundsException\"}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":7,\"line\":3,\"column\":5,\"mode\":0,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("\n\n$\"{1:unterminated", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,186,\"endif\",1,6,1,1,3],[1,196,\"\\n\",6,7,1,6,3],[2,-1,\"<EOF>\",7,7,2,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":7,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":null,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":2}],\"diagnostics\":[],\"lexer_state\":{\"offset\":7,\"line\":2,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-02" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,36,\"else\",1,5,1,1,3],[1,196,\"\\n\",5,6,1,5,3],[2,-1,\"<EOF>\",6,6,2,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":6,\"value\":false,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":2}],\"diagnostics\":[],\"lexer_state\":{\"offset\":6,\"line\":2,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#else\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-03" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,185,\"elif\",1,5,1,1,3],[1,181,\" \",5,6,1,5,1],[2,96,\"true\",6,10,1,6,3],[3,196,\"\\n\",10,11,1,10,3],[4,-1,\"<EOF>\",11,11,2,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":10,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElif\",\"offset\":11,\"value\":false,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"elif\\\" (preprocessor_expression \\\"true\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4}],\"diagnostics\":[],\"lexer_state\":{\"offset\":11,\"line\":2,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#elif true\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-04" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,186,\"endif\",1,6,1,1,3],[1,196,\"\\n\",6,7,1,6,3],[2,36,\"else\",8,12,2,1,3],[3,196,\"\\n\",12,13,2,5,3],[4,-1,\"<EOF>\",13,13,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":8,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[{\"value\":null,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":2}],\"diagnostics\":[],\"lexer_state\":{\"offset\":13,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#endif\n#else\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-05" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,186,\"endif\",1,6,1,1,3],[1,196,\"\\n\",6,7,1,6,3],[2,185,\"elif\",8,12,2,1,3],[3,181,\" \",12,13,2,5,1],[4,96,\"true\",13,17,2,6,3],[5,196,\"\\n\",17,18,2,10,3],[6,-1,\"<EOF>\",18,18,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":8,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":17,\"value\":\"true\",\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElif\",\"offset\":18,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[{\"value\":null,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":2}],\"diagnostics\":[],\"lexer_state\":{\"offset\":18,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#endif\n#elif true\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-06" {
  let expected = @json.parse(
    "{\"termination\":\"NoSuchElementException\",\"tokens\":[[0,186,\"endif\",1,6,1,1,3],[1,196,\"\\n\",6,7,1,6,3],[2,186,\"endif\",8,13,2,1,3],[3,196,\"\\n\",13,14,2,6,3],[4,-1,\"<EOF>\",14,14,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":8,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":14,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":\"NoSuchElementException\"}],\"results\":[{\"value\":null,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":2}],\"diagnostics\":[],\"lexer_state\":{\"offset\":14,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#endif\n#endif\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-07" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,42,\"false\",4,9,1,4,3],[3,196,\"\\n\",9,10,1,9,3],[4,36,\"else\",11,15,2,1,3],[5,196,\"\\n\",15,16,2,5,3],[6,36,\"else\",17,21,3,1,3],[7,196,\"\\n\",21,22,3,5,3],[8,186,\"endif\",23,28,4,1,3],[9,196,\"\\n\",28,29,4,6,3],[10,-1,\"<EOF>\",29,29,5,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionFalse\",\"offset\":9,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":11,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":17,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":23,\"value\":false,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":29,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"false\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":false,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":10}],\"diagnostics\":[],\"lexer_state\":{\"offset\":29,\"line\":5,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "#if false\n#else\n#else\n#endif\n",
      rule="directives",
    ),
    expected,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-08" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,96,\"true\",4,8,1,4,3],[3,196,\"\\n\",8,9,1,8,3],[4,-1,\"<EOF>\",9,9,2,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":8,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":9,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"true\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4}],\"diagnostics\":[],\"lexer_state\":{\"offset\":9,\"line\":2,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true,true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if true\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-09" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,42,\"false\",4,9,1,4,3],[3,196,\"\\n\",9,10,1,9,3],[4,52,\"if\",11,13,2,1,3],[5,181,\" \",13,14,2,3,1],[6,96,\"true\",14,18,2,4,3],[7,196,\"\\n\",18,19,2,8,3],[8,186,\"endif\",20,25,3,1,3],[9,196,\"\\n\",25,26,3,6,3],[10,-1,\"<EOF>\",26,26,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionFalse\",\"offset\":9,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":11,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":18,\"value\":\"true\",\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":20,\"value\":false,\"conditions\":[true,false,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":26,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"false\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"true\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8},{\"value\":false,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":10}],\"diagnostics\":[],\"lexer_state\":{\"offset\":26,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true,false],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if false\n#if true\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary invalid-directive-nesting-10" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,96,\"true\",4,8,1,4,3],[3,196,\"\\n\",8,9,1,8,3],[4,186,\"endif\",10,15,2,1,3],[5,196,\"\\n\",15,16,2,6,3],[6,186,\"endif\",17,22,3,1,3],[7,196,\"\\n\",22,23,3,6,3],[8,-1,\"<EOF>\",23,23,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":8,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":10,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":17,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":23,\"value\":null,\"conditions\":[],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"true\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":null,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":23,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if true\n#endif\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-01" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,196,\"\\n\",4,5,1,4,3],[3,186,\"endif\",6,11,2,1,3],[4,196,\"\\n\",11,12,2,6,3],[5,-1,\"<EOF>\",12,12,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":6,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":2,\"value\":null,\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[],\"diagnostics\":[[\"parser\",1,4]],\"lexer_state\":{\"offset\":12,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if \n#endif\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary incomplete-expressions-02" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,143,\"!\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,186,\"endif\",7,12,2,1,3],[5,196,\"\\n\",12,13,2,6,3],[6,-1,\"<EOF>\",13,13,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalBang\",\"offset\":5,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":null,\"children\":[{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[],\"diagnostics\":[[\"parser\",1,5]],\"lexer_state\":{\"offset\":13,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if !\n#endif\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary incomplete-expressions-03" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,129,\"(\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,186,\"endif\",7,12,2,1,3],[5,196,\"\\n\",12,13,2,6,3],[6,-1,\"<EOF>\",13,13,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalOpenParens\",\"offset\":5,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":null,\"children\":[{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":2,\"value\":null,\"children\":[{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[],\"diagnostics\":[[\"parser\",1,5]],\"lexer_state\":{\"offset\":13,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if (\n#endif\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary incomplete-expressions-04" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,96,\"true\",4,8,1,4,3],[3,181,\" \",8,9,1,8,1],[4,153,\"&&\",9,11,1,9,3],[5,196,\"\\n\",11,12,1,11,3],[6,186,\"endif\",13,18,2,1,3],[7,196,\"\\n\",18,19,2,6,3],[8,-1,\"<EOF>\",19,19,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":9,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalAnd\",\"offset\":11,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":null,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[],\"diagnostics\":[[\"parser\",1,11]],\"lexer_state\":{\"offset\":19,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if true &&\n#endif\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary incomplete-expressions-05" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,42,\"false\",4,9,1,4,3],[3,181,\" \",9,10,1,9,1],[4,153,\"&&\",10,12,1,10,3],[5,196,\"\\n\",12,13,1,12,3],[6,186,\"endif\",14,19,2,1,3],[7,196,\"\\n\",19,20,2,6,3],[8,-1,\"<EOF>\",20,20,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionFalse\",\"offset\":10,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalAnd\",\"offset\":12,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":14,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":20,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression (preprocessor_expression \\\"false\\\") \\\"&&\\\" (preprocessor_expression)) (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[[\"parser\",1,12]],\"lexer_state\":{\"offset\":20,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if false &&\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-06" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,96,\"true\",4,8,1,4,3],[3,181,\" \",8,9,1,8,1],[4,154,\"||\",9,11,1,9,3],[5,196,\"\\n\",11,12,1,11,3],[6,186,\"endif\",13,18,2,1,3],[7,196,\"\\n\",18,19,2,6,3],[8,-1,\"<EOF>\",19,19,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":9,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalOr\",\"offset\":11,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression (preprocessor_expression \\\"true\\\") \\\"||\\\" (preprocessor_expression)) (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[[\"parser\",1,11]],\"lexer_state\":{\"offset\":19,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if true ||\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-07" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,42,\"false\",4,9,1,4,3],[3,181,\" \",9,10,1,9,1],[4,154,\"||\",10,12,1,10,3],[5,196,\"\\n\",12,13,1,12,3],[6,186,\"endif\",14,19,2,1,3],[7,196,\"\\n\",19,20,2,6,3],[8,-1,\"<EOF>\",20,20,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionFalse\",\"offset\":10,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalOr\",\"offset\":12,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":null,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[],\"diagnostics\":[[\"parser\",1,12]],\"lexer_state\":{\"offset\":20,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if false ||\n#endif\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary incomplete-expressions-08" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,96,\"true\",4,8,1,4,3],[3,181,\" \",8,9,1,8,1],[4,156,\"==\",9,11,1,9,3],[5,196,\"\\n\",11,12,1,11,3],[6,186,\"endif\",13,18,2,1,3],[7,196,\"\\n\",18,19,2,6,3],[8,-1,\"<EOF>\",19,19,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":9,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalEq\",\"offset\":11,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":13,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression (preprocessor_expression \\\"true\\\") \\\"==\\\" (preprocessor_expression)) (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[[\"parser\",1,11]],\"lexer_state\":{\"offset\":19,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if true ==\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-09" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,96,\"true\",4,8,1,4,3],[3,181,\" \",8,9,1,8,1],[4,157,\"!=\",9,11,1,9,3],[5,196,\"\\n\",11,12,1,11,3],[6,186,\"endif\",13,18,2,1,3],[7,196,\"\\n\",18,19,2,6,3],[8,-1,\"<EOF>\",19,19,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":9,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalNe\",\"offset\":11,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression (preprocessor_expression \\\"true\\\") \\\"!=\\\" (preprocessor_expression)) (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[[\"parser\",1,11]],\"lexer_state\":{\"offset\":19,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if true !=\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-10" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,129,\"(\",4,5,1,4,3],[3,96,\"true\",5,9,1,5,3],[4,196,\"\\n\",9,10,1,9,3],[5,186,\"endif\",11,16,2,1,3],[6,196,\"\\n\",16,17,2,6,3],[7,-1,\"<EOF>\",17,17,3,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":9,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalOpenParens\",\"offset\":9,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":11,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":17,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"(\\\" (preprocessor_expression \\\"true\\\") (error \\\"<missing ')'>\\\")) (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":5},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":7}],\"diagnostics\":[[\"parser\",1,9]],\"lexer_state\":{\"offset\":17,\"line\":3,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if (true\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-11" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,183,\"define\",1,7,1,1,3],[1,196,\"\\n\",7,8,1,7,3],[2,52,\"if\",9,11,2,1,3],[3,181,\" \",11,12,2,3,1],[4,195,\"DEBUG\",12,17,2,4,3],[5,196,\"\\n\",17,18,2,9,3],[6,186,\"endif\",19,24,3,1,3],[7,196,\"\\n\",24,25,3,6,3],[8,-1,\"<EOF>\",25,25,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveDefine\",\"offset\":9,\"value\":true,\"conditions\":[true],\"symbols\":[\"<missing CONDITIONAL_SYMBOL>\",\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":17,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"<missing CONDITIONAL_SYMBOL>\",\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":19,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"<missing CONDITIONAL_SYMBOL>\",\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":25,\"value\":true,\"conditions\":[true],\"symbols\":[\"<missing CONDITIONAL_SYMBOL>\",\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"define\\\" (error \\\"<missing CONDITIONAL_SYMBOL>\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":2},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"DEBUG\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[[\"parser\",1,7]],\"lexer_state\":{\"offset\":25,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"<missing CONDITIONAL_SYMBOL>\",\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#define\n#if DEBUG\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-12" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,184,\"undef\",1,6,1,1,3],[1,196,\"\\n\",6,7,1,6,3],[2,52,\"if\",8,10,2,1,3],[3,181,\" \",10,11,2,3,1],[4,195,\"DEBUG\",11,16,2,4,3],[5,196,\"\\n\",16,17,2,9,3],[6,186,\"endif\",18,23,3,1,3],[7,196,\"\\n\",23,24,3,6,3],[8,-1,\"<EOF>\",24,24,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveUndef\",\"offset\":8,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":16,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":18,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":24,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"undef\\\" (error \\\"<missing CONDITIONAL_SYMBOL>\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":2},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"DEBUG\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[[\"parser\",1,6]],\"lexer_state\":{\"offset\":24,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#undef\n#if DEBUG\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary incomplete-expressions-13" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,42,\"false\",4,9,1,4,3],[3,196,\"\\n\",9,10,1,9,3],[4,185,\"elif\",11,15,2,1,3],[5,181,\" \",15,16,2,5,1],[6,196,\"\\n\",16,17,2,6,3],[7,186,\"endif\",18,23,3,1,3],[8,196,\"\\n\",23,24,3,6,3],[9,-1,\"<EOF>\",24,24,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionFalse\",\"offset\":9,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":11,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElif\",\"offset\":18,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":null,\"children\":[{\"rule\":2,\"value\":null,\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"false\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4}],\"diagnostics\":[[\"parser\",2,6]],\"lexer_state\":{\"offset\":24,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if false\n#elif \n#endif\n", rule="directives"),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary recovered-actions-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,129,\"(\",4,5,1,4,3],[3,195,\"DEBUG\",5,10,1,5,3],[4,181,\" \",10,11,1,10,1],[5,153,\"&&\",11,13,1,11,3],[6,181,\" \",13,14,1,13,1],[7,96,\"true\",14,18,1,14,3],[8,130,\")\",18,19,1,18,3],[9,196,\"\\n\",19,20,1,19,3],[10,36,\"else\",21,25,2,1,3],[11,196,\"\\n\",25,26,2,5,3],[12,186,\"endif\",27,32,3,1,3],[13,196,\"\\n\",32,33,3,6,3],[14,-1,\"<EOF>\",33,33,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":11,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":18,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalAnd\",\"offset\":18,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":\"true\",\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalOpenParens\",\"offset\":19,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":\"true\",\"children\":[]}]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":21,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":\"true\",\"children\":[]}]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":27,\"value\":false,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":33,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"(\\\" (preprocessor_expression (preprocessor_expression \\\"DEBUG\\\") \\\"&&\\\" (preprocessor_expression \\\"true\\\")) \\\")\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":\"true\",\"children\":[]}]}]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":10},{\"value\":false,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":12},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":14}],\"diagnostics\":[],\"lexer_state\":{\"offset\":33,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "#if (DEBUG && true)\n#else\n#endif\n",
      rule="directives",
    ),
    expected,
  )
}

///|
test "CSharp boundary recovered-actions-02" {
  let expected = @json.parse(
    "{\"termination\":\"NullPointerException\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,129,\"(\",4,5,1,4,3],[3,195,\"DEBUG\",5,10,1,5,3],[4,181,\" \",10,11,1,10,1],[5,153,\"&&\",11,13,1,11,3],[6,181,\" \",13,14,1,13,1],[7,130,\")\",14,15,1,14,3],[8,196,\"\\n\",15,16,1,15,3],[9,36,\"else\",17,21,2,1,3],[10,196,\"\\n\",21,22,2,5,3],[11,186,\"endif\",23,28,3,1,3],[12,196,\"\\n\",28,29,3,6,3],[13,-1,\"<EOF>\",29,29,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":11,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalAnd\",\"offset\":14,\"value\":null,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":null,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":2,\"value\":null,\"children\":[]}]},\"error\":\"NullPointerException\"}],\"results\":[],\"diagnostics\":[[\"parser\",1,14]],\"lexer_state\":{\"offset\":29,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "#if (DEBUG && )\n#else\n#endif\n",
      rule="directives",
    ),
    expected,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    fresh,
  )
  let fresh = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    fresh,
  )
}

///|
test "CSharp boundary recovered-actions-03" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,96,\"true\",4,8,1,4,3],[3,181,\" \",8,9,1,8,1],[4,96,\"true\",9,13,1,9,3],[5,196,\"\\n\",13,14,1,13,3],[6,36,\"else\",15,19,2,1,3],[7,196,\"\\n\",19,20,2,5,3],[8,186,\"endif\",21,26,3,1,3],[9,196,\"\\n\",26,27,3,6,3],[10,-1,\"<EOF>\",27,27,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionTrue\",\"offset\":9,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":15,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":21,\"value\":false,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":27,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"true\\\") (directive_new_line_or_sharp (error \\\"true\\\") \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":false,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":10}],\"diagnostics\":[[\"parser\",1,9]],\"lexer_state\":{\"offset\":27,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "#if true true\n#else\n#endif\n",
      rule="directives",
    ),
    expected,
  )
}

///|
test "CSharp boundary recovered-actions-04" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,183,\"define\",1,7,1,1,3],[1,181,\" \",7,8,1,7,1],[2,195,\"X\",8,9,1,8,3],[3,181,\" \",9,10,1,9,1],[4,195,\"extra\",10,15,1,10,3],[5,196,\"\\n\",15,16,1,15,3],[6,52,\"if\",17,19,2,1,3],[7,181,\" \",19,20,2,3,1],[8,195,\"X\",20,21,2,4,3],[9,196,\"\\n\",21,22,2,5,3],[10,186,\"endif\",23,28,3,1,3],[11,196,\"\\n\",28,29,3,6,3],[12,-1,\"<EOF>\",29,29,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorDirectiveDefine\",\"offset\":17,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\",\"X\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":21,\"value\":\"true\",\"conditions\":[true],\"symbols\":[\"DEBUG\",\"X\"],\"frame\":{\"rule\":2,\"value\":\"true\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":23,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\",\"X\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":29,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\",\"X\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":true,\"tree\":\"(preprocessor_directive \\\"define\\\" \\\"X\\\" (directive_new_line_or_sharp (error \\\"extra\\\") \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":2,\"value\":\"true\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":10},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":12}],\"diagnostics\":[[\"parser\",1,10]],\"lexer_state\":{\"offset\":29,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\",\"X\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "#define X extra\n#if X\n#endif\n",
      rule="directives",
    ),
    expected,
  )
}

///|
test "CSharp boundary syntax-recovery-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,7,\" \",3,4,1,3,1],[2,176,\"\\\"\",5,6,1,5,0],[3,-1,\"<EOF>\",6,6,1,6,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":5,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":6,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[{\"tree\":\"(expression (non_assignment_expression (conditional_expression (null_coalescing_expression (conditional_or_expression (conditional_and_expression (inclusive_or_expression (exclusive_or_expression (and_expression (equality_expression (relational_expression (shift_expression (additive_expression (multiplicative_expression (switch_expression (range_expression (unary_expression (primary_expression (primary_expression_start (literal (string_literal (interpolated_regular_string \\\"$\\\\\\\"\\\" \\\"\\\\\\\"\\\"))))))))))))))))))))))\",\"next\":3}],\"diagnostics\":[],\"lexer_state\":{\"offset\":6,\"line\":1,\"column\":6,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{ }\"", rule="expression"),
    expected,
  )
}

///|
test "CSharp boundary syntax-recovery-02" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,135,\"+\",4,5,1,4,0],[3,176,\"\\\"\",6,7,1,6,0],[4,-1,\"<EOF>\",7,7,1,7,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":6,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":7,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[{\"tree\":\"(expression (error \\\"$\\\\\\\"\\\") (error \\\"1\\\") (error \\\"+\\\") (error \\\"\\\\\\\"\\\"))\",\"next\":4}],\"diagnostics\":[[\"parser\",1,6]],\"lexer_state\":{\"offset\":7,\"line\":1,\"column\":7,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1+}\"", rule="expression"),
    expected,
  )
}

///|
test "CSharp boundary syntax-recovery-03" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,26,\"class\",0,5,1,0,0],[1,7,\" \",5,6,1,5,1],[2,114,\"C\",6,7,1,6,0],[3,7,\" \",7,8,1,7,1],[4,125,\"{\",8,9,1,8,0],[5,7,\" \",9,10,1,9,1],[6,108,\"void\",10,14,1,10,0],[7,7,\" \",14,15,1,14,1],[8,114,\"F\",15,16,1,15,0],[9,129,\"(\",16,17,1,16,0],[10,130,\")\",17,18,1,17,0],[11,125,\"{\",18,19,1,18,0],[12,7,\" \",19,20,1,19,1],[13,55,\"int\",20,23,1,20,0],[14,7,\" \",23,24,1,23,1],[15,114,\"x\",24,25,1,24,0],[16,145,\"=\",25,26,1,25,0],[17,134,\";\",26,27,1,26,0],[18,7,\" \",27,28,1,27,1],[19,55,\"int\",28,31,1,28,0],[20,7,\" \",31,32,1,31,1],[21,114,\"y\",32,33,1,32,0],[22,145,\"=\",33,34,1,33,0],[23,116,\"2\",34,35,1,34,0],[24,134,\";\",35,36,1,35,0],[25,7,\" \",36,37,1,36,1],[26,126,\"}\",37,38,1,37,0],[27,7,\" \",38,39,1,38,1],[28,126,\"}\",39,40,1,39,0],[29,-1,\"<EOF>\",40,40,1,40,0]],\"lexer\":[{\"method\":\"OnOpenBrace\",\"offset\":9,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OnOpenBrace\",\"offset\":19,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":38,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":40,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null}],\"preprocessor\":[],\"results\":[{\"tree\":\"(compilation_unit (namespace_member_declarations (namespace_member_declaration (type_declaration (class_definition \\\"class\\\" (identifier \\\"C\\\") (class_body \\\"{\\\" (class_member_declarations (class_member_declaration (common_member_declaration \\\"void\\\" (method_declaration (method_member_name (identifier \\\"F\\\")) \\\"(\\\" \\\")\\\" (method_body (block \\\"{\\\" (statement_list (statement (declarationStatement (local_variable_declaration (local_variable_type (type_ (base_type (simple_type (numeric_type (integral_type \\\"int\\\")))))) (local_variable_declarator (identifier \\\"x\\\") \\\"=\\\" (error \\\";\\\") (local_variable_initializer (expression (non_assignment_expression (conditional_expression (null_coalescing_expression (conditional_or_expression (conditional_and_expression (inclusive_or_expression (exclusive_or_expression (and_expression (equality_expression (relational_expression (shift_expression (additive_expression (multiplicative_expression (switch_expression (range_expression (unary_expression (primary_expression (primary_expression_start (predefined_type \\\"int\\\"))))))))))))))))))))))) (error \\\"<missing ';'>\\\"))) (statement (embedded_statement (simple_embedded_statement (expression (assignment (unary_expression (primary_expression (primary_expression_start (identifier \\\"y\\\")))) (assignment_operator \\\"=\\\") (expression (non_assignment_expression (conditional_expression (null_coalescing_expression (conditional_or_expression (conditional_and_expression (inclusive_or_expression (exclusive_or_expression (and_expression (equality_expression (relational_expression (shift_expression (additive_expression (multiplicative_expression (switch_expression (range_expression (unary_expression (primary_expression (primary_expression_start (literal \\\"2\\\")))))))))))))))))))))) \\\";\\\")))) \\\"}\\\")))))) \\\"}\\\"))))) <EOF>)\",\"next\":29}],\"diagnostics\":[[\"parser\",1,26],[\"parser\",1,32]],\"lexer_state\":{\"offset\":40,\"line\":1,\"column\":40,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "class C { void F(){ int x=; int y=2; } }",
      rule="compilation_unit",
    ),
    expected,
  )
}

///|
test "CSharp boundary syntax-recovery-04" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,7,\"\\n\",0,1,1,0,1],[1,26,\"class\",1,6,2,0,0],[2,7,\" \",6,7,2,5,1],[3,114,\"C\",7,8,2,6,0],[4,7,\" \",8,9,2,7,1],[5,125,\"{\",9,10,2,8,0],[6,7,\"\\n\",10,11,2,9,1],[7,7,\" \",12,13,3,1,1],[8,55,\"int\",13,16,3,2,0],[9,7,\" \",16,17,3,5,1],[10,114,\"x\",17,18,3,6,0],[11,134,\";\",18,19,3,7,0],[12,7,\" \",19,20,3,8,1],[13,55,\"int\",20,23,3,9,0],[14,7,\" \",23,24,3,12,1],[15,114,\"y\",24,25,3,13,0],[16,134,\";\",25,26,3,14,0],[17,7,\" \",26,27,3,15,1],[18,126,\"}\",27,28,3,16,0],[19,-1,\"<EOF>\",28,28,3,17,0]],\"lexer\":[{\"method\":\"OnOpenBrace\",\"offset\":10,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":28,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":0,\"modes\":[],\"error\":null}],\"preprocessor\":[],\"results\":[{\"tree\":\"(compilation_unit (namespace_member_declarations (namespace_member_declaration (type_declaration (class_definition \\\"class\\\" (identifier \\\"C\\\") (class_body \\\"{\\\" (class_member_declarations (class_member_declaration (common_member_declaration (typed_member_declaration (type_ (base_type (simple_type (numeric_type (integral_type \\\"int\\\"))))) (field_declaration (variable_declarators (variable_declarator (identifier \\\"x\\\"))) \\\";\\\")))) (class_member_declaration (common_member_declaration (typed_member_declaration (type_ (base_type (simple_type (numeric_type (integral_type \\\"int\\\"))))) (field_declaration (variable_declarators (variable_declarator (identifier \\\"y\\\"))) \\\";\\\"))))) \\\"}\\\"))))) <EOF>)\",\"next\":19}],\"diagnostics\":[[\"lexer\",3,0]],\"lexer_state\":{\"offset\":28,\"line\":3,\"column\":17,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary(
      "\nclass C {\n💥 int x; int y; }",
      rule="compilation_unit",
    ),
    expected,
  )
}

///|
test "CSharp boundary nested-format-09" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,116,\"1\",3,4,1,3,0],[2,133,\":\",4,5,1,4,0],[3,180,\"𐁽\\\"\",5,7,1,5,0],[4,-1,\"<EOF>\",7,7,1,7,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":3,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnColon\",\"offset\":5,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":2,\"modes\":[0,1],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":7,\"line\":1,\"column\":7,\"mode\":2,\"modes\":[0,1],\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"{1:𐁽\"", rule="tokens"),
    expected,
  )
}

///|
test "CSharp boundary isolation-01" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,52,\"if\",1,3,1,1,3],[1,181,\" \",3,4,1,3,1],[2,195,\"X\",4,5,1,4,3],[3,196,\"\\n\",5,6,1,5,3],[4,36,\"else\",7,11,2,1,3],[5,196,\"\\n\",11,12,2,5,3],[6,186,\"endif\",13,18,3,1,3],[7,196,\"\\n\",18,19,3,6,3],[8,-1,\"<EOF>\",19,19,4,0,0]],\"lexer\":[],\"preprocessor\":[{\"method\":\"OnPreprocessorExpressionConditionalSymbol\",\"offset\":5,\"value\":\"false\",\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":2,\"value\":\"false\",\"children\":[]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveIf\",\"offset\":7,\"value\":false,\"conditions\":[true,false],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveElse\",\"offset\":13,\"value\":true,\"conditions\":[true,true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null},{\"method\":\"OnPreprocessorDirectiveEndif\",\"offset\":19,\"value\":true,\"conditions\":[true],\"symbols\":[\"DEBUG\"],\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"error\":null}],\"results\":[{\"value\":false,\"tree\":\"(preprocessor_directive \\\"if\\\" (preprocessor_expression \\\"X\\\") (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":false,\"children\":[{\"rule\":2,\"value\":\"false\",\"children\":[]},{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":4},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"else\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":6},{\"value\":true,\"tree\":\"(preprocessor_directive \\\"endif\\\" (directive_new_line_or_sharp \\\"\\\\n\\\"))\",\"frame\":{\"rule\":0,\"value\":true,\"children\":[{\"rule\":1,\"value\":null,\"children\":[]}]},\"next\":8}],\"diagnostics\":[],\"lexer_state\":{\"offset\":19,\"line\":4,\"column\":0,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":{\"conditions\":[true],\"symbols\":[\"DEBUG\"]}}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("#if X\n#else\n#endif\n", rule="directives"),
    expected,
  )
}

///|
test "CSharp boundary isolation-02" {
  let expected = @json.parse(
    "{\"termination\":\"ok\",\"tokens\":[[0,123,\"$\\\"\",0,2,1,0,0],[1,177,\"fresh=\",2,8,1,2,0],[2,116,\"1\",9,10,1,9,0],[3,176,\"\\\"\",11,12,1,11,0],[4,-1,\"<EOF>\",12,12,1,12,0]],\"lexer\":[{\"method\":\"OnInterpolatedRegularStringStart\",\"offset\":2,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":0,\"modes\":[],\"error\":null},{\"method\":\"OpenBraceInside\",\"offset\":9,\"strings\":[false],\"braces\":[1],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnCloseBrace\",\"offset\":11,\"strings\":[false],\"braces\":[],\"verbatim\":false,\"level\":1,\"mode\":1,\"modes\":[0],\"error\":null},{\"method\":\"OnDoubleQuoteInside\",\"offset\":12,\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0,\"mode\":1,\"modes\":[0],\"error\":null}],\"preprocessor\":[],\"results\":[],\"diagnostics\":[],\"lexer_state\":{\"offset\":12,\"line\":1,\"column\":12,\"mode\":0,\"modes\":[],\"strings\":[],\"braces\":[],\"verbatim\":false,\"level\":0},\"condition_state\":null}",
  )
  @debug.assert_eq(
    @csharp.observe_boundary("$\"fresh={1}\"", rule="tokens"),
    expected,
  )
}
