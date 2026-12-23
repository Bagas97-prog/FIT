pageextension 50230 "Shipment_Not_Invoice Ext" extends Shipment_Not_Invoice
{
    layout
    {
        addafter("External Document No.")
        {

            field(NoPOL; NoPOL)
            {
                Caption = 'No Polisi';
                ApplicationArea = All;
            }
            field(TOP; TOP)
            {
                Caption = 'Payment Terms';
                ApplicationArea = All;
            }
            field(POCust; POCust)
            {
                Caption = 'PO Customer';
                ApplicationArea = All;
            }
        }
    }
    var
        NoPOL: Text[10];
        TOP: Code[10];
        POCust: Code[35];
        SO: Record "Sales Header";

    trigger OnAfterGetRecord()
    begin
        NoPOL := '';
        TOP := '';
        POCust := '';
        if SO.Get(SO."Document Type"::Order, Rec."Order No.") then begin
            NoPOL := SO."No Kendaraan";
            TOP := SO."Payment Terms Code";
            POCust := SO."No. PO Customer";
        end;
    end;
}