pageextension 50211 "Additional data WSL" extends "Whse. Shipment Subform"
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
    }
    trigger OnDeleteRecord(): Boolean
    var
        SPPBHead: Record "SPPB Header";
    begin
        SPPBHead.Reset();
        SPPBHead.SetRange("WS No.", Rec."No.");
        SPPBHead.SetRange("Already Picked", false);
        if SPPBHead.FindFirst() then Error('You cannot delete the Shipment Line, because the document has one or more SPPB.');
        exit(true);
    end;
}