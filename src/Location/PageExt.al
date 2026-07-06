pageextension 50222 "Location Card Ext" extends "Location Card"
{
    layout
    {
        addafter("Bin Policies")
        {
            part(LocationAddress; "Location Address Part")
            {
                ApplicationArea = All;
                SubPageLink = "Location Code" = field("Code");
            }
        }
    }
}