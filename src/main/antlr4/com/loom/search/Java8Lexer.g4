lexer grammar Java8Lexer;

// Minimal Java 8 lexer vocabulary required by `Java8.g4` (parser grammar via `tokenVocab`).
// This is intentionally simplified: it focuses on token literals and core token types so the
// ANTLR Maven plugin can generate sources successfully.

// Keywords (§3.9)
ABSTRACT : 'abstract';
ASSERT : 'assert';
BOOLEAN : 'boolean';
BREAK : 'break';
BYTE : 'byte';
CASE : 'case';
CATCH : 'catch';
CHAR : 'char';
CLASS : 'class';
CONST : 'const';
CONTINUE : 'continue';
DEFAULT : 'default';
DO : 'do';
DOUBLE : 'double';
ELSE : 'else';
ENUM : 'enum';
EXTENDS : 'extends';
FINAL : 'final';
FINALLY : 'finally';
FLOAT : 'float';
FOR : 'for';
GOTO : 'goto';
IF : 'if';
IMPLEMENTS : 'implements';
IMPORT : 'import';
INSTANCEOF : 'instanceof';
INT : 'int';
INTERFACE : 'interface';
LONG : 'long';
NATIVE : 'native';
NEW : 'new';
PACKAGE : 'package';
PRIVATE : 'private';
PROTECTED : 'protected';
PUBLIC : 'public';
RETURN : 'return';
SHORT : 'short';
STATIC : 'static';
STRICTFP : 'strictfp';
SUPER : 'super';
SWITCH : 'switch';
SYNCHRONIZED : 'synchronized';
THIS : 'this';
THROW : 'throw';
THROWS : 'throws';
TRANSIENT : 'transient';
TRY : 'try';
VOID : 'void';
VOLATILE : 'volatile';
WHILE : 'while';

// Separators (§3.11)
LPAREN : '(';
RPAREN : ')';
LBRACE : '{';
RBRACE : '}';
LBRACK : '[';
RBRACK : ']';
SEMI : ';';
COMMA : ',';
DOT : '.';

// Operators (§3.12) - core tokens used by the parser grammar literals
ASSIGN : '=';
GT : '>';
LT : '<';
BANG : '!';
TILDE : '~';
QUESTION : '?';
COLON : ':';

EQUAL : '==';
LE : '<=';
GE : '>=';
NOTEQUAL : '!=';

AND : '&&';
OR : '||';
INC : '++';
DEC : '--';

ADD : '+';
SUB : '-';
MUL : '*';
DIV : '/';
BITAND : '&';
BITOR : '|';
CARET : '^';
MOD : '%';

ARROW : '->';
COLONCOLON : '::';

// Compound assignments
ADD_ASSIGN : '+=';
SUB_ASSIGN : '-=';
MUL_ASSIGN : '*=';
DIV_ASSIGN : '/=';
AND_ASSIGN : '&=';
OR_ASSIGN : '|=';
XOR_ASSIGN : '^=';
MOD_ASSIGN : '%=';

LSHIFT : '<<';
RSHIFT : '>>';
URSHIFT : '>>>';
LSHIFT_ASSIGN : '<<=';
RSHIFT_ASSIGN : '>>=';
URSHIFT_ASSIGN : '>>>='; 

// Literals (simplified)
IntegerLiteral : [0-9]+;
FloatingPointLiteral : [0-9]+ '.' [0-9]* | [0-9]+;

BooleanLiteral : 'true' | 'false';
NullLiteral : 'null';

CharacterLiteral : '\'' ( ~['\\\r\n] | '\\' . ) '\'';
StringLiteral : '"' ( ~["\\\r\n] | '\\' . )* '"';

// Identifiers
Identifier : IdentifierStart IdentifierPart*;
fragment IdentifierStart : [A-Za-z$_];
fragment IdentifierPart : [A-Za-z0-9$_];

// Misc symbols used by the Java grammar
AT : '@';
ELLIPSIS : '...';

// Whitespace and comments
WS : [ \t\r\n\u000C]+ -> skip;
LINE_COMMENT : '//' ~[\r\n]* -> skip;
COMMENT : '/*' .*? '*/' -> skip;

