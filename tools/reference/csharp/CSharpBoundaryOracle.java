// Observations of the unchanged pinned grammar/helpers, including failed actions.
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.lang.reflect.*;
import java.util.*;
import org.antlr.v4.runtime.*;
import org.antlr.v4.runtime.misc.Interval;
import org.antlr.v4.runtime.tree.*;

public class CSharpBoundaryOracle {
    static String q(String s) { return CSharpOracle.quote(s, false); }
    static String error(Throwable e) {
        while (e instanceof InvocationTargetException) e = ((InvocationTargetException)e).getTargetException();
        return e.getClass().getSimpleName();
    }
    static String value(Object v) { return v instanceof String ? q((String)v) : String.valueOf(v); }
    static String frame(ParserRuleContext c) {
        List<String> children = new ArrayList<>();
        if(c.children != null) for(ParseTree child:c.children)
            if(child instanceof ParserRuleContext) children.add(frame((ParserRuleContext)child));
        String v="null";
        try { v=value(c.getClass().getField("value").get(c)); }
        catch(NoSuchFieldException e) {} catch(ReflectiveOperationException e) { throw new IllegalStateException(e); }
        return "{\"rule\":"+c.getRuleIndex()+",\"value\":"+v+",\"children\":["+String.join(",",children)+"]}";
    }
    static class BoundaryLexer extends CSharpTraceOracle.TraceLexer {
        Throwable failed;
        BoundaryLexer(CharStream s) { super(s); }
        @Override void record(String name) {
            events.add("{\"method\":"+q(name)+",\"offset\":"+getCharIndex()
                +",\"strings\":"+CSharpTraceOracle.bottomFirst(interpolatedVerbatiums)
                +",\"braces\":"+CSharpTraceOracle.bottomFirst(curlyLevels)
                +",\"verbatim\":"+verbatium+",\"level\":"+interpolatedStringLevel+",\"mode\":"+_mode
                +",\"modes\":"+Arrays.toString(_modeStack.toArray())
                +",\"error\":"+(failed==null?"null":q(error(failed)))+"}");
        }
        @Override protected void OnInterpolatedRegularStringStart() { try { super.OnInterpolatedRegularStringStart(); } catch(RuntimeException e) { failed=e; record("OnInterpolatedRegularStringStart"); throw e; } }
        @Override protected void OnInterpolatedVerbatiumStringStart() { try { super.OnInterpolatedVerbatiumStringStart(); } catch(RuntimeException e) { failed=e; record("OnInterpolatedVerbatiumStringStart"); throw e; } }
        @Override protected void OnOpenBrace() { try { super.OnOpenBrace(); } catch(RuntimeException e) { failed=e; record("OnOpenBrace"); throw e; } }
        @Override protected void OnCloseBrace() { try { super.OnCloseBrace(); } catch(RuntimeException e) { failed=e; record("OnCloseBrace"); throw e; } }
        @Override protected void OnColon() { try { super.OnColon(); } catch(RuntimeException e) { failed=e; record("OnColon"); throw e; } }
        @Override protected void OpenBraceInside() { try { super.OpenBraceInside(); } catch(RuntimeException e) { failed=e; record("OpenBraceInside"); throw e; } }
        @Override protected void OnDoubleQuoteInside() { try { super.OnDoubleQuoteInside(); } catch(RuntimeException e) { failed=e; record("OnDoubleQuoteInside"); throw e; } }
        @Override protected void OnCloseBraceInside() { try { super.OnCloseBraceInside(); } catch(RuntimeException e) { failed=e; record("OnCloseBraceInside"); throw e; } }
    }
    static class BoundaryParser extends CSharpTraceOracle.TraceParser {
        Throwable failed;
        BoundaryParser(TokenStream s) { super(s); }
        String state() {
            try {
                Field f=CSharpPreprocessorParserBase.class.getDeclaredField("conditions"); f.setAccessible(true);
                @SuppressWarnings("unchecked") Deque<Boolean> conditions=(Deque<Boolean>)f.get(this);
                List<String> symbols=new ArrayList<>(ConditionalSymbols); Collections.sort(symbols);
                List<String> quoted=new ArrayList<>(); for(String symbol:symbols) quoted.add(q(symbol));
                return "{\"conditions\":"+CSharpTraceOracle.bottomFirst(conditions)+",\"symbols\":["+String.join(",",quoted)+"]}";
            } catch(ReflectiveOperationException e) { throw new IllegalStateException(e); }
        }
        @Override void record(String name) {
            try {
                Field f=CSharpPreprocessorParserBase.class.getDeclaredField("conditions"); f.setAccessible(true);
                @SuppressWarnings("unchecked") Deque<Boolean> conditions=(Deque<Boolean>)f.get(this);
                List<String> symbols=new ArrayList<>(ConditionalSymbols); Collections.sort(symbols);
                List<String> quoted=new ArrayList<>(); for(String symbol:symbols) quoted.add(q(symbol));
                Object v=_ctx.getClass().getField("value").get(_ctx);
                events.add("{\"method\":"+q(name)+",\"offset\":"+getCurrentToken().getStartIndex()
                    +",\"value\":"+value(v)+",\"conditions\":"+CSharpTraceOracle.bottomFirst(conditions)
                    +",\"symbols\":["+String.join(",",quoted)+"],\"frame\":"+frame(_ctx)
                    +",\"error\":"+(failed==null?"null":q(error(failed)))+"}");
            } catch(ReflectiveOperationException e) { throw new IllegalStateException(e); }
        }
        @Override protected void OnPreprocessorDirectiveDefine() { try { super.OnPreprocessorDirectiveDefine(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveDefine"); throw e; } }
        @Override protected void OnPreprocessorDirectiveUndef() { try { super.OnPreprocessorDirectiveUndef(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveUndef"); throw e; } }
        @Override protected void OnPreprocessorDirectiveIf() { try { super.OnPreprocessorDirectiveIf(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveIf"); throw e; } }
        @Override protected void OnPreprocessorDirectiveElif() { try { super.OnPreprocessorDirectiveElif(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveElif"); throw e; } }
        @Override protected void OnPreprocessorDirectiveElse() { try { super.OnPreprocessorDirectiveElse(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveElse"); throw e; } }
        @Override protected void OnPreprocessorDirectiveEndif() { try { super.OnPreprocessorDirectiveEndif(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveEndif"); throw e; } }
        @Override protected void OnPreprocessorDirectiveLine() { try { super.OnPreprocessorDirectiveLine(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveLine"); throw e; } }
        @Override protected void OnPreprocessorDirectiveError() { try { super.OnPreprocessorDirectiveError(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveError"); throw e; } }
        @Override protected void OnPreprocessorDirectiveWarning() { try { super.OnPreprocessorDirectiveWarning(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveWarning"); throw e; } }
        @Override protected void OnPreprocessorDirectiveRegion() { try { super.OnPreprocessorDirectiveRegion(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveRegion"); throw e; } }
        @Override protected void OnPreprocessorDirectiveEndregion() { try { super.OnPreprocessorDirectiveEndregion(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveEndregion"); throw e; } }
        @Override protected void OnPreprocessorDirectivePragma() { try { super.OnPreprocessorDirectivePragma(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectivePragma"); throw e; } }
        @Override protected void OnPreprocessorDirectiveNullable() { try { super.OnPreprocessorDirectiveNullable(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorDirectiveNullable"); throw e; } }
        @Override protected void OnPreprocessorExpressionTrue() { try { super.OnPreprocessorExpressionTrue(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionTrue"); throw e; } }
        @Override protected void OnPreprocessorExpressionFalse() { try { super.OnPreprocessorExpressionFalse(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionFalse"); throw e; } }
        @Override protected void OnPreprocessorExpressionConditionalSymbol() { try { super.OnPreprocessorExpressionConditionalSymbol(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionConditionalSymbol"); throw e; } }
        @Override protected void OnPreprocessorExpressionConditionalOpenParens() { try { super.OnPreprocessorExpressionConditionalOpenParens(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionConditionalOpenParens"); throw e; } }
        @Override protected void OnPreprocessorExpressionConditionalBang() { try { super.OnPreprocessorExpressionConditionalBang(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionConditionalBang"); throw e; } }
        @Override protected void OnPreprocessorExpressionConditionalEq() { try { super.OnPreprocessorExpressionConditionalEq(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionConditionalEq"); throw e; } }
        @Override protected void OnPreprocessorExpressionConditionalNe() { try { super.OnPreprocessorExpressionConditionalNe(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionConditionalNe"); throw e; } }
        @Override protected void OnPreprocessorExpressionConditionalAnd() { try { super.OnPreprocessorExpressionConditionalAnd(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionConditionalAnd"); throw e; } }
        @Override protected void OnPreprocessorExpressionConditionalOr() { try { super.OnPreprocessorExpressionConditionalOr(); } catch(RuntimeException e) { failed=e; record("OnPreprocessorExpressionConditionalOr"); throw e; } }
    }
    public static void main(String[] args) throws Exception {
        BufferedReader input=new BufferedReader(new InputStreamReader(System.in,StandardCharsets.UTF_8));
        String line;
        while((line=input.readLine())!=null) {
            String[] parts=line.split(" ",2); String stage=parts[0];
            String source=new String(Base64.getDecoder().decode(parts[1]),StandardCharsets.UTF_8);
            BoundaryLexer lexer=new BoundaryLexer(CharStreams.fromString(source));
            List<String> diagnostics=new ArrayList<>(), messages=new ArrayList<>(), rows=new ArrayList<>();
            List<String> results=new ArrayList<>(); List<Token> tokens=new ArrayList<>();
            BaseErrorListener listener=new BaseErrorListener() {
                @Override public void syntaxError(Recognizer<?,?> r,Object sym,int row,int col,String msg,RecognitionException e) {
                    diagnostics.add("["+q(r instanceof Lexer?"lexer":"parser")+","+row+","+col+"]");
                    messages.add(q(msg));
                }
            };
            lexer.addErrorListener(listener); BoundaryParser preprocessor=null;
            String termination="ok";
            try {
                while(true) { Token t=lexer.nextToken(); ((WritableToken)t).setTokenIndex(tokens.size()); tokens.add(t); if(t.getType()==Token.EOF) break; }
                CommonTokenStream stream=new CommonTokenStream(new ListTokenSource(tokens),stage.equals("directives")?CSharpLexer.DIRECTIVE:Token.DEFAULT_CHANNEL);
                stream.fill();
                if(stage.equals("directives")) {
                    preprocessor=new BoundaryParser(stream); preprocessor.addErrorListener(listener);
                    while(preprocessor.getCurrentToken().getType()!=Token.EOF) {
                        int before=stream.index();
                        CSharpPreprocessorParser.Preprocessor_directiveContext c=preprocessor.preprocessor_directive();
                        results.add("{\"value\":"+value(c.value)+",\"tree\":"+q(CSharpOracle.tree(c,preprocessor))
                            +",\"frame\":"+frame(c)+",\"next\":"+stream.index()+"}");
                        if(before==stream.index()) throw new IllegalStateException("no progress");
                    }
                } else if(!stage.equals("tokens")) {
                    CSharpParser parser=new CSharpParser(stream); parser.removeErrorListeners(); parser.addErrorListener(listener);
                    ParserRuleContext c=(ParserRuleContext)parser.getClass().getMethod(stage).invoke(parser);
                    results.add("{\"tree\":"+q(CSharpOracle.tree(c,parser))+",\"next\":"+stream.index()+"}");
                }
            } catch(Throwable e) { termination=error(e); }
            for(Token t:tokens) rows.add("["+t.getTokenIndex()+","+t.getType()+","+q(t.getText())+","+t.getStartIndex()+","+(t.getStopIndex()+1)+","+t.getLine()+","+t.getCharPositionInLine()+","+t.getChannel()+"]");
            String lexerState="{\"offset\":"+lexer.getCharIndex()+",\"line\":"+lexer.getLine()+",\"column\":"+lexer.getCharPositionInLine()
                +",\"mode\":"+lexer._mode+",\"modes\":"+Arrays.toString(lexer._modeStack.toArray())
                +",\"strings\":"+CSharpTraceOracle.bottomFirst(lexer.interpolatedVerbatiums)
                +",\"braces\":"+CSharpTraceOracle.bottomFirst(lexer.curlyLevels)+",\"verbatim\":"+lexer.verbatium+",\"level\":"+lexer.interpolatedStringLevel+"}";
            System.out.println("{\"termination\":"+q(termination)+",\"tokens\":["+String.join(",",rows)
                +"],\"lexer\":["+String.join(",",lexer.events)+"],\"preprocessor\":["+String.join(",",preprocessor==null?List.of():preprocessor.events)
                +"],\"results\":["+String.join(",",results)+"],\"diagnostics\":["+String.join(",",diagnostics)
                +"],\"messages\":["+String.join(",",messages)+"],\"lexer_state\":"+lexerState+",\"condition_state\":"+(preprocessor==null?"null":preprocessor.state())+"}");
        }
    }
}
