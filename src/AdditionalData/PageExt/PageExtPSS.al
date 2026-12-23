pageextension 50208 "Additional data PSS" extends "Posted Sales Shipment"
{
    layout
    {
        addafter(General)
        {
            group("Additional Data")
            {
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
    actions
    {
        modify(PrintSJHFI)
        {
            visible = false;
        }
        modify(PrintSJHFI_Promoted)
        {
            visible = false;
        }
    }
}