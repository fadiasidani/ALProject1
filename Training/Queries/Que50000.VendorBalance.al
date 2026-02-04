query 50000 VendorBalance
{
    Caption = 'VendorBalance';
    QueryType = Normal;

    elements
    {
        dataitem(Vendor; Vendor)
        {
            column(No; "No.")
            {
            }
            column(Name; Name)
            {
            }
            dataitem(Vendor_Ledger_Entry; "Vendor Ledger Entry")
            {
                DataItemLink = "Vendor No." = Vendor."No.";
                column(Amount; Amount)
                {
                    Method = Sum;
                }
            }
        }

    }

    trigger OnBeforeOpen()
    begin

    end;
}
