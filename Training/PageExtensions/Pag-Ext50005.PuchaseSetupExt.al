pageextension 50005 PuchaseSetupExt extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Vendor Nos.")
        {
            field("Consultant No. Series"; Rec."Consultant No. Series")
            {
                ApplicationArea = all;
            }
        }
    }
}
