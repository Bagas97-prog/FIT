pageextension 50228 "Sales Invoice Header Ext" extends "Sales Invoice"
{
    actions
    {
        modify(Post)
        {
            trigger OnAfterAction()
            var
                PSIHeader: Record "Sales Invoice Header";
                PSILine: Record "Sales Invoice Line";
                SIHeader: Record "Sales Header";
                SILine: Record "Sales Line";
            begin

            end;
        }
    }
}