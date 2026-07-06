pageextension 50203 "Additional data TO Line" extends "Transfer Order Subform"
{
    layout
    {
        addafter("Qty. to Ship")
        {
            field("Quantity Per Bag"; Rec."Quantity Per Bag")
            {
                Caption = 'Qty. per Bag';
                ApplicationArea = All;
            }
        }
        addafter(Description)
        {
            field("No SO"; Rec."No SO")
            {
                Caption = 'No SO';
                ApplicationArea = All;
            }
            field("No PO"; Rec."No PO")
            {
                Caption = 'No PO';
                ApplicationArea = All;
            }
            field("TOP"; Rec."TOP")
            {
                Caption = 'TOP';
                ApplicationArea = All;
            }
        }
        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                PTSL: Record "Transfer Shipment Line";
                POSTEDSO: Decimal;
                SOL: Record "Sales Line";
            begin
                PTSL.SetRange("No SO", rec."No SO");
                PTSL.SetRange("Item No.", rec."Item No.");
                if PTSL.FindSet() then begin
                    repeat
                        POSTEDSO := POSTEDSO + PTSL.Quantity;
                    until PTSL.Next = 0;
                    POSTEDSO := POSTEDSO + rec.Quantity;
                end
                else begin
                    POSTEDSO := rec.Quantity;
                end;
                SOL.SetRange("Document No.", rec."No SO");
                SOL.SetRange("No.", rec."Item No.");
                if SOL.FindFirst() then begin
                    if SOL.Quantity < POSTEDSO then begin
                        Message('Sorry the transfer quantity you want to send exceeds the sales order quantity.');
                    end;
                end;
            end;
        }
    }
}