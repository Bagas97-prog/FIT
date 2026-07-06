pageextension 50207 "Additional data PWS" extends "Posted Whse. Shipment"
{
    layout
    {
        addafter(General)
        {
            group("Additional Data")
            {
                Editable = false;
                field("Customer Code"; Rec."Customer No.") { ApplicationArea = All; Editable = false; }
                field("Customer Name"; Rec."Customer Name.") { ApplicationArea = All; Editable = false; }
                field("Customer Address"; Rec."Customer Address") { ApplicationArea = All; }
                field("Customer Address 2"; Rec."Customer Address 2") { ApplicationArea = All; }
                field("No Kendaraan"; Rec."No Kendaraan") { ApplicationArea = All; }
                field("Jenis Kendaraan"; Rec."Vehicle Type") { ApplicationArea = All; }
                field("Container No."; Rec."Container No.") { ApplicationArea = All; }
                field("Seal No."; Rec."Seal No.") { ApplicationArea = All; }
                field(Driver; Rec.Driver) { ApplicationArea = All; }
                field("Memo No."; Rec."Memo No.") { ApplicationArea = All; }
                field("BL No."; Rec."BL No.") { ApplicationArea = All; }
                field(Expedition; Rec.Expeditions) { ApplicationArea = All; }
                field("SO BST"; Rec."SO BST")
                {
                    ApplicationArea = All;
                }
                field("SPPB No"; Rec."SPPB No")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}