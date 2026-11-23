{$mode delphi}{$H+}
//  Grammar fixture: expressions and operators.
//   Covers: comparison, arithmetic, logical/bitwise (and or xor not shl shr div
//   mod), unary (+ - @ not), parens, set literals/ranges, calls, subscripts,
//   deref (^), dot access, `in`, `is`, `as`, `inherited`, legacy write format
//   (value:width:precision, needs mode delphi).
//   Compiles with: fpc -B expressions.pas 
program expressions;

uses
  SysUtils, Classes;

type
  TBase = class(TObject)
    procedure Speak; virtual;
  end;

  TDerived = class(TBase)
    procedure Speak; override;
  end;

procedure TBase.Speak;
begin
  WriteLn('base');
end;

procedure TDerived.Speak;
begin
  inherited Speak;
  WriteLn('derived');
end;

var
  A, B, C: Integer;
  R: Double;
  P: ^Integer;
  Obj: TBase;
  SetA, SetB: set of Byte;
  List: TStringList;
begin
  A := 10;
  B := 3;
  New(P);
  P^ := A;

  { comparison }
  if (A > B) and (A <> B) and (A >= B) and (B < A) and (B <= A) and (A = 10) then
    WriteLn('cmp');

  { arithmetic / bitwise }
  C := A + B - A * B div B mod B;
  C := C shl 1 shr 1;
  R := A / B;
  WriteLn(C:4, ' ', R:0:2);

  { logical / set operators }
  SetA := [1, 2, 3, 5..9];
  SetB := [2, 4] + SetA - [4];
  if (2 in SetB) and not (4 in SetB) then
    WriteLn('set');
  if (SetA * SetB <> []) or (SetA >= [1, 2]) xor False then
    WriteLn('logic');

  { unary }
  C := -A + +B;
  if @C <> nil then
    WriteLn('addr');

  { deref, subscript, call, dot }
  WriteLn(P^);
  List := TStringList.Create;
  try
    List.Add('x');
    List[0] := 'y';
    WriteLn(List.Count, List[0]);
  finally
    List.Free;
  end;

  { is / as / inherited }
  Obj := TDerived.Create;
  try
    if Obj is TDerived then
      TDerived(Obj).Speak;
    (Obj as TBase).Speak;
  finally
    Obj.Free;
  end;

  { precedence / parens }
  C := (A + B) * (A - B) div 2;
  WriteLn(C);
end.
