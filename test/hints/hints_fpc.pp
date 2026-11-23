{$mode objfpc}{$H+}
//  Grammar fixture: FPC declaration hints and external declarations.
//   Covers: calling conventions (cdecl, stdcall, register), `deprecated`
//   (plain and with message), `platform`, `inline`, `overload`,
//   `external ... name` / `external ... index`, `public name`,
//   implementation-section `public; alias:'_X'; cdecl` directive chain and
//   bracket hints, `varargs` (external-only), `cvar` exported variable.
//   Compiles as a unit via hints-demo.pas:
//       fpc -B hints-demo.pas
//   Notes: `alias` is not allowed in the interface section (FPC), and
//   `index` on external declarations is not supported under Darwin. 
unit hints_fpc;

interface

var
  CVarExport: Integer; cvar;

procedure CdeclProc(X: Integer); cdecl;
procedure StdcallProc(X: Integer); stdcall;
procedure RegisterProc(X: Integer); register;
procedure OldProc; deprecated;
procedure OldProc2; deprecated 'use NewProc instead';
procedure PlatformProc; platform;
procedure InlineProc; inline;
procedure OverloadedProc(X: Integer); overload;
procedure OverloadedProc(const S: String); overload;
procedure ExtProc; external 'libm.so.6' name 'sin';
{$IFNDEF DARWIN}
procedure ExtProc2; external 'libm.so.6' index 7;
{$ENDIF}
procedure VarArgsProc(const Fmt: String); varargs; cdecl; external 'libc.so.6' name 'printf';
procedure PublicNamed; public name '_PUBLIC_NAMED';
procedure NewProc;

implementation

procedure CdeclProc(X: Integer); cdecl;
begin
  WriteLn(X);
end;

procedure StdcallProc(X: Integer); stdcall;
begin
  WriteLn(X);
end;

procedure RegisterProc(X: Integer); register;
begin
  WriteLn(X);
end;

procedure OldProc;
begin
end;

procedure OldProc2;
begin
end;

procedure PlatformProc;
begin
end;

procedure InlineProc;
begin
end;

procedure OverloadedProc(X: Integer);
begin
  WriteLn(X);
end;

procedure OverloadedProc(const S: String);
begin
  WriteLn(S);
end;

procedure PublicNamed;
begin
end;

{ alias/public/cdecl are only allowed in the implementation section;
  standalone directive chain form: }
procedure AliasedImpl; public; alias: '_ALIASED'; cdecl;
begin
end;

{ bracket hint list }
procedure BracketHint; [cdecl];
begin
end;

procedure NewProc;
begin
  WriteLn('new');
end;

end.
