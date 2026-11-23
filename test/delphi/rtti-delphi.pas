// Grammar fixture: Delphi extended RTTI attributes, dispinterface, abstract
// classes, class var / class property and strict visibility.
// Covers: rttiAttributes `[Attr(...)]` on types, fields, properties,
// routines, enums and interface members (incl. multi-attribute lists),
// `dispinterface` with dispid, `abstract` class modifier, `class var`,
// `class property`, `strict private` / `strict protected`.
// COMPILATION: requires Delphi 2010+ (custom RTTI attributes). NOT
// compilable with FPC 3.2.2. Grammar coverage for this file is validated in the
// tree-sitter-pascal repository (corpus tests), not here.
{$RTTI EXPLICIT METHODS([vcPublic]) PROPERTIES FIELDS}
program rtti_delphi;

type
  [Serializable]
  TPoint = record
    X, Y: Double;
  end;

  [Table('users')]
  TUser = class(TObject)
  private
    FName: String;
    class var FCount: Integer;
    class property Count: Integer read FCount;
  public
    [ReadOnly]
    property Name: String read FName write FName;
    [MyAttr(42, 'tag')]
    procedure Save(const Data: String); virtual;
  end;

  TAbstract = class abstract(TObject)
    procedure Work; virtual; abstract;
  end;

  [TMyAttribute(1234)]
  TColor = (clRed, clGreen, clBlue);

  IGreeter = dispinterface
    ['{B2C3D4E5-F6A7-8901-BCDE-F12345678901}']
    procedure Greet; dispid 1;
    property Name: String read GetName write SetName; dispid 2;
  end;

  TStrict = class(TObject)
  strict private
    FHidden: Integer;
  strict protected
    function GetHidden: Integer;
  end;

procedure TUser.Save(const Data: String);
begin
  WriteLn(Data);
end;

function TStrict.GetHidden: Integer;
begin
  Result := FHidden;
end;

var
  [TMyAttribute]
  GlobalCounter: Integer;

begin
end.
