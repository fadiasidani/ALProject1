page 50003 "Consultant Card"
{
    ApplicationArea = All;
    Caption = 'Consultant Card';
    PageType = Card;
    SourceTable = Consultant;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Consultant No."; Rec."Consultant No.")
                {
                    ToolTip = 'Specifies the value of the Consultant Number field.', Comment = '%';
                }
                field("Consultant Name"; Rec."Consultant Name")
                {
                    ToolTip = 'Specifies the value of the Consultant Name field.', Comment = '%';
                }
            }
        }
    }
}
