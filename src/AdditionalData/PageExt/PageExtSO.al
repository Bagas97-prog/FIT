pageextension 50205 "Additional data SO" extends "Sales Order"
{
    layout
    {
        addafter(status)
        {
            field("PO Date Receive"; Rec."PO Date Receive")
            {
                Caption = 'PO Date Received';
                ApplicationArea = All;
            }

            field("No RPO"; Rec."No RPO")
            {
                ApplicationArea = All;
            }
        }
        modify("Location Code")
        {
            trigger OnLookup(var Text: Text): Boolean
            var
                Location: Record Location;
            begin
                if Rec."Warehouse Area" <> '' then
                    Location.SetRange("Warehouse Area", Rec."Warehouse Area");

                if Page.RunModal(Page::"Location List", Location) = Action::LookupOK then begin
                    Text := Location.Code;
                    exit(true);
                end;

                exit(false);
            end;
        }
        addafter("Salesperson Code")
        {
            field(Transporter; Rec.Transporter)
            {
                ApplicationArea = All;
            }
            field("Warehouse Area"; Rec."Warehouse Area")
            {
                ApplicationArea = All;
            }
        }
        addafter(General)
        {
            group("Additional Data")
            {
                visible = false;
                field("No Kendaraan"; Rec."No Kendaraan") { ApplicationArea = All; }
                field("Jenis Kendaraan"; Rec."Vehicle Type") { ApplicationArea = All; }
                field("Container No."; Rec."Container No.") { ApplicationArea = All; }
                field("Seal No."; Rec."Seal No.") { ApplicationArea = All; }
                field(Driver; Rec.Driver) { ApplicationArea = All; }
                field("Memo No."; Rec."Memo No.") { ApplicationArea = All; }
                field("BL No."; Rec."BL No.") { ApplicationArea = All; }
                field(Expedition; Rec.Expeditions) { ApplicationArea = All; }
            }
        }
    }
}