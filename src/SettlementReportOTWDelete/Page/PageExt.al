pageextension 50212 "Ext CusLeEnt" extends "Customer Ledger Entries"
{
    actions
    {
        addafter("Create Finance Charge Memo")
        {
            action("Settlement Report Update")
            {
                Caption = 'Settlement Report Update Manual';
                ApplicationArea = All;
                Image = Report;
                trigger OnAction()
                var
                    CI: Codeunit "Settlement Format";
                begin
                    CI.Run();
                end;
            }
        }
        addafter("Create Finance Charge Memo_Promoted")
        {
            actionref("Settlement Report Update Manual"; "Settlement Report Update") { }
        }
    }
}