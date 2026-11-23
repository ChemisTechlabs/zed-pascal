{$mode delphi}{$H+}
//  Grammar + LSP fixture: OOP usage of declarations.pp.
//   Covers: constructor/destructor calls, virtual/override dispatch, polymorphism
//   via metaclass, `is`/`as`, class var, interface GUID reference, helper method,
//   try/finally with Free. pasls hover/definition targets.
//   Compiles with: fpc -B oop-demo.pas  (declarations.pp in same directory) 
program oop_demo;

uses
  SysUtils,
  declarations ;

var
  Animal: TAnimal;
  Meta: TAnimalClass;
begin
  Animal := TAnimal.Create('rex', 4);
  try
    Animal.Speak;
    WriteLn('shout: ', Animal.Shout);
    WriteLn('population: ', TAnimal.Population);
    Meta := TAnimal;
    WriteLn('metaclass: ', Meta.ClassName);
    if Animal is TAnimal then
      WriteLn((Animal as TAnimal).Name);
    WriteLn(RsGreeting);
  finally
    Animal.Free;
  end;
end.
