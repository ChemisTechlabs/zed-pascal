{$mode objfpc}{$H+}
// Grammar fixture: preprocessor directives and comment styles.
// Covers: IFDEF/IFNDEF/ELSE/ENDIF around statements in a block and around a
// whole begin..end body, DEFINE, MODE, H+, APPTYPE, plain directives,
// line comments, brace block comments, paren-star block comments, and
// doc comments (highlighted as @comment.doc).
// Compiles with: fpc -B preprocessor_unit.pp via a consumer (FPC 3.2.2)
unit preprocessor_unit;

{$DEFINE USE_FEATURE}

interface

uses
  SysUtils;

/// Doc comment on the interface routine.
function FeatureName: String;

implementation

function FeatureName: String;
begin
{$IFDEF USE_FEATURE}
  Result := 'feature-on';
{$ELSE}
  Result := 'feature-off';
{$ENDIF}
end;

procedure Nested;
begin
{$IFDEF FPC}
  WriteLn('fpc');
{$ELSE}
  WriteLn('not fpc');
{$ENDIF}
end;

procedure WholeBody;
{$IFDEF FPC}
begin
  WriteLn('fpc body');
end;
{$ELSE}
begin
  WriteLn('other body');
end;
{$ENDIF}

initialization
  { block comment in initialization }
  (* another block comment *)
  // line comment
  Nested;
  WholeBody;

end.
