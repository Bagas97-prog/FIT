pageextension 50217 "Posted Sales Invoice Ext IT" extends "Posted Sales Invoice"
{
    layout
    {
        addafter("External Document No.")
        {
            // field("Surat jalan FIT"; Rec."Surat jalan FIT")
            // {
            //     ApplicationArea = All;
            // }
        }
    }
    actions
    {
        addafter("Print Debit Note_Promoted")
        {
            group("Print - IT")
            {
                Caption = 'MBA DIANA PRINT';
                Image = Print;

                actionref("Print - PLT Ref"; "Print - PLT") { }
                actionref("Print - FM Ref"; "Print - FM") { }
                actionref("Print - DPI Ref"; "Print - DPI") { }
            }
        }
        addafter("Print Debit Note")
        {
            action("Print - PLT")
            {
                Caption = 'Print - PLT';
                Image = PrintForm;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    PrintWithLayout('Print - PLT');
                end;
            }
            action("Print - FM")
            {
                Caption = 'Print - FM';
                Image = PrintForm;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    PrintWithLayout('Print - FM');
                end;
            }
            action("Print - DPI")
            {
                Caption = 'Print - DPI';
                Image = PrintForm;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    PrintWithLayout('Print - DPI');
                end;
            }
        }
    }
    local procedure PrintWithLayout(LayoutName: Text[250])
    var
        SalesInvHeader: Record "Sales Invoice Header";
        ReportLayoutList: Record "Report Layout List";
        DesignTimeReportSelection: Codeunit "Design-time Report Selection";
        ReportId: Integer;
        LayoutNotFoundErr: Label 'Layout %1 was not found for report %2.', Comment = '%1 = layout name, %2 = report ID';
    begin
        ReportId := 50207;
        ReportLayoutList.SetRange("Report ID", ReportId);
        ReportLayoutList.SetRange(Name, LayoutName);
        if ReportLayoutList.IsEmpty() then
            Error(LayoutNotFoundErr, LayoutName, ReportId);

        SalesInvHeader := Rec;
        SalesInvHeader.SetRecFilter();

        DesignTimeReportSelection.ClearLayoutSelection();
        DesignTimeReportSelection.SetSelectedLayout(LayoutName);
        Report.RunModal(ReportId, true, false, SalesInvHeader);
        DesignTimeReportSelection.ClearLayoutSelection();
    end;
}