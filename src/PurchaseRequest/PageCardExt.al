pageextension 50216 "Purchase Requisition Ext" extends "Purchase Requisition"
{
    layout
    {
        addafter(General)
        {
            group("Service Order")
            {
                field("Warehouse Loading"; Rec."Warehouse Loading") { ApplicationArea = All; }
                field("Delivery Address"; Rec."Delivery Address") { ApplicationArea = All; }
            }
        }
    }
    actions
    {
        addafter(PrintPR)
        {
            action(PrintPRIT)
            {
                Caption = 'Print - Service Order';
                ApplicationArea = All;
                Image = Print;

                trigger OnAction()
                var
                    ReportLayoutSelection: Record "Report Layout Selection";
                    PRHeader: Record "Purchase Requisition Header";
                begin
                    PRHeader.SetRange("No.", Rec."No.");
                    PRHeader.FindFirst();
                    ReportLayoutSelection.SetTempLayoutSelectedName('PR - Service Order');
                    Report.Run(50016, true, true, PRHeader);
                    ReportLayoutSelection.SetTempLayoutSelected('');
                end;
            }
        }
        addafter(PrintPR_Promoted)
        {
            actionref(PrintPRIT_Promoted; PrintPRIT)
            {
            }
        }
    }
}