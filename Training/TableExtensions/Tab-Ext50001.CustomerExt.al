tableextension 50001 CustomerExt extends Customer
{
    fields
    {
        field(50000; "Customer Rate"; Decimal)
        {
            Caption = 'Customer Rate';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Customer Rate" < 0 then
                    Error('Incorrect Value');
            end;

        }
    }
}
