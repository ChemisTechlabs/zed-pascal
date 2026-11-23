{$mode objfpc}{$H+}
//  Grammar fixture: exercises hints_fpc.pp interface routines.
//   Compiles with: fpc -B hints-demo.pas  (hints_fpc.pp in same directory) 
program hints_demo;

uses
  hints_fpc;

begin
  CdeclProc(1);
  StdcallProc(2);
  RegisterProc(3);
  PlatformProc;
  InlineProc;
  OverloadedProc(42);
  OverloadedProc('str');
  PublicNamed;
  NewProc;
  WriteLn(CVarExport);
end.
