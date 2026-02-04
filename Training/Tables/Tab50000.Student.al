table 50000 Student
{
    Caption = 'Student';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[10])
        {
            Caption = 'Student Code';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Student Name';
        }
        field(3; "Student Type"; Enum StudentType)
        {
            Caption = 'Student Type';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key("Name"; Name)
        {
        }

    }

    trigger OnInsert()
    var
        Noseries: Codeunit "No. Series";
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        //Auto Numbering   
        SalesSetup.Get();
        SalesSetup.TestField("Student No. Series");
        Rec."No." := Noseries.GetNextNo(SalesSetup."Student No. Series");
    end;
}
