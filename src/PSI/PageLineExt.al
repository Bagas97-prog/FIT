pageextension 50229 "PSI Subform Ext" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter("Disc. Lv. 2 (%)")
        {
            field("Discount Program"; Rec."Discount Program")
            {
                ApplicationArea = All;
            }
        }
    }
}