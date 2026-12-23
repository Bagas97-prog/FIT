tableextension 50210 "Additional data WSL" extends "Warehouse Shipment Line"
{
    fields
    {
        field(50200; "Quantity Per Bag"; Decimal)
        {
            Caption = 'Quantity Per Bag';
            DataClassification = ToBeClassified;
        }
        field(50201; "No SO"; Code[20])
        {
            Caption = 'No SO';
            DataClassification = ToBeClassified;
        }
        field(50202; "No PO"; Text[200])
        {
            Caption = 'No PO';
            DataClassification = ToBeClassified;
        }
        field(50203; "No SO Line"; integer)
        {
            DataClassification = ToBeClassified;
        }
        modify("Qty. to Ship")
        {
            trigger OnAfterValidate()
            var
                IUOM: Record "Item Unit of Measure";
            begin
                IUOM.SetRange("Item No.", Rec."Item No.");
                IUOM.SetRange(Code, 'BAG');
                if IUOM.FindFirst then begin
                    "Quantity Per Bag" := "Qty. to Ship" / IUOM."Qty. per Unit of Measure";
                end;
            end;
        }
    }
}