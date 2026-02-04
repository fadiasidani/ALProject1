codeunit 50001 UpdateStudent
{
    trigger OnRun()
    begin

    end;

    procedure UpdateStudentLineNo()
    var
        Student: Record Student;
        LineNumber: Integer;
    begin
        LineNumber := 0;
        if Student.FindSet() then
            repeat
                LineNumber := LineNumber + 1;
                Student."Line No." := LineNumber;
                Student.Modify();
            until Student.Next() = 0;
        Message('Line No. Updated');
    end;

    procedure UpdateStudentType()
    var
        Student: Record Student;

    begin

        if Student.FindSet() then
            repeat
                Student."Student Type" := Student."Student Type"::Training;
                Student.Modify();
            until Student.Next() = 0;
        Message('Type Updated');
    end;

    procedure UpdateOneStudentType(StudentCode: Code[10])
    var
        Student: Record Student;
    begin
        //
        //Student.SetRange("No.",StudentCode);
        //if Student.findfirst then
        //
        if Student.Get(StudentCode) then begin
            Student."Student Type" := Student."Student Type"::Guest;
            Student.Modify();
        end;
    end;

    procedure UpdatEmptyStudentName()
    var
        Student: Record Student;
    begin
        //
        Student.SetFilter("Line No.", '%1..%2', 5, 7);
        //Student.SetRange("Student Type", Student."Student Type"::Guest);
        // Student.SetRange(Name, '');
        if Student.findset then
            repeat

                student.Name := 'updated line No.';
                Student.Modify();
            until student.next = 0;

    end;

    procedure CountStudentType(studentType: Enum StudentType) Stdtypecount: Integer;
    var
        Student: Record Student;
    begin
        Student.SetRange("Student Type", studentType);
        Stdtypecount := student.count;
        exit(Stdtypecount);
    end;


}
