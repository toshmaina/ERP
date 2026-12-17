codeunit 50101 "Calculator Service"
{
    procedure CalculateSum(a: Integer; b: Integer): Integer
    begin
        exit(a + b);
    end;

    procedure CalculateDifference(a: Integer; b: Integer): Integer
    begin
        exit(a - b);
    end;

    procedure CalculateProduct(a: Integer; b: Integer): Integer
    begin
        exit(a * b);
    end;

    procedure CalculateQuotient(a: Integer; b: Integer): Decimal
    begin
        if b = 0 then
            Error('Division by zero is not allowed.');
        exit(a / b);
    end;

    procedure CalculatePower(base: Decimal; exponent: Decimal): Decimal
    begin
        exit(POWER(base, exponent));
    end;

    procedure CalculateModulus(a: Integer; b: Integer): Integer
    begin
        if b = 0 then
            Error('Modulus by zero is not allowed.');
        exit(a MOD b);
    end;

}
