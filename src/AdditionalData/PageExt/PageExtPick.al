pageextension 50206 "PICK warehouse" extends "Warehouse Pick"
{
    layout
    {
        addafter("Assignment Date")
        {
            field("SPPB No"; Rec."SPPB No")
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    AdjustLine();
                    AdjustLine2();
                end;
            }
        }
        addafter(General)
        {
            part(SPPB; "SPPB Line Part")
            {
                ApplicationArea = All;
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
            begin
                SPPBheader.get(Rec."SPPB No");
                if SPPBHeader."Already Picked" then
                    Error('SPPB No %1 has already been picked!', Rec."SPPB No");
            end;

            trigger OnAfterAction()
            var
                RegWhsePick: record "Registered Whse. Activity Hdr.";
                GeneralCodeunitIT: Codeunit "General Codeunit IT";
            begin
                RegWhsePick.SetRange("Whse. Activity No.", Rec."No.");
                if RegWhsePick.FindFirst() then begin
                    GeneralCodeunitIT.RegisterPickUpdate(RegWhsePick."No.", Rec."SPPB No");
                    GeneralCodeunitIT.ValidateSPPB(Rec);
                end;
            end;
        }
    }

    local procedure AdjustLine2()
    var
        WAL: Record "Warehouse Activity Line";
        SPPBLines: Record "SPPB Lines";
        LineNo: Integer;
        AType: Enum "Warehouse Action Type";
    begin
        LineNo := 0;
        AType := Enum::"Warehouse Action Type"::" ";
        WAL.Reset();
        WAL.SetRange("Activity Type", Rec.Type);
        WAL.SetRange("No.", Rec."No.");
        WAL.SetCurrentKey("Whse. Document Line No.", "Action Type");
        WAL.Ascending(true);
        if WAL.FindSet() then begin
            repeat
                SPPBLines.Reset();
                SPPBLines.SetRange("No.", Rec."SPPB No");
                SPPBLines.SetRange("WS No", WAL."Whse. Document No.");
                SPPBLines.SetRange("WS Line No", WAL."Whse. Document Line No.");
                if not SPPBLines.FindFirst() then begin
                    if (LineNo = WAL."Whse. Document Line No.") AND (AType = WAL."Action Type") then
                        WAL.Delete()
                    else begin
                        WAL.Validate(Quantity, 0);
                        WAL.Modify();
                        AType := WAL."Action Type";
                        LineNo := WAL."Whse. Document Line No.";
                    end;
                end;
            until WAL.Next() = 0;
        end;
    end;

    local procedure AdjustLine()
    var
        WAL: Record "Warehouse Activity Line";
        SPPBLines: Record "SPPB Lines";
        DoubleLineTake: Boolean;
        DoubleLinePlace: Boolean;
        CheckIsExist: Boolean;
    begin
        SPPBLines.Reset();
        SPPBLines.SetRange("No.", Rec."SPPB No");
        if SPPBLines.FindSet() then begin
            repeat
                DoubleLineTake := false;
                DoubleLinePlace := false;
                WAL.Reset();
                WAL.SetRange("Activity Type", Rec.Type);
                WAL.SetRange("No.", Rec."No.");
                WAL.SetRange("Whse. Document No.", SPPBLines."WS No");
                WAL.SetRange("Whse. Document Line No.", SPPBLines."WS Line No");
                if WAL.FindSet(true) then begin
                    repeat
                        if (WAL."Whse. Document No." = SPPBLines."WS No") AND (WAL."Whse. Document Line No." = SPPBLines."WS Line No") AND (WAL."Action Type" = WAL."Action Type"::Take) AND (DoubleLineTake = false) then begin
                            WAL.Validate(Quantity, SPPBLines.Quantity);
                            WAL.Modify();
                            DoubleLineTake := true;
                        end
                        else if (WAL."Whse. Document No." = SPPBLines."WS No") AND (WAL."Whse. Document Line No." = SPPBLines."WS Line No") AND (WAL."Action Type" = WAL."Action Type"::Place) AND (DoubleLinePlace = false) then begin
                            WAL.Validate(Quantity, SPPBLines.Quantity);
                            WAL.Modify();
                            DoubleLinePlace := true;
                        end
                        else
                            WAL.Delete();
                    until WAL.Next() = 0;
                end
            until SPPBLines.Next() = 0;
        end;
    end;

    // local procedure ValidateSPPB()
    // var
    //     SPPBHeader: Record "SPPB Header";
    //     SPPBLines: Record "SPPB Lines";
    //     WSHeader: Record "Warehouse Shipment Header";
    //     PickLine: Record "Warehouse Activity Line";
    //     RegPickHead: Record "Registered Whse. Activity Hdr.";
    //     RegPickLine: Record "Registered Whse. Activity Line";
    //     Fullfilled: Boolean;
    // begin
    //     fullfilled := true;
    //     if Rec."SPPB No" = '' then Error('SPPB No cannot be empty!');
    //     // SPPBLines.SetRange(SPPBLines."No.", Rec."SPPB No");
    //     // if SPPBLines.FindSet() then begin
    //     //     repeat
    //     // PickLine.Reset();
    //     // PickLine.SetRange("Action Type", Rec.Type);
    //     // PickLine.SetRange("No.", Rec."No.");
    //     // PickLine.SetRange(Breakbulk, Rec."Breakbulk Filter");
    //     // PickLine.SetRange("Action Type", Enum::"Warehouse Action Type"::Take);
    //     // PickLine.SetRange("Whse. Document No.", SPPBLines."WS No");
    //     // PickLine.SetRange("Whse. Document Line No.", SPPBLines."WS Line No");
    //     // PickLine.CalcSums("Qty. to Handle (Base)");
    //     // if PickLine."Qty. to Handle (Base)" > SPPBLines.Quantity then
    //     //     Error('Cannot register pick more than the available quantity in SPPB No %1 item %2', Rec."SPPB No", SPPBLines."Item No.");
    //     // if PickLine."Qty. to Handle (Base)" <> SPPBLines.Quantity then
    //     //     fullfilled := false;
    //     // SPPBLines."Quantity Pick" := PickLine."Qty. to Handle (Base)";
    //     // SPPBLines.Modify();
    //     //     until SPPBLines.Next() = 0;
    //     // end;
    //     RegPickHead.SetRange(Type, Rec.Type);
    //     RegPickHead.SetRange("Location Code", Rec."Location Code");
    //     RegPickHead.SetRange("Whse. Activity No.", Rec."No.");
    //     if RegPickHead.FindFirst() then begin
    //         RegPickHead."SPPB No" := Rec."SPPB No";
    //         RegPickHead.Modify();
    //         SPPBLines.Reset();
    //         SPPBLines.SetRange(SPPBLines."No.", Rec."SPPB No");
    //         if SPPBLines.FindSet() then begin
    //             repeat
    //                 RegPickLine.Reset();
    //                 RegPickLine.SetRange("Activity Type", RegPickHead.Type);
    //                 RegPickLine.SetRange("No.", RegPickHead."No.");
    //                 RegPickLine.setRange("Whse. Document No.", SPPBLines."WS No");
    //                 RegPickLine.setRange("Whse. Document Line No.", SPPBLines."WS Line No");
    //                 RegPickLine.SetRange("Action Type", Enum::"Warehouse Action Type"::Take);
    //                 RegpickLine.CalcSums(Quantity);
    //                 SPPBLines."Quantity Pick" := RegPickLine.Quantity;
    //                 SPPBLines.Modify();
    //                 if RegpickLine.Quantity <> SPPBLines.Quantity then
    //                     fullfilled := false;
    //             until SPPBLines.Next() = 0;
    //         end;
    //     end;
    //     SPPBheader.get(Rec."SPPB No");
    //     SPPBHeader."Already Picked" := true;
    //     SPPBHeader."Fullfilled" := fullfilled;
    //     SPPBHeader.Modify();
    //     WSHeader.Get(SPPBHeader."WS No.");
    //     WSHeader."SPPB No" := Rec."SPPB No";
    //     WSHeader."No Kendaraan" := SPPBHeader."No Kendaraan";
    //     WSHeader."Vehicle Type" := SPPBHeader."Vehicle Type";
    //     WSHeader."Driver" := SPPBHeader."Driver";
    //     WSHeader."Expeditions" := SPPBHeader."Expeditions";
    //     WSHeader.Modify();
    // end;
}