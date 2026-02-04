pageextension 50002 CustomerListExt extends "Customer List"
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
    actions
    {
        addafter(ApplyTemplate)
        {
            action(ExportToXML)
            {
                RunObject = xmlport CustomerExport;
                image = Export;
            }
            action(ImportToXML)
            {
                RunObject = xmlport CustomerImport;
                image = Import;
            }

        }
    }
}
