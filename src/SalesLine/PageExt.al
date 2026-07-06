pageextension 50226 "Sales Lines Ext" extends "Sales Lines"
{
    layout
    {
        addafter("Document No.")
        {
            field("Blanket Order No."; Rec."Blanket Order No.")
            {
                ApplicationArea = All;
            }
            field(ParentCustomerCode; Rec.ParentCustomerCode)
            {
                ApplicationArea = All;
            }
            field(ParentCustomerName; Rec.ParentCustomerName)
            {
                ApplicationArea = All;
            }
            field("External Document No."; Rec."External Document No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(Quantity)
        {
            field("Quantity BSO"; Rec."Quantity BSO")
            {
                ApplicationArea = All;
            }
            field("PACKAGING CATEGORY"; Rec."PACKAGING CATEGORY")
            {
                ApplicationArea = All;
            }

        }
    }
}