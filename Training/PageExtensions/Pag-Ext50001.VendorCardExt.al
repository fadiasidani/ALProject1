pageextension 50001 "VendorCardExt " extends "Vendor Card"
{
    layout
    {
        addafter("No.")
        {
            field("Vendor Rate"; Rec."Vendor Rate")
            {
                ApplicationArea = All;
            }
        }
    }
}
