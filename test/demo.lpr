{$mode delphi}{$H+}
// LSP fixture: project file tying the units together. Open this file (or the
// test/ directory) in Zed so pasls resolves cross-unit symbols.
// Compiles with (units live in subdirectories):
//   fpc -B -Fuunits -Fuoop -Fuoperators -Fugenerics demo.lpr
program demo;

uses
  SysUtils,
  unit_geometry,
  declarations,
  operators,
  generics_fpc;

var
  Circle: TCircle;
  V: TVector;
begin
  Circle := TCircle.Create('demo', 2.5);
  try
    WriteLn(Circle.Area:0:4);
  finally
    Circle.Free;
  end;
  V := Default(TVector);
  V.X := 3;
  V.Y := 4;
  WriteLn('len approx ', Sqrt(V.X * V.X + V.Y * V.Y):0:2);
end.
