{$mode objfpc}{$H+}
// Grammar fixture: consumes preprocessor_unit.pp so the unit compiles.
// Compiles with: fpc -B preprocessor-demo.pas
program preprocessor_demo;

uses
  preprocessor_unit;

begin
  WriteLn(FeatureName);
end.
