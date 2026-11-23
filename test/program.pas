{$mode delphi}{$H+}
//  Grammar fixture: program module structure.
//   Covers: program header, uses, label/const/type/var declaration sections,
//   nested routines, main begin..end. block.
//   Compiles with: fpc -B program.pas 
program program_demo;

uses
  SysUtils;

label
  Done;

const
  MaxItems = 100;
  Greeting = 'Hello';
  Pi: Double = 3.14159;

type
  TItemCount = Integer;
  TColor = (clRed, clGreen, clBlue);
  TCallback = procedure(const Msg: String);

var
  Items: array[1..MaxItems] of Integer;
  Count: TItemCount;
  OnDone: TCallback;

procedure Log(const Msg: String);
begin
  WriteLn('[log] ', Msg);
end;

function DoubleIt(Value: Integer): Integer;
  function Helper(X: Integer): Integer;
  begin
    Result := X * 2;
  end;
begin
  Result := Helper(Value);
end;

procedure Fill;
var
  I: Integer;
begin
  for I := 1 to MaxItems do
    Items[I] := I;
  Count := MaxItems;
end;

begin
  Fill;
  Log(Greeting);
  WriteLn(DoubleIt(Count));
  if Count = MaxItems then
    goto Done;
  Log('short');
Done:
  WriteLn(Pi:0:5);
end.
