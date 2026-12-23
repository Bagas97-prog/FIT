pageextension 50220 "Blanket Sales Order Ext" extends "Blanket Sales Order"
{
    layout
    {
        addbefore("External Document No.")
        {
            field("Warehouse Area"; Rec."Warehouse Area")
            {
                ApplicationArea = All;
                trigger OnValidate()
                var
                    Location: Record Location;
                    BSOLine: Record "Sales Line";
                begin
                    if Rec."Warehouse Area" <> '' then begin
                        Location.Reset();
                        Location.SetRange("Warehouse Area", Rec."Warehouse Area");
                        if Location.FindFirst() then begin
                            Rec.Validate("Location Code", Location.Code);
                            BSOLine.Reset();
                            BSOLine.SetRange("Document Type", Rec."Document Type");
                            BSOLine.SetRange("Document No.", Rec."No.");
                            if BSOLine.FindSet() then begin
                                repeat
                                    BSOLine.Validate("Location Code", Location.Code);
                                    BSOLine.Modify(true);
                                until BSOLine.Next() = 0;
                            end;
                        end;
                    end
                    else begin
                        Rec.Validate("Location Code", '');
                        BSOLine.Reset();
                        BSOLine.SetRange("Document Type", Rec."Document Type");
                        BSOLine.SetRange("Document No.", Rec."No.");
                        if BSOLine.FindSet() then begin
                            repeat
                                BSOLine.Validate("Location Code", '');
                                BSOLine.Modify(true);
                            until BSOLine.Next() = 0;
                        end;
                    end;
                end;
            }
        }
        addafter("SQ No.")
        {
            field("PO Date Receive"; Rec."PO Date Receive")
            {
                Caption = 'PO Date Received';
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
                visible = false;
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