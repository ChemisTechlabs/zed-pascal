//  Grammar fixture: library module with exports clause.
//   Covers: library header, exported routines, exports with `name` and
//   (non-Darwin only) `index` — FPC rejects `index` exports under Darwin,
//   hence the {$IFNDEF DARWIN} gate.
//   Compiles with: fpc -B library.lpr  (produces liblibrary.dylib/.so/.dll) 
library library_demo;

{$mode objfpc}{$H+}

function Add(A, B: Integer): Integer; cdecl;
begin
  Result := A + B;
end;

function Multiply(A, B: Integer): Integer; cdecl;
begin
  Result := A * B;
end;

exports
  Add name 'pascal_add'
{$IFNDEF DARWIN}
  , Multiply index 2
{$ELSE}
  , Multiply name 'pascal_multiply'
{$ENDIF}
  ;

begin
end.
