// Grammar fixture: statements.
// Covers: if/else-if/else, while, repeat-until, for-to/downto, for-in,
// case-of with else and ranges, try-except with on-do handlers and else,
// try-finally, with, raise, goto + label, empty asm block, typed const
// with array initializer, legacy write format (mode delphi).
// Compiles with: fpc -B statements.pas
{$mode delphi}{$H+}
program statements;
uses SysUtils, Classes;
label bailout;
var i, n: Integer; total: Double; arr: array[0..4] of Integer = (10,20,30,40,50);
begin
  if n > 0 then WriteLn('pos') else if n = 0 then WriteLn('zero') else WriteLn('neg');
  while n > 0 do Dec(n);
  repeat Inc(n); until n >= 5;
  for i := 0 to 4 do WriteLn(arr[i]);
  for i := 4 downto 0 do WriteLn(arr[i]);
  for i in arr do total := total + i;
  case n of 0..2: WriteLn('low'); 3,4: WriteLn('mid'); else WriteLn('high'); end;
  try if total = 0 then raise Exception.Create('zero');
  except on E: Exception do WriteLn('caught: ', E.Message); else WriteLn('other'); end;
  try WriteLn('body'); finally WriteLn('cleanup'); end;
  with TStringList.Create do try Add('x'); WriteLn(Count); finally Free; end;
  asm end;
  if total < 0 then goto bailout;
  WriteLn('done');
bailout: WriteLn('bail');
end.
