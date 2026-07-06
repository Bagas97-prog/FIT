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
    // actions
    // {
    //     addafter("Print Debit Note")
    //     {
    //         action("Add SJ FIT")
    //         {
    //             ApplicationArea = All;
    //             Image = Add;
    //             trigger OnAction()
    //             var
    //                 Req: Page "Request Add Sales Invoice";
    //                 PSICU: Codeunit "Posted Sales Invoice CU";
    //             begin
    //                 if Req.RunModal() = Action::OK then begin
    //                     PSICU.AddSuratJalatFIT(Rec."No.", Req.GetSJFIT())
    //                 end;
    //             end;
    //         }
    //     }
    //     addafter("Print Debit Note_Promoted")
    //     {
    //         actionref("Add SJ FIT Promoted"; "Add SJ FIT") { }
    //     }
    // }
}