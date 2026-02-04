tableextension 50002 SalesReceivablesSetupExt extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Student No. Series"; Code[20])
        {
            Caption = 'Student No. Series';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }
}
