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
}