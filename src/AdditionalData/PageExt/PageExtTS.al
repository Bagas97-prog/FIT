pageextension 50202 "Additional data TS" extends "Posted Transfer Shipment"
{
    layout
    {
        addafter(General)
        {
            group("Additional Data")
            {
                Editable = false;
                // field("Customer Code"; Rec."Customer No.") { ApplicationArea = All; Editable = false; }
                // field("Customer Name"; Rec."Customer Name.") { ApplicationArea = All; Editable = false; }
                field("Customer Address"; Rec."Customer Address") { ApplicationArea = All; }
                field("Customer Address 2"; Rec."Customer Address 2") { ApplicationArea = All; }
                field("No Kendaraan"; Rec."No Kendaraan") { ApplicationArea = All; }
                // field("Jenis Kendaraan"; Rec."Vehicle Type") { ApplicationArea = All; }
                field("Container No."; Rec."Container No.") { ApplicationArea = All; }
                field("Seal No."; Rec."Seal No.") { ApplicationArea = All; }
                field(Driver; Rec.Driver) { ApplicationArea = All; }
                field("Memo No."; Rec."Memo No.") { ApplicationArea = All; }
                field("BL No."; Rec."BL No.") { ApplicationArea = All; }
                // field(Expedition; Rec.Expeditions) { ApplicationArea = All; }
                field("SPPB No"; Rec."SPPB No")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addafter("&Print")
        {
            action(BPrint)
            {
                Caption = 'Print';
                ApplicationArea = All;
                Image = Print;
                trigger OnAction()
                var
                    TS: Record "Transfer Shipment Header";
                begin
                    TS.SetRange("No.", Rec."No.");
                    TS.FindFirst();
                    Report.Run(50200, true, true, TS);
                    if Rec."Customer No." = 'CHO-000036' then begin
                        Report.Run(50203, true, true, TS);
                    end
                    else begin
                        Report.Run(50200, true, true, TS);
                    end;
                end;
            }
            action("Update Additional Data")
            {
                Caption = 'Update Additional Data';
                ApplicationArea = All;
                Image = UpdateDescription;
                trigger OnAction()
                var
                    TransOr: Record "Transfer Header";
                begin
                    TransOr.Reset();
                    TransOr.SetRange("No.", rec."Transfer Order No.");
                    TransOr.FindFirst();
                    rec."Customer No." := TransOr."Customer No.";
                    rec."Customer Name." := TransOr."Customer Name.";
                    rec."Customer Address" := TransOr."Customer Address";
                    rec."Customer Address 2" := TransOr."Customer Address 2";
                    rec."No Kendaraan" := TransOr."No Kendaraan";
                    rec."Vehicle Type" := TransOr."Vehicle Type";
                    rec."Container No." := TransOr."Container No.";
                    rec."Seal No." := TransOr."Seal No.";
                    rec.Driver := TransOr."Seal No.";
                    rec."Memo No." := TransOr."Memo No.";
                    rec."BL No." := TransOr."BL No.";
                    rec.Expeditions := TransOr.Expeditions;
                    rec.Modify();
                    Message('Trasfer Shipment has been updated');
                end;
            }
        }
        addafter("&Print_Promoted")
        {
            actionref(PrintB; BPrint) { }
            actionref(UpdateData; "Update Additional Data") { }
        }
        modify("&Print_Promoted")
        {
            Visible = false;
        }
    }
}