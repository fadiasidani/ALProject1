tableextension 50000 VendorExt extends vendor
{
    fields
    {
        field(50000; "Vendor Rate"; Decimal)
        {
            Caption = 'Vendor Rate';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Vendor Rate" < 0 then
                    ERROR('incorrect value');
            end;
        }
    }
}
