// Grammar fixture: Delphi namespaces (dotted unit/module names).
// Covers: moduleName with dots in the unit header and in uses clauses
// (typerefDot/genericDot on module names, highlighted as @namespace).
// COMPILATION: requires Delphi (namespaced units). NOT compilable with
// FPC 3.2.2. Grammar coverage for this file is validated in the
// tree-sitter-pascal repository (corpus tests), not here.
unit Acme.Core.Utils;

interface

uses
  System.SysUtils,
  Acme.Core.Types;

function Shout(const S: String): String;

implementation

function Shout(const S: String): String;
begin
  Result := UpperCase(S) + '!';
end;

end.
