// Grammar fixture: FPC PasCocoa (Objective-C interop) declarations.
// Covers: objcclass / objcprotocol / objccategory with `external name`,
// required/optional sections, and protocol inheritance.
// COMPILATION: requires macOS with FPC built with Objective-C/PasCocoa
// support (-gia / objc bridge). NOT compilable with stock FPC 3.2.2 on
// non-Apple targets. Grammar coverage for this file is validated in the
// tree-sitter-pascal repository (corpus tests), not here.
unit pascocoa_demo;

{$mode objfpc}
{$modeswitch objc1}

interface

type
  NSObject = objcclass external name 'NSObject'
  public
    procedure release; message 'release';
  end;

  NSString = objcclass(NSObject)
  public
    function length: Integer; message 'length';
  end;

  NSCalculatorDelegate = objcprotocol external name 'NSCalculatorDelegate'
    required
      procedure calculatorDidCompute(calc: Pointer; value: Double); message 'calculator:didCompute:';
    optional
      function calculatorName: NSString; message 'calculatorName';
  end;

  NSCalculator = objccategory(NSObject)
  public
    function add(A, B: Double): Double; message 'add::';
  end;

implementation

end.
