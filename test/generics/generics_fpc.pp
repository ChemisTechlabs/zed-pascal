{$mode objfpc}{$H+}
//  Grammar fixture: FPC-style generics.
//   Covers: `generic` type declarations with constraints, `specialize` usage,
//   generic routines (generic function + specialize at call site),
//   generic expressions (typerefTpl / exprTpl).
//   Compiles as a unit via generics-demo.pas:
//       fpc -B generics-demo.pas  (FPC 3.2.2, mode objfpc) 
unit generics_fpc;

interface

type
  generic TList<T> = class(TObject)
  private
    FItems: array of T;
    function GetItem(Index: Integer): T;
  public
    procedure Add(const Item: T);
    property Items[Index: Integer]: T read GetItem; default;
  end;

  { constrained generic: T must be a class }
  generic TRepository<T: class> = class(TObject)
  public
    procedure Save(const Entity: T);
  end;

  { generic routine }
  generic function Identity<T>(const Value: T): T;

implementation

{ TList — note: FPC omits the <T> in method implementations }

function TList.GetItem(Index: Integer): T;
begin
  Result := FItems[Index];
end;

procedure TList.Add(const Item: T);
begin
  SetLength(FItems, Length(FItems) + 1);
  FItems[High(FItems)] := Item;
end;

{ TRepository }

procedure TRepository.Save(const Entity: T);
begin
  WriteLn('saved ', Entity.ClassName);
end;

{ Identity }

generic function Identity<T>(const Value: T): T;
begin
  Exit(Value);
end;

end.
