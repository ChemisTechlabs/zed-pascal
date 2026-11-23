{$mode delphi}{$H+}
//  Grammar fixture: literals and initializers.
//   Covers: decimal/hex integers, floats/exponents, strings with '' escape,
//   char literals (#NN), nil/true/false, set literals, ranges, array and record
//   constant initializers.
//   Compiles with: fpc -B literals.pas 
program literals;

type
  TPoint = record
    X, Y: Integer;
  end;

const
  DecInt = 42;
  HexInt = $FF;
  NegHex = -$10;
  FloatVal = 3.14;
  ExpFloat = 1.5e-3;
  Str = 'it''s';
  CharA = #65;
  CharCr = #13#10;
  BoolT = True;
  BoolF = False;
  NilPtr: Pointer = nil;
  SetVal: set of Byte = [1, 2, 5..9];
  ArrVal: array[0..2] of Integer = (10, 20, 30);
  RecVal: TPoint = (X: 1; Y: 2);

begin
  WriteLn(DecInt, ' ', HexInt, ' ', NegHex);
  WriteLn(FloatVal:0:5, ' ', ExpFloat:0:6);
  WriteLn(Str, CharA, CharCr);
  WriteLn(BoolT, ' ', BoolF, ' ', NilPtr = nil);
  if 5 in SetVal then
    WriteLn('in set');
  WriteLn(ArrVal[0], ArrVal[1], ArrVal[2]);
  WriteLn(RecVal.X, ':', RecVal.Y);
end.
