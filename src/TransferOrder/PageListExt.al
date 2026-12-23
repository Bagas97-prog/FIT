pageextension 50232 "Transfer Orders Ext" extends "Transfer Orders"
{
    layout
    {
        addafter(status)
        {
            field("SO No"; Rec."SO No")
            {
                ApplicationArea = All;
            }
        }
    }
}