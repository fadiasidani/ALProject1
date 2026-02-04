page 50002 "Consultant List"
{
    ApplicationArea = All;
    Caption = 'Consultant List';
    PageType = List;
    SourceTable = Consultant;
    UsageCategory = Lists;
    CardPageId = "Consultant Card";
    ModifyAllowed = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Consultant Name"; Rec."Consultant Name")
                {
                    ToolTip = 'Specifies the value of the Consultant Name field.', Comment = '%';
                }
                field("Consultant No."; Rec."Consultant No.")
                {
                    ToolTip = 'Specifies the value of the Consultant Number field.', Comment = '%';
                }
            }
        }
    }
}
