table 50001 Consultant
{
    Caption = 'Consultant';
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Consultant No."; Code[20])
        {
            Caption = 'Consultant Number';
        }

        field(2; "Consultant Name"; Text[100])
        {
            Caption = 'Consultant Name';
        }
    }
    keys
    {
        key(PK; "Consultant No.")
        {
            Clustered = true;
        }

    }

    trigger OnInsert()
    var
        purchasesetup: Record "Purchases & Payables Setup";
        noseries: Codeunit "No. Series";

    begin
        purchasesetup.get();
        purchasesetup.TestField("Consultant No. Series");
        rec."Consultant No." := noseries.GetNextNo(purchasesetup."Consultant No. Series");
    end;
}
