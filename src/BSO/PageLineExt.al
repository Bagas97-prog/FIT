pageextension 50231 "BSO Subform Ext" extends "Blanket Sales Order Subform"
{
    layout
    {
        addafter(Quantity)
        {
            field(QuantitySO; QuantitySO)
            {
                Caption = 'Quantity SO';
                Editable = false;
                ApplicationArea = All;
            }
            field("PO Date Received"; Rec."PO Date Received")
            {
                ApplicationArea = All;
                visible = false;
            }
            field("Deadline Delivery Date Start"; Rec."Deadline Delivery Date Start")
            {
                ApplicationArea = All;
                visible = false;
            }
            field("Deadline Delivery Date End"; Rec."Deadline Delivery Date End")
            {
                ApplicationArea = All;
                visible = false;
            }
        }
    }
    var
        SOLine: Record "Sales Line";
        QuantitySO: Decimal;

    trigger OnAfterGetRecord()
    begin
        SOLine.Reset();
        SOLine.SetRange("Blanket Order No.", Rec."Document No.");
        SOLine.SetRange("Blanket Order Line No.", Rec."Line No.");
        SOLine.CalcSums(Quantity);
        QuantitySO := SOLine.Quantity;
    end;
}