query 50001 CustomerBalance
{
    Caption = 'CustomerBalance';
    QueryType = Normal;

    elements
    {
        dataitem(Customer; Customer)
        {
            column(No; "No.")
            {
            }
            column(Name; Name)
            {
            }
            dataitem(Cust__Ledger_Entry; "Cust. Ledger Entry")
            {
                DataItemLink = "Customer No." = Customer."No.";
                column(Amount; Amount)
                {
                    method = Sum;
                }
            }
        }

    }

    trigger OnBeforeOpen()
    begin

    end;
}
