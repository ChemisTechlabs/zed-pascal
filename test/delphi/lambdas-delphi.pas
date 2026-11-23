// Grammar fixture: Delphi anonymous methods (lambdas) and `reference to`.
// Covers: `procedure (...) ... begin end` / `function (...): T ... end`
// as expressions, `reference to` procedure types, capturing in a call.
// COMPILATION: requires Delphi 2009+. NOT compilable with FPC 3.2.2
// (no anonymous-method support). Grammar coverage for this file is validated in the
// tree-sitter-pascal repository (corpus tests), not here.
program lambdas_delphi;

type
  TIntFunc = reference to function(X: Integer): Integer;
  TNotify = reference to procedure(const Msg: String);

function Apply(Fn: TIntFunc; Value: Integer): Integer;
begin
  Result := Fn(Value);
end;

procedure RunAll(Handlers: array of TNotify);
var
  H: TNotify;
begin
  for H in Handlers do
    H('ping');
end;

var
  Doubler: TIntFunc;
  Factor: Integer;
begin
  Factor := 2;
  Doubler := function(X: Integer): Integer
    begin
      Result := X * Factor;
    end;
  WriteLn(Apply(Doubler, 21));

  RunAll([procedure(const Msg: String)
    begin
      WriteLn('a: ', Msg);
    end,
    procedure(const Msg: String)
    begin
      WriteLn('b: ', Msg);
    end]);
end.
