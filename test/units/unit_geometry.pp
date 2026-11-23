{$mode objfpc}{$H+}
//  Grammar + LSP fixture: unit with interface/implementation/initialization/
//   finalization sections. Cross-unit LSP scenarios (go-to-definition, references,
//   hover) target this unit from program-consumer.pas and demo.lpr.
//   Compiles with: fpc -B -FU. unit-geometry.pp 
unit unit_geometry;

interface

uses
  SysUtils, Classes;

const
  VersionMajor = 1;
  VersionMinor = 2;

type
  TPoint = record
    X, Y: Double;
  end;

  TShape = class(TObject)
  private
    FName: String;
  protected
    function GetArea: Double; virtual; abstract;
  public
    constructor Create(const AName: String);
    property Name: String read FName write FName;
    property Area: Double read GetArea;
  end;

  TCircle = class(TShape)
  private
    FRadius: Double;
  protected
    function GetArea: Double; override;
  public
    constructor Create(const AName: String; ARadius: Double);
    property Radius: Double read FRadius write FRadius;
  end;

  ILogger = interface
    ['{8F4B2C1A-9E3D-4A7B-B5C6-1D2E3F4A5B6C}']
    procedure Log(const Msg: String);
  end;

procedure RegisterLogger(ALogger: ILogger);
function Distance(const A, B: TPoint): Double;

var
  DefaultLogger: ILogger;

implementation

var
  Logger: ILogger;

procedure RegisterLogger(ALogger: ILogger);
begin
  Logger := ALogger;
end;

function Distance(const A, B: TPoint): Double;
begin
  Result := Sqrt(Sqr(A.X - B.X) + Sqr(A.Y - B.Y));
end;

{ TShape }

constructor TShape.Create(const AName: String);
begin
  inherited Create;
  FName := AName;
end;

{ TCircle }

constructor TCircle.Create(const AName: String; ARadius: Double);
begin
  inherited Create(AName);
  FRadius := ARadius;
end;

function TCircle.GetArea: Double;
begin
  Result := Pi * Sqr(FRadius);
end;

initialization
  DefaultLogger := nil;

finalization
  Logger := nil;

end.
