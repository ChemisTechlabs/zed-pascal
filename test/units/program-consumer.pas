{$mode delphi}{$H+}
//  LSP fixture: consumes unit_geometry.pp from the same directory.
//   Drives pasls cross-unit go-to-definition / references / hover on
//   TPoint, TCircle, Distance, RegisterLogger.
//   Compiles with: fpc -B program-consumer.pas  (unit_geometry.pp must be
//   in the same directory or on the unit path) 
program program_consumer;

uses
  SysUtils,
  unit_geometry;

type
  TConsoleLogger = class(TInterfacedObject, ILogger)
  public
    procedure Log(const Msg: String);
  end;

procedure TConsoleLogger.Log(const Msg: String);
begin
  WriteLn('[console] ', Msg);
end;

var
  Origin, Target: TPoint;
  Circle: TCircle;
begin
  RegisterLogger(TConsoleLogger.Create);
  Origin := Default(TPoint);
  Target := Default(TPoint);
  Target.X := 3;
  Target.Y := 4;
  WriteLn('distance: ', Distance(Origin, Target):0:2);
  Circle := TCircle.Create('unit-circle', 1.0);
  try
    WriteLn(Circle.Name, ' area: ', Circle.Area:0:4);
  finally
    Circle.Free;
  end;
end.
