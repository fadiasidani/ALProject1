page 50000 StudentList
{
    ApplicationArea = All;
    Caption = 'StudentList';
    PageType = List;
    SourceTable = Student;
    UsageCategory = Lists;
    CardPageId = StudentCard;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the Student Code field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Student Name field.', Comment = '%';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field("Student Type"; Rec."Student Type")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Update Student")
            {
                //RunObject = Codeunit UpdateStudent;
                Promoted = true;
                Caption = 'Update';
                trigger OnAction()
                var
                    UpdateStudent: Codeunit UpdateStudent;
                begin
                    UpdateStudent.UpdateStudentLineNo();
                end;
            }
            action("StudentType")
            {
                //RunObject = Codeunit UpdateStudent;
                Promoted = true;
                Caption = 'Update Type';
                trigger OnAction()
                var
                    UpdateStudent: Codeunit UpdateStudent;
                begin
                    UpdateStudent.UpdateStudentType();
                end;
            }
            action("Update 1 Student")
            {
                Promoted = true;
                PromotedIsBig = true;
                Caption = 'Update 1 Student';
                trigger OnAction()
                var
                    UpdateStudent: Codeunit UpdateStudent;
                begin
                    UpdateStudent.UpdateOneStudentType(Rec."No.");
                end;
            }
            action("Update Student name")
            {
                Promoted = true;
                PromotedIsBig = true;
                Caption = 'Update Student Name';
                trigger OnAction()
                var
                    UpdateStudent: Codeunit UpdateStudent;
                begin
                    UpdateStudent.UpdatEmptyStudentName();
                end;
            }
            action("Counter")
            {
                Promoted = true;
                PromotedIsBig = true;
                Caption = 'Counter';
                trigger OnAction()
                var
                    UpdateStudent: Codeunit UpdateStudent;
                    studenttypeenum: Enum StudentType;
                    vartext: Text;
                begin
                    Message('student type %1 is %2', FORMAT(rec."Student Type"), Format(UpdateStudent.CountStudentType(rec."Student Type")));
                end;
            }
        }
    }
}
