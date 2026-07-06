pageextension 50220 "Blanket Sales Order Ext" extends "Blanket Sales Order"
{
    layout
    {
        addafter("SQ No.")
        {
            field("PO Date Receive"; Rec."PO Date Receive")
            {
                caption = 'PO DATE RECEIVE';
                ApplicationArea = All;
            }
            field("Deadline Delivery Year"; Rec."Deadline Delivery Year")
            {
                caption = 'DEADLINE DELIVERY (YEAR)';
                ApplicationArea = All;
            }
            field("Deadline Delivery Month"; Rec."Deadline Delivery Month")
            {
                caption = 'DEADLINE DELIVERY (MONTH)';
                ApplicationArea = All;
            }
            field("Deadline Delivery Date"; Rec."Deadline Delivery Date")
            {
                caption = 'DEADLINE DELIVERY (DATE)';
                ApplicationArea = All;
            }
            field("TENDER"; Rec.TENDER)
            {
                caption = 'TENDER';
                ApplicationArea = All;
            }
            field("Shipping Billing Address"; Rec."Shipping Billing Address")
            {
                caption = 'SHIPPING & BILLING ADDRESS';
                ApplicationArea = All;
                multiline = true;
            }

        }
    }
}