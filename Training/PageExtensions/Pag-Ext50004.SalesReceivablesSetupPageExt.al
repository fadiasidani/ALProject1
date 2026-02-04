pageextension 50004 SalesReceivablesSetupPageExt extends "Sales & Receivables Setup"
{
    layout
    {
        addafter("Customer Nos.")
        {
            field("Student No. Series"; Rec."Student No. Series")
            {
                ApplicationArea = All;
            }
        }
    }
}
