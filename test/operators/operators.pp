{$mode objfpc}{$H+}
//  Grammar fixture: operator overloads (FPC objfpc mode).
//   Covers: `operator` declarations with typed args and result, implicit
//   conversions, use of overloaded + - * = <>.
//   Compiles with: fpc -B -FU. operators.pp 
unit operators;

interface

type
  TVector = record
    X, Y: Double;
  end;

operator + (const A, B: TVector): TVector;
operator - (const A, B: TVector): TVector;
operator * (const A: TVector; S: Double): TVector;
operator = (const A, B: TVector): Boolean;
operator <> (const A, B: TVector): Boolean;

implementation

operator + (const A, B: TVector): TVector;
begin
  Result.X := A.X + B.X;
  Result.Y := A.Y + B.Y;
end;

operator - (const A, B: TVector): TVector;
begin
  Result.X := A.X - B.X;
  Result.Y := A.Y - B.Y;
end;

operator * (const A: TVector; S: Double): TVector;
begin
  Result.X := A.X * S;
  Result.Y := A.Y * S;
end;

operator = (const A, B: TVector): Boolean;
begin
  Result := (A.X = B.X) and (A.Y = B.Y);
end;

operator <> (const A, B: TVector): Boolean;
begin
  Result := not (A = B);
end;

end.
