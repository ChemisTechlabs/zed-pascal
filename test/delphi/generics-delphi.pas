// Grammar fixture: Delphi-style generics (no `generic`/`specialize` keywords).
// Covers: generic type declarations `TList<T>`, named constraints in the
// parameter list (`K, V: IInterface`), generic routines, specialization at
// the use site (`TList<Integer>.Create`), typerefTpl / exprTpl with `<>`.
// COMPILATION: requires Delphi 2009+ (or FPC trunk 3.3.1+). NOT compilable
// with FPC 3.2.2, which only supports the `generic`/`specialize` syntax
// (see generics_fpc.pp). Grammar coverage for this file is validated in the
// tree-sitter-pascal repository (corpus tests), not here.
program generics_delphi;

type
  TList<T> = class(TObject)
  private
    FItems: array of T;
    function GetItem(Index: Integer): T;
  public
    procedure Add(const Item: T);
    property Items[Index: Integer]: T read GetItem;
  end;

  // multiple params with a named constraint
  TMap<K; V: IInterface> = class(TObject)
  public
    procedure Put(const Key: K; const Value: V);
  end;

  // generic routine
  function Identity<T>(const Value: T): T; forward;

procedure TList<T>.Add(const Item: T);
begin
  SetLength(FItems, Length(FItems) + 1);
  FItems[High(FItems)] := Item;
end;

function TList<T>.GetItem(Index: Integer): T;
begin
  Result := FItems[Index];
end;

procedure TMap<K; V>.Put(const Key: K; const Value: V);
begin
  WriteLn('put');
end;

function Identity<T>(const Value: T): T;
begin
  Result := Value;
end;

var
  Ints: TList<Integer>;
begin
  Ints := TList<Integer>.Create;
  try
    Ints.Add(1);
    WriteLn(Ints[0]);
  finally
    Ints.Free;
  end;
  WriteLn(Identity<Integer>(42));
end.
