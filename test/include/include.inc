//  Grammar fixture: include file with bare definitions (grammar root allows
//   _definitions without a program/unit wrapper).
//   NOT compilable standalone. Include it from a .pas/.pp via:
// $I include.inc
//   See uses-include.pas, which compiles with: fpc -B uses-include.pas
const
  IncMagic = 1337;

type
  TIncEnum = (ieOne, ieTwo);

var
  IncCounter: Integer;

procedure IncBump;
begin
  Inc(IncCounter);
end;
