{$mode objfpc}{$H+}
//  Grammar fixture: specializes generics_fpc.pp.
//   Covers: `specialize` on types and generic routines, exprTpl calls.
//   Compiles with: fpc -B generics-demo.pas  (generics_fpc.pp in same directory) 
program generics_demo;

uses
  generics_fpc;

type
  TIntList = specialize TList<Integer>;
  TStringList2 = specialize TList<String>;
  TRepo = specialize TRepository<TObject>;

var
  Ints: TIntList;
  Repos: TRepo;
begin
  Ints := TIntList.Create;
  try
    Ints.Add(1);
    Ints.Add(2);
    WriteLn(Ints[1]);
  finally
    Ints.Free;
  end;
  Repos := TRepo.Create;
  try
    Repos.Save(TObject.Create);
  finally
    Repos.Free;
  end;
  WriteLn(specialize Identity<Integer>(42));
end.
