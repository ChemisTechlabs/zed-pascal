// Grammar fixture: inline variable declarations (varDef in statements) and
// inline for-loop variables.
// Covers: `var x: T;` as a statement inside begin..end, `for var i := ...`,
// combination with an anonymous function.
// COMPILATION: requires Delphi 2009+. NOT compilable with FPC 3.2.2
// (FPC has no inline variable declarations). Grammar coverage for this file is validated in the
// tree-sitter-pascal repository (corpus tests), not here.
program inlinevar_delphi;

type
  TIntFunc = function(X: Integer): Integer;

var
  Total: Integer;

begin
  var greeting: String;
  greeting := 'hi';
  WriteLn(greeting);

  for var i := 1 to 5 do
    Total := Total + i;

  var square: TIntFunc;
  square := function(X: Integer): Integer
    begin
      Result := X * X;
    end;
  WriteLn(square(Total));
end.
