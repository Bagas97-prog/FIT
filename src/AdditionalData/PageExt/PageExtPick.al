pageextension 50206 "PICK warehouse" extends "Warehouse Pick"
{
    layout
    {
        addafter("Assignment Date")
        {
            field("SPPB No"; Rec."SPPB No")
            {
                ApplicationArea = All;
            }
        }
        addafter(General)
        {
            part(SPPB; "SPPB Line Part")
            {
                ApplicationArea = Warehouse;
                Editable = false;
                Enabled = false;
                SubPageLink = "No." = field("SPPB No");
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
                    PICK: Record "Warehouse Activity Header";
                begin
                    PICK.SetRange("No.", Rec."No.");
                    PICK.FindFirst();
                    Report.Run(50201, true, true, PICK);
                end;
            }
        }
        addafter("&Print_Promoted")
        {
            actionref(PrintB; BPrint) { }
        }
        modify("RegisterPick")
        {
            trigger OnBeforeAction()
            var
                SPPBHeader: Record "SPPB Header";
                SPPBLines: Record "SPPB Lines";
                WSHeader: Record "Warehouse Shipment Header";
                WSLine: Record "Warehouse Shipment Line";
                PickLine: Record "Warehouse Activity Line";
                Fullfilled: Boolean;
            begin
                fullfilled := true;
                if Rec."SPPB No" = '' then Error('SPPB No cannot be empty!');
                SPPBLines.SetRange(SPPBLines."No.", Rec."SPPB No");
                if SPPBLines.FindSet() then begin
                    repeat
                        PickLine.Reset();
                        PickLine.SetRange("Action Type", Rec.Type);
                        PickLine.SetRange("No.", Rec."No.");
                        PickLine.SetRange(Breakbulk, Rec."Breakbulk Filter");
                        PickLine.SetRange("Action Type", Enum::"Warehouse Action Type"::Take);
                        PickLine.SetRange("Whse. Document No.", SPPBLines."WS No");
                        PickLine.SetRange("Whse. Document Line No.", SPPBLines."WS Line No");
                        PickLine.CalcSums("Qty. to Handle (Base)");
                        if PickLine."Qty. to Handle (Base)" > SPPBLines.Quantity then
                            Error('Cannot register pick more than the available quantity in SPPB No %1 item %2', Rec."SPPB No", SPPBLines."Item No.");
                        if PickLine."Qty. to Handle (Base)" <> SPPBLines.Quantity then
                            fullfilled := false;
                        SPPBLines."Quantity Pick" := PickLine."Qty. to Handle (Base)";
                        SPPBLines.Modify();
                    until SPPBLines.Next() = 0;
                    SPPBheader.get(Rec."SPPB No");
                    SPPBHeader."Already Picked" := true;
                    SPPBHeader."Fullfilled" := fullfilled;
                    SPPBHeader.Modify();
                end;
            end;

            trigger OnAfterAction()
            var
                RegWhsePick: record "Registered Whse. Activity Hdr.";
                GeneralCodeunitIT: Codeunit "General Codeunit IT";
            begin
                RegWhsePick.SetRange("Whse. Activity No.", Rec."No.");
                if RegWhsePick.FindFirst() then begin
                    // message('Registered Pick No: %1, sppb: %2', RegWhsePick."No.", Rec."SPPB No");
                    GeneralCodeunitIT.RegisterPickUpdate(RegWhsePick."No.", Rec."SPPB No");
                end;
            end;
        }
    }
}