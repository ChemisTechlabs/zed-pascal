{$mode unleashed}
//  Grammar fixture: Unleashed Pascal dialect features.
//   Covers: {$mode unleashed}, composable records (embed, union, bitpacked
//   bitfields), tuple types/literals/destructuring, inline var/static/
//   threadstatic, for parallel ... step ... chunk, for-in unpack, match
//   statement + expression, lock/trylock, async/await, defer, leave,
//   compound assignment (div= mod= shl= shr=), string interpolation
//   $'...{expr}...', multiline backtick/triple-quote strings, digit
//   separators 1_000_000, Type(expr) intrinsic, auto-properties,
//   out-var f(var x) and discard f(_).
//   Parsed by: ./test/bench/bench.sh (parse-rate benchmark).
unit unleashed_fixture;

interface

uses
  SysUtils;

type
  TPoint = record
    x, y: Integer;
  end;

  TShape = record
    embed TPoint;
    name: string;
  end;

  TValue = record
    case kind: Integer of
      0: (i: Integer);
      1: (s: string);
  end;

  TFlags = bitpacked record
    a: 1;
    b: 3;
    c: 4;
  end;

  TPair = (Integer, string);
  TNamedPair = (first: Integer, second: string);

  TBox = record
    payload: Type(Integer);
    items: array[] of Integer;
    procedure Speak;
    property Title: string;
  end;

  TWorker = class
  private
    fLock: TObject;
  public
    procedure Run;
    procedure Work(items: array of Integer);
  end;

procedure Speak(const msg: string);
function Describe(x: Integer): string;

implementation

var
  counter: Integer;
  big: UInt128;
  static shared: Int128 = 0;

procedure Speak(const msg: string);
begin
  WriteLn(msg);
end;

function Describe(x: Integer): string;
var
  r: string;
begin
  r := match x of
    0: 'zero';
    1..10: 'small';
    otherwise: 'big';
  end;

  match x of
    1, 2, 3: r := 'few';
    _: r := 'many';
  end;

  Result := r;
end;

{ TWorker }

procedure TWorker.Run;
begin
  await Speak('running');
end;

procedure TWorker.Work(items: array of Integer);
var
  i: Integer;
  pair: TPair;
  a, b: Integer;
begin
  for parallel default var i := Low(items) to High(items) step 1 chunk 4 do
    shared += items[i];

  for (a, b) in [TPair.Create(1, 'one')] do
    WriteLn(a, b);

  pair := (42, $'answer {42}');

  lock fLock do
    counter += 1;

  trylock fLock do
    counter += 1
  else
    WriteLn('busy');

  defer
    WriteLn('done');

  counter div= 2;
  counter mod= 3;
  counter shl= 1;
  counter shr= 1;

  var n := 1_000_000;
  var msg := $'n={n}, hex=$FF_FF';
  var multi := `line one
line two`;
  var quoted := '''triple
quoted''';

  if counter > 0 then
    leave;

  exit(a, b);
end;

procedure TBox.Speak;
begin
  WriteLn(Title);
end;

procedure Demo;
var
  box: TBox;
  outVal: Integer;
begin
  box.Speak;
  box.Title := 'demo';
  GetPair(box, var outVal, _);
end;

procedure GetPair(const box: TBox; var value: Integer; _ignored: Integer);
begin
  value := 1;
end;

initialization
  counter := 0;
  big := $FF_FF_FF_FF;
  Speak('init');

finalization
  Speak('final');
end.
