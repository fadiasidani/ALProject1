pageextension 50000 VendorListExt extends "Vendor List"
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
    actions
    {
        addafter(ApplyTemplate)
        {
            action("Export Vendor")
            {
                RunObject = xmlport ImportVendor;
                Promoted = true;
                Image = Export;
                //RunPageLink = "No." = field("No.");
            }
        }
    }
}
