table 50002 "Vendor Rating"
{
    Caption = 'Vendor Rating';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Rating Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Rating Description';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
