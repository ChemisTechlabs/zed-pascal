{$mode objfpc}{$H+}
//  Grammar fixture: declaration forms.
//   Covers: var/threadvar, const/resourcestring/typed const with default values,
//   enum, set of, array (packed, multi-dim, dynamic), file, string[N],
//   procedure-reference types (plain / of object), pointer types, class of,
//   record with variant part, legacy object, class with visibility sections
//   (private/protected/public/published), fields, methods, properties,
//   class var, class constructor, forward routine declaration, interface with
//   GUID, class helper, absolute vars.
//   Compiles as a unit via consumers (oop-demo.pas, demo.lpr):
//       fpc -B oop-demo.pas 
unit declarations;

interface

uses
  SysUtils, Classes;

const
  DefaultName = 'anon';
  MaxSize: Integer = 1024;

resourcestring
  RsGreeting = 'Hello from resourcestring';

type
  { enums and sets }
  TColor = (clRed, clGreen = 5, clBlue);
  TColors = set of TColor;

  { arrays }
  TStaticArray = array[0..9] of Integer;
  TMatrix = packed array[0..3, 0..3] of Double;
  TDynamicArray = array of String;

  { file and string }
  TCharFile = file of Char;
  TShortString = string[80];

  { procedure reference types }
  TNotifyProc = procedure(Sender: TObject);
  TMethodProc = procedure(const Msg: String) of object;
  TFuncRef = function(X: Integer): Integer;

  { pointer and metaclass }
  PInteger = ^Integer;
  TComponentClass = class of TComponent;

  { record with variant part (unmanaged field types only) }
  TVariant = record
    Kind: Integer;
    case Integer of
      0: (I: Integer);
      1: (D: Double);
      2: (P: PInteger);
  end;

  { plain record and legacy object }
  TPoint = record
    X, Y: Double;
  end;

  TLegacyObject = object
    Value: Integer;
    procedure Init(AValue: Integer);
  end;

  { class with visibility sections, fields, methods, properties }
  TAnimal = class(TObject)
  private
    FName: String;
    FLegs: Integer;
  protected
    function GetName: String; virtual;
  public
    class var Population: Integer;
    class constructor Create;
    constructor Create(const AName: String; ALegs: Integer);
    destructor Destroy; override;
    procedure Speak; virtual;
    property Name: String read GetName write FName;
    property Legs: Integer index 1 read FLegs write FLegs stored True nodefault;
    property Tag: Integer read FLegs default 0;
  published
    property PublishedName: String read FName write FName;
  end;

  TAnimalClass = class of TAnimal;

  TButton = class(TObject)
  public
    procedure Click; virtual;
  end;

  { interface with GUID }
  IGreeter = interface
    ['{A1B2C3D4-E5F6-7890-ABCD-EF1234567890}']
    function Greet(const Name: String): String;
  end;

  { class helper }
  TAnimalHelper = class helper for TAnimal
    function Shout: String;
  end;

var
  GlobalCounter: Integer;
  threadvar ThreadCounter: Integer;
  AbsCounter: Integer absolute GlobalCounter;

procedure Bump;

implementation

{ forward declaration of a standalone routine (implementation section) }
procedure Later; forward;

procedure TLegacyObject.Init(AValue: Integer);
begin
  Value := AValue;
end;

class constructor TAnimal.Create;
begin
  Population := 0;
end;

constructor TAnimal.Create(const AName: String; ALegs: Integer);
begin
  inherited Create;
  FName := AName;
  FLegs := ALegs;
  Inc(Population);
end;

destructor TAnimal.Destroy;
begin
  Dec(Population);
  inherited Destroy;
end;

function TAnimal.GetName: String;
begin
  Result := FName;
end;

procedure TAnimal.Speak;
begin
  WriteLn(FName, ' speaks');
end;

procedure TButton.Click;
begin
  WriteLn('clicked');
end;

function TAnimalHelper.Shout: String;
begin
  Result := UpperCase(FName) + '!';
end;

procedure Bump;
begin
  Inc(GlobalCounter);
end;

procedure Later;
begin
  WriteLn('later');
end;

end.
