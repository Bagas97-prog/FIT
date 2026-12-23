pageextension 50238 "Dtl Pstd Sales Inv Lines Ext" extends "Detail Posted Sales Inv. Lines"
{
    layout
    {
        addafter("External Document No.")
        {
            field(ExtDocNoLine; ExtDocNoLine)
            {
                ApplicationArea = All;
                Caption = 'External Document No Line';
            }
        }

    }
    var
        ExtDocNoLine: Text[50];

    trigger OnAfterGetRecord()
    Var
        PSSL: Record "Sales Shipment Line";
        PSIL: Record "Sales Invoice Line";
    begin
        ExtDocNoLine := '';
        if PSIL.Get(Rec."Document No.", Rec."Line No.") then begin
            if PSSL.Get(PSIL."Shipment No.", PSIL."Shipment Line No.") then ExtDocNoLine := PSSL."PO No. BST";
        end;
    end;
}