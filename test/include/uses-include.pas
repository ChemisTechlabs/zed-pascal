{$mode objfpc}{$H+}
//  Grammar fixture: program pulling in include.inc via {$I ...}.
//   Compiles with: fpc -B uses-include.pas  (include.inc in same directory) 
program uses_include;

{$I include.inc}

begin
  IncBump;
  WriteLn(IncMagic, ' ', IncCounter, ' ', Ord(ieTwo));
end.
