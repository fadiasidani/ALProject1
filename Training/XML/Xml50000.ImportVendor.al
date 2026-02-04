xmlport 50000 ImportVendor
{
    Caption = 'ImportVendor';
    Direction = Import;

    schema
    {
        textelement(RootNodeName)
        {
            tableelement(Vendor; Vendor)
            {
                fieldelement(No; Vendor."No.")
                {
                }
                fieldelement(Name; Vendor.Name)
                {
                }
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
}
