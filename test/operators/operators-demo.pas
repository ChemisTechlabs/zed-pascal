{$mode objfpc}{$H+}
//  Grammar fixture: uses overloaded operators from operators.pp.
//   Compiles with: fpc -B operators-demo.pas  (operators.pp in same directory) 
program operators_demo;

uses
  operators;

var
  V1, V2, V3: TVector;
begin
  V1 := Default(TVector);
  V1.X := 1;
  V1.Y := 2;
  V2 := V1 * 2.0 + V1;
  V3 := V2 - V1;
  if (V2 <> V1) and (V3 = V1) then
    WriteLn('vectors ok');
end.
