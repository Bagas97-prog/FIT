pageextension 50215 "Item Extension" extends "Item Card"
{
    layout
    {
        addafter("Description 2")
        {
            field("Min Stock"; rec."Min Stock")
            {
                ApplicationArea = All;
            }

        }
        modify("DGS Tax Line Type")
        {
            ShowMandatory = true;
        }
        modify("DGS Tax Line Code")
        {
            ShowMandatory = true;
        }
    }
}