pageextension 50003 CustomerCardExt extends "Customer Card"
{
    layout
    {
        addafter("No.")
        {
            field("Customer Rate"; Rec."Customer Rate")
            {
                ApplicationArea = all;
            }
        }
    }
}
