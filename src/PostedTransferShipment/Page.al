pageextension 50214 "Posted Transfer Shipment Ext" extends "Posted Transfer Shipments"
{
    layout
    {
        addafter("No.")
        {
            field("No Kendaraan"; Rec."No Kendaraan")
            {
                ApplicationArea = All;
            }
            field("Vehicle Type"; Rec."Vehicle Type")
            {
                Caption = 'Jenis Kendaraan';
                ApplicationArea = All;
            }
            field(Driver; Rec.Driver)
            {
                ApplicationArea = All;
            }
            field("Container No."; Rec."Container No.")
            {
                ApplicationArea = All;
            }
            field("Seal No."; Rec."Seal No.")
            {
                ApplicationArea = All;
            }
            field("Memo No."; Rec."Memo No.")
            {
                ApplicationArea = All;
            }
            field(Expedition; Rec.Expeditions)
            {
                ApplicationArea = All;
            }
            field("Customer No."; Rec."Customer No.")
            {
                ApplicationArea = All;
            }
            field("Customer Name"; Rec."Customer Name")
            {
                ApplicationArea = All;
            }
            field("Customer Address"; Rec."Customer Address")
            {
                ApplicationArea = All;
            }
            field("Customer Address 2"; Rec."Customer Address 2")
            {
                ApplicationArea = All;
            }
            field(GetSO; GetSO())
            {
                Caption = 'No. SO';
                ApplicationArea = All;
            }

        }
    }
    local procedure GetSO(): Text
    var
        PTSL: Record "Transfer Shipment Line";
    begin
        PTSL.Reset();
        PTSL.SetRange("Document No.", Rec."No.");
        PTSL.SetFilter("No SO", '<>%1', '');
        if PTSL.FindFirst() then
            exit(PTSL."No SO")
        else
            exit('');
    end;
}