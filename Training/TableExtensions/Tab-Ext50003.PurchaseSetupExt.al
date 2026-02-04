tableextension 50003 PurchaseSetupExt extends "Purchases & Payables Setup"
{
    fields
    {
        field(50000; "Consultant No. Series"; Code[20])
        {
            Caption = '';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }
}
