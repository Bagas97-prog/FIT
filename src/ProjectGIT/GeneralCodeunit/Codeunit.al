codeunit 50206 "General Codeunit IT"
{
    Permissions =
        tabledata "Registered Whse. Activity Hdr." = RM, tabledata "Sales Invoice Line" = RM,
    tabledata "Warehouse Activity Header" = RM, tabledata "Warehouse Activity Line" = RM;

    procedure RegisterPickUpdate(RegWhseNo: Code[50]; SPPBNo: Code[50])
    var
        RegWhseHdr: Record "Registered Whse. Activity Hdr.";
        WSHeader: Record "Warehouse Shipment Header";
        SPPBHeader: Record "SPPB Header";
    begin
        SPPBHeader.Get(SPPBNo);
        WSHeader.Get(SPPBHeader."WS No.");
        RegWhseHdr.Get(RegWhseHdr.Type::Pick, RegWhseNo);
        RegWhseHdr."SPPB No" := SPPBNo;
        RegWhseHdr.Modify(true);
        WSHeader."SPPB No" := SPPBNo;
        WSHeader.Modify(true);
        SPPBHeader."Registered Pick No." := RegWhseNo;
        SPPBHeader.Modify(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesInvLineInsert', '', false, false)]
    local procedure OnAfterSalesInvLineInsert(
        var SalesInvLine: Record "Sales Invoice Line";
        SalesLine: Record "Sales Line")
    begin
        SalesInvLine."Discount Program" := SalesLine."Disc. Lv. 3 Amount";
        SalesInvLine.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnCodeOnBeforeSalesLineCheck', '', false, false)]
    local procedure BlanketSalesOrderToOrder_OnCodeOnBeforeSalesLineCheck(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        if SalesLine."Document Type" = SalesLine."Document Type"::"Blanket Order" then
            IsHandled := true;
    end;


    procedure ValidateSPPB(Rec: Record "Warehouse Activity Header")
    var
        SPPBHeader: Record "SPPB Header";
        SPPBLines: Record "SPPB Lines";
        WSHeader: Record "Warehouse Shipment Header";
        PickLine: Record "Warehouse Activity Line";
        RegPickHead: Record "Registered Whse. Activity Hdr.";
        RegPickLine: Record "Registered Whse. Activity Line";
        Fullfilled: Boolean;
    begin
        fullfilled := true;
        if Rec."SPPB No" = '' then Error('SPPB No cannot be empty!');
        RegPickHead.SetRange(Type, Rec.Type);
        RegPickHead.SetRange("Location Code", Rec."Location Code");
        RegPickHead.SetRange("Whse. Activity No.", Rec."No.");
        if RegPickHead.FindFirst() then begin
            RegPickHead."SPPB No" := Rec."SPPB No";
            RegPickHead.Modify();
            SPPBLines.Reset();
            SPPBLines.SetRange(SPPBLines."No.", Rec."SPPB No");
            if SPPBLines.FindSet() then begin
                repeat
                    RegPickLine.Reset();
                    RegPickLine.SetRange("Activity Type", RegPickHead.Type);
                    RegPickLine.SetRange("No.", RegPickHead."No.");
                    RegPickLine.setRange("Whse. Document No.", SPPBLines."WS No");
                    RegPickLine.setRange("Whse. Document Line No.", SPPBLines."WS Line No");
                    RegPickLine.SetRange("Action Type", Enum::"Warehouse Action Type"::Take);
                    RegpickLine.CalcSums(Quantity);
                    SPPBLines."Quantity Pick" := RegPickLine.Quantity;
                    SPPBLines.Modify();
                    if RegpickLine.Quantity <> SPPBLines.Quantity then
                        fullfilled := false;
                until SPPBLines.Next() = 0;
            end;
        end;
        SPPBheader.get(Rec."SPPB No");
        SPPBHeader."Already Picked" := true;
        SPPBHeader."Fullfilled" := fullfilled;
        SPPBHeader.Modify();
        WSHeader.Get(SPPBHeader."WS No.");
        WSHeader."SPPB No" := Rec."SPPB No";
        WSHeader."No Kendaraan" := SPPBHeader."No Kendaraan";
        WSHeader."Vehicle Type" := SPPBHeader."Vehicle Type";
        WSHeader."Container No." := SPPBHeader."Container No.";
        WSHeader."Seal No." := SPPBHeader."Seal No.";
        WSHeader."Memo No." := SPPBHeader."Memo No.";
        WSHeader."Driver" := SPPBHeader."Driver";
        WSHeader."Expeditions" := SPPBHeader."Expeditions";
        WSHeader."Estimasi Tanggal Kirim" := SPPBHeader."Estimasi Tanggal Kirim";
        WSHeader."Masa Berlaku" := SPPBHeader."Masa Berlaku";
        WSHeader.Keterangan := SPPBHeader.Keterangan;
        WSHeader."BL No." := SPPBHeader."BL No.";
        WSHeader."Lokasi Pengambilan Barang" := SPPBHeader."Lokasi Pengambilan Barang";
        WSHeader."Phone No" := SPPBHeader."Phone No";
        WSHeader.Contact := SPPBHeader.Contact;
        WSHeader.Modify();
    end;


    // procedure CalculateRemainingGit(
    //     SOLine: Record "Sales Line";
    //     IsFromTO: Boolean;
    //     TONo: Code[50];
    //     TOLineNo: Integer;
    //     TOQty: Decimal;
    //     TOQtyShip: Decimal
    // ): Decimal
    // var
    //     TOLine: Record "Transfer Line";
    //     TOLineQuantity: Decimal;
    //     TSLine: Record "Transfer Shipment Line";
    //     TSLineQuantity: Decimal;
    //     CurrentLineFound: Boolean;
    // begin
    //     TOLineQuantity := 0;
    //     TSLineQuantity := 0;
    //     CurrentLineFound := false;

    //     TOLine.Reset();
    //     TOLine.SetRange("No SO", SOLine."Document No.");
    //     TOLine.SetRange("No SO Line", SOLine."Line No.");

    //     if not IsFromTO then begin
    //         TOLine.CalcSums(Quantity, "Quantity Shipped");

    //         TOLineQuantity :=
    //             TOLine.Quantity - TOLine."Quantity Shipped";
    //     end else begin
    //         if TOLine.FindSet() then
    //             repeat
    //                 if (TOLine."Document No." = TONo) and
    //                    (TOLine."Line No." = TOLineNo)
    //                 then begin
    //                     TOLineQuantity += TOQty - TOQtyShip;
    //                     CurrentLineFound := true;
    //                 end else
    //                     TOLineQuantity +=
    //                         TOLine.Quantity - TOLine."Quantity Shipped";
    //             until TOLine.Next() = 0;

    //         if not CurrentLineFound then
    //             TOLineQuantity += TOQty - TOQtyShip;
    //     end;

    //     TSLine.Reset();
    //     TSLine.SetRange("No SO", SOLine."Document No.");
    //     TSLine.SetRange("No SO Line", SOLine."Line No.");

    //     TSLine.CalcSums(Quantity);
    //     TSLineQuantity := TSLine.Quantity;

    //     SOLine."Remaining Quantity GIT" :=
    //         SOLine.Quantity - (TSLineQuantity + TOLineQuantity);

    //     if SOLine."Remaining Quantity GIT" >= 0 then
    //         SOLine.Modify(true);

    //     exit(SOLine."Remaining Quantity GIT");
    // end;

}