pageextension 50204 "Additional data WS" extends "Warehouse Shipment"
{
    layout
    {
        modify("No. PO Customer")
        {
            Visible = true;
        }
        modify("External Document No.")
        {
            Editable = false;
        }
        addafter(General)
        {
            group("Additional Data")
            {
                visible = true;
                field("SO No"; Rec."SO No") { ApplicationArea = All; }
                field("Customer Code"; Rec."Customer No.") { ApplicationArea = All; Editable = false; }
                field("Customer Name"; Rec."Customer Name.") { ApplicationArea = All; Editable = false; }
                field("Customer Address"; Rec."Customer Address") { ApplicationArea = All; }
                field("Customer Address 2"; Rec."Customer Address 2") { ApplicationArea = All; }
                field(Contact; Rec.Contact) { visible = false; ApplicationArea = All; }
                field("Phone No"; Rec."Phone No") { visible = false; ApplicationArea = All; }
                field("Estimasi Tanggal Kirim"; Rec."Estimasi Tanggal Kirim") { visible = false; ApplicationArea = All; }
                field("Masa Berlaku"; Rec."Masa Berlaku") { visible = false; ApplicationArea = All; }
                field(Keterangan; Rec.Keterangan) { visible = false; ApplicationArea = All; }
                field("SO Location Code"; Rec."SO Location Code") { visible = false; ApplicationArea = All; }
                field("SO Location Address"; Rec."SO Location Address") { visible = false; ApplicationArea = All; }
                field("SO Location Address 2"; Rec."SO Location Address 2") { visible = false; ApplicationArea = All; }
                field(Expedition; Rec.Expeditions) { visible = false; ApplicationArea = All; }
                field(Driver; Rec.Driver) { visible = false; ApplicationArea = All; }
                field("No Kendaraan"; Rec."No Kendaraan") { visible = false; ApplicationArea = All; }
                field("Jenis Kendaraan"; Rec."Vehicle Type") { visible = false; ApplicationArea = All; }
                field("Container No."; Rec."Container No.") { visible = false; ApplicationArea = All; }
                field("Seal No."; Rec."Seal No.") { visible = false; ApplicationArea = All; }
                field("Memo No."; Rec."Memo No.") { visible = false; ApplicationArea = All; }
                field("BL No."; Rec."BL No.") { visible = false; ApplicationArea = All; }
                field("Lokasi Pengambilan Barang"; Rec."Lokasi Pengambilan Barang")
                {
                    visible = false;
                    ApplicationArea = All;
                    Width = 200;
                    MultiLine = true;
                }
                field("SO BST"; Rec."SO BST")
                {
                    ApplicationArea = All;
                }
            }
        }
        addafter(WhseShptLines)
        {
            part(SPPB; "WS SPPB Part")
            {
                Caption = 'SPPB';
                ApplicationArea = All;
                Editable = false;
                Enabled = false;
                SubPageLink = "WS No." = field("No.");
            }
        }
    }
    actions
    {
        modify("Get Source Documents")
        {
            trigger OnAfterAction()
            var
                Loc: Record Location;
            begin
                WSL.SetRange("No.", rec."No.");
                WSL.FindFirst();
                if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Outbound Transfer" then begin
                    TOH.SetRange("No.", WSL."Source No.");
                    TOH.FindFirst();
                    rec."Customer No." := TOH."Customer NO.";
                    rec."Customer Name." := TOH."Customer Name.";
                    rec."Customer Address" := TOH."Customer Address";
                    rec."Customer Address 2" := TOH."Customer Address 2";
                    rec."No Kendaraan" := TOH."No Kendaraan";
                    rec."Vehicle Type" := TOH."Vehicle Type";
                    rec."Container No." := TOH."Container No.";
                    rec."Seal No." := TOH."Seal No.";
                    rec.Driver := TOH.Driver;
                    rec."Memo No." := TOH."Memo No.";
                    rec."BL No." := TOH."BL No.";
                    rec.Expeditions := TOH.Expeditions;
                end;
                if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Sales Order" then begin
                    SOH.SetRange("No.", WSL."Source No.");
                    SOH.FindFirst();
                    rec."Customer No." := SOH."External Document No.";
                    rec."Customer Name." := SOH."Sell-to Customer Name";
                    rec."Customer Address" := SOH."Ship-to Address";
                    rec."Customer Address 2" := SOH."Ship-to Address 2";
                    rec."No Kendaraan" := SOH."No Kendaraan";
                    rec."Vehicle Type" := SOH."Vehicle Type";
                    rec."Container No." := SOH."Container No.";
                    rec."Seal No." := SOH."Seal No.";
                    rec.Driver := SOH.Driver;
                    rec."Memo No." := SOH."Memo No.";
                    rec."BL No." := SOH."BL No.";
                    rec.Expeditions := SOH.Expeditions;
                    // --------------------------------
                    rec."Phone No" := SOH."Sell-to Phone No.";
                    rec."Estimasi Tanggal Kirim" := SOH."Requested Delivery Date";
                    Rec."Masa Berlaku" := SOH."Due Date";
                    Rec.Keterangan := SOH."Shortcut Dimension 1 Code";
                    Rec."SO Location Code" := SOH."Location Code";
                    if Loc.Get(Rec."SO Location Code") then begin
                        Rec."SO Location Name" := Loc.Name;
                        Rec."SO Location Address" := Loc.Address;
                        Rec."SO Location Address 2" := Loc."Address 2";
                    end else begin
                        Rec."SO Location Name" := '';
                        Rec."SO Location Address" := '';
                        Rec."SO Location Address 2" := '';
                    end;
                end;
                if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Outbound Transfer" then begin
                    WSL.Reset();
                    WSL.SetRange("No.", Rec."No.");
                    if WSL.FindSet then begin
                        repeat
                            TOL.Reset();
                            TOL.SetRange("Document No.", WSL."Source No.");
                            TOL.SetRange("Line No.", WSL."Source Line No.");
                            TOL.FindFirst();
                            WSL."No PO" := TOL."No PO";
                            WSL."No SO" := TOL."No SO";
                            // WSL."No SO Line" := TOL."No SO Line";
                            WSL.Modify();
                        until WSL.Next = 0
                    end;
                end;
            end;
        }
        modify("Create Pick")
        {
            trigger OnAfterAction()
            var
                PICK: Record "Warehouse Activity Header";
                PICKLine: Record "Warehouse Activity Line";
            begin
                PICKLine.SetRange("Activity Type", Enum::"Warehouse Activity Type"::Pick);
                PICKLine.SetRange("Whse. Document Type", Enum::"Warehouse Activity Document Type"::Shipment);
                PICKLine.SetRange("Whse. Document No.", Rec."No.");
                if PICKLine.FindLast() then begin
                    if PICK.Get(PICK.Type::Pick, PICKLine."No.") then begin
                        PICK."Customer No." := rec."Customer No.";
                        PICK."Customer Name." := rec."Customer Name.";
                        PICK."Customer Address" := rec."Customer Address";
                        PICK."Customer Address 2" := rec."Customer Address 2";
                        PICK."No Kendaraan" := rec."No Kendaraan";
                        PICK."Vehicle Type" := rec."Vehicle Type";
                        PICK."Container No." := rec."Container No.";
                        PICK."Seal No." := rec."Seal No.";
                        PICK.Driver := rec.Driver;
                        PICK."Memo No." := rec."Memo No.";
                        PICK."BL No." := rec."BL No.";
                        PICK.Expeditions := rec.Expeditions;
                        PICK."No WS" := Rec."No.";
                        PICK.Modify();
                    end;
                end;
            end;
        }
        modify("P&ost Shipment")
        {
            trigger OnBeforeAction()
            begin
                ClearAll();
                WSL.SetRange("No.", Rec."No.");
                WSL.FindFirst();
                WSLtype := WSL."Source Document";
                WSLno := WSL."Source No.";
                if WSL.FindSet then begin
                    repeat
                        LinePenampung.Add(WSL."Quantity Per Bag");
                    until WSL.Next = 0
                end;
            end;

            trigger OnAfterAction()
            begin
                SubscribePosting();
            end;
            // var
            //     TotalQty: Decimal;
            //     TotalBag: Decimal;
            // begin
            //     PWS.SetRange("Whse. Shipment No.", Rec."No.");
            //     if PWS.FindLast then begin
            //         PWSno := PWS."No.";
            //         PWS."Customer No." := Rec."Customer No.";
            //         PWS."Customer Name." := Rec."Customer Name.";
            //         PWS."Customer Address" := Rec."Customer Address";
            //         PWS."Customer Address 2" := Rec."Customer Address 2";
            //         PWS."No Kendaraan" := Rec."No Kendaraan";
            //         PWS."Vehicle Type" := Rec."Vehicle Type";
            //         PWS."Container No." := Rec."Container No.";
            //         PWS."Seal No." := Rec."Seal No.";
            //         PWS."Driver" := Rec."Driver";
            //         PWS."Memo No." := Rec."Memo No.";
            //         PWS."BL No." := Rec."BL No.";
            //         PWS."Expeditions" := Rec."Expeditions";
            //         PWS."SO BST" := Rec."SO BST";
            //         PWS."SPPB No" := Rec."SPPB No";
            //         PWS.MODIFY;
            //         if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Sales Order" then begin
            //             PSS.SetRange("Order No.", WSLno);
            //             PSS.FindLast();
            //             PWS."Related Posted" := PSS."No.";
            //             PWS.MODIFY;
            //         end;
            //         if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Outbound Transfer" then begin
            //             PTS.SetRange("Transfer Order No.", WSLno);
            //             PTS.FindLast();
            //             PWS."Related Posted" := PTS."No.";
            //             PWS.MODIFY;
            //             // 
            //             PTS."Customer No." := Rec."Customer No.";
            //             PTS."Customer Name." := Rec."Customer Name.";
            //             PTS."Customer Address" := Rec."Customer Address";
            //             PTS."Customer Address 2" := Rec."Customer Address 2";
            //             PTS."No Kendaraan" := Rec."No Kendaraan";
            //             PTS."Vehicle Type" := Rec."Vehicle Type";
            //             PTS."Container No." := Rec."Container No.";
            //             PTS."Seal No." := Rec."Seal No.";
            //             PTS."Driver" := Rec."Driver";
            //             PTS."Memo No." := Rec."Memo No.";
            //             PTS."BL No." := Rec."BL No.";
            //             PTS."Expeditions" := Rec."Expeditions";
            //             PTS."SPPB No" := Rec."SPPB No";
            //             PTS.MODIFY;
            //             TSL.SetRange("Document No.", PTS."No.");
            //             iLoop := 0;
            //             if TSL.FindSet() then begin
            //                 repeat
            //                     iLoop := iLoop + 1;
            //                     TSL."Quantity Bag" := LinePenampung.Get(iLoop);
            //                     TotalBag := LinePenampung.Get(iLoop) + TotalBag;
            //                     TotalQty := TSL.Quantity + TotalQty;
            //                     TOL.Reset();
            //                     TOL.SetRange("Document No.", TSL."Transfer Order No.");
            //                     TOL.SetRange("Line No.", TSL."Trans. Order Line No.");
            //                     TOL.FindFirst();
            //                     TSL."No PO" := TOL."No PO";
            //                     TSL."No SO" := TOL."No SO";
            //                     TSL.Modify();
            //                 until TSL.Next = 0;
            //             end;
            //             PTS."Total Bag" := TotalBag;
            //             PTS."Total Quantity" := TotalQty;
            //             PTS.MODIFY;
            //         end;
            //     end;
            // end;
        }
        modify("Post and &Print")
        {
            trigger OnBeforeAction()
            begin
                ClearAll();
                WSL.SetRange("No.", Rec."No.");
                WSL.FindFirst();
                WSLtype := WSL."Source Document";
                WSLno := WSL."Source No.";
                if WSL.FindSet then begin
                    repeat
                        LinePenampung.Add(WSL."Quantity Per Bag");
                    until WSL.Next = 0
                end;
            end;

            trigger OnAfterAction()
            begin
                SubscribePosting();
            end;
            // var
            //     TotalQty: Decimal;
            //     TotalBag: Decimal;
            // begin
            //     PWS.SetRange("Whse. Shipment No.", Rec."No.");
            //     if PWS.FindLast then begin
            //         PWSno := PWS."No.";
            //         PWS."Customer No." := Rec."Customer No.";
            //         PWS."Customer Name." := Rec."Customer Name.";
            //         PWS."Customer Address" := Rec."Customer Address";
            //         PWS."Customer Address 2" := Rec."Customer Address 2";
            //         PWS."No Kendaraan" := Rec."No Kendaraan";
            //         PWS."Vehicle Type" := Rec."Vehicle Type";
            //         PWS."Container No." := Rec."Container No.";
            //         PWS."Seal No." := Rec."Seal No.";
            //         PWS."Driver" := Rec."Driver";
            //         PWS."Memo No." := Rec."Memo No.";
            //         PWS."BL No." := Rec."BL No.";
            //         PWS."Expeditions" := Rec."Expeditions";
            //         PWS."SO BST" := Rec."SO BST";
            //         PWS."SPPB No" := Rec."SPPB No";
            //         PWS.MODIFY;
            //         if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Sales Order" then begin
            //             PSS.SetRange("Order No.", WSLno);
            //             PSS.FindLast();
            //             PWS."Related Posted" := PSS."No.";
            //             PWS.MODIFY;
            //         end;
            //         if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Outbound Transfer" then begin
            //             PTS.SetRange("Transfer Order No.", WSLno);
            //             PTS.FindLast();
            //             PWS."Related Posted" := PTS."No.";
            //             PWS.MODIFY;
            //             // 
            //             PTS."Customer No." := Rec."Customer No.";
            //             PTS."Customer Name." := Rec."Customer Name.";
            //             PTS."Customer Address" := Rec."Customer Address";
            //             PTS."Customer Address 2" := Rec."Customer Address 2";
            //             PTS."No Kendaraan" := Rec."No Kendaraan";
            //             PTS."Vehicle Type" := Rec."Vehicle Type";
            //             PTS."Container No." := Rec."Container No.";
            //             PTS."Seal No." := Rec."Seal No.";
            //             PTS."Driver" := Rec."Driver";
            //             PTS."Memo No." := Rec."Memo No.";
            //             PTS."BL No." := Rec."BL No.";
            //             PTS."Expeditions" := Rec."Expeditions";
            //             PTS."SPPB No" := Rec."SPPB No";
            //             PTS.MODIFY;
            //             TSL.SetRange("Document No.", PTS."No.");
            //             iLoop := 0;
            //             if TSL.FindSet() then begin
            //                 repeat
            //                     iLoop := iLoop + 1;
            //                     TSL."Quantity Bag" := LinePenampung.Get(iLoop);
            //                     TotalBag := LinePenampung.Get(iLoop) + TotalBag;
            //                     TotalQty := TSL.Quantity + TotalQty;
            //                     TOL.Reset();
            //                     TOL.SetRange("Document No.", TSL."Transfer Order No.");
            //                     TOL.SetRange("Line No.", TSL."Trans. Order Line No.");
            //                     TOL.FindFirst();
            //                     TSL."No PO" := TOL."No PO";
            //                     TSL."No SO" := TOL."No SO";
            //                     TSL.Modify();
            //                 until TSL.Next = 0;
            //             end;
            //             PTS."Total Bag" := TotalBag;
            //             PTS."Total Quantity" := TotalQty;
            //             PTS.MODIFY;
            //         end;
            //     end;
            // end;
        }
        modify("&Print")
        {
            trigger OnBeforeAction()
            var
                WS: Record "Warehouse Shipment Header";
            begin
                WS.SetRange("No.", Rec."No.");
                WS.FindFirst();
                Report.Run(50204, true, true, WS);
            end;
        }
        addafter("&Print")
        {
            action("&Print_HFI")
            {
                ApplicationArea = Warehouse;
                Caption = '&Print HFI';
                visible = false;
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';
                trigger OnAction()
                var
                    WS: Record "Warehouse Shipment Header";
                begin
                    WS.SetRange("No.", Rec."No.");
                    WS.FindFirst();
                    Report.Run(50205, true, true, WS);
                end;
            }
        }
        addafter("&Print_Promoted")
        {
            actionref("&Print_HFI_Promoted"; "&Print_HFI")
            {
                visible = false;
            }
        }
    }
    var
        TOH: Record "Transfer Header";
        TOL: Record "Transfer Line";
        PTS: Record "Transfer Shipment Header";
        TSL: Record "Transfer Shipment Line";
        iLoop: Integer;
        LinePenampung: List of [Decimal];
        // 
        SOH: Record "Sales Header";
        PSS: Record "Sales Shipment Header";
        //  
        WSL: Record "Warehouse Shipment Line";
        WSLtype: Enum "Warehouse Activity Source Document";
        WSLno: Code[20];
        PWS: Record "Posted Whse. Shipment Header";
        PWSno: Code[20];

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.SPPB.Page.SetGetWSNo(Rec."No.");
    end;

    procedure SubscribePosting()
    var
        TotalQty: Decimal;
        TotalBag: Decimal;
        GeneralCodeunitIT: Codeunit "General Codeunit IT";
        SOLine: Record "Sales Line";
    begin
        PWS.SetRange("Whse. Shipment No.", Rec."No.");
        if PWS.FindLast then begin
            PWSno := PWS."No.";
            PWS."Customer No." := Rec."Customer No.";
            PWS."Customer Name." := Rec."Customer Name.";
            PWS."Customer Address" := Rec."Customer Address";
            PWS."Customer Address 2" := Rec."Customer Address 2";
            PWS."No Kendaraan" := Rec."No Kendaraan";
            PWS."Vehicle Type" := Rec."Vehicle Type";
            PWS."Container No." := Rec."Container No.";
            PWS."Seal No." := Rec."Seal No.";
            PWS."Driver" := Rec."Driver";
            PWS."Memo No." := Rec."Memo No.";
            PWS."BL No." := Rec."BL No.";
            PWS."Expeditions" := Rec."Expeditions";
            PWS."SO BST" := Rec."SO BST";
            PWS."SPPB No" := Rec."SPPB No";
            PWS.MODIFY;
            if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Sales Order" then begin
                PSS.SetRange("Order No.", WSLno);
                PSS.FindLast();
                PWS."Related Posted" := PSS."No.";
                PWS.MODIFY;
            end;
            if WSL."Source Document" = Enum::"Warehouse Activity Source Document"::"Outbound Transfer" then begin
                PTS.SetRange("Transfer Order No.", WSLno);
                PTS.FindLast();
                PWS."Related Posted" := PTS."No.";
                PWS.MODIFY;
                // 
                PTS."Customer No." := Rec."Customer No.";
                PTS."Customer Name." := Rec."Customer Name.";
                PTS."Customer Address" := Rec."Customer Address";
                PTS."Customer Address 2" := Rec."Customer Address 2";
                PTS."No Kendaraan" := Rec."No Kendaraan";
                PTS."Vehicle Type" := Rec."Vehicle Type";
                PTS."Container No." := Rec."Container No.";
                PTS."Seal No." := Rec."Seal No.";
                PTS."Driver" := Rec."Driver";
                PTS."Memo No." := Rec."Memo No.";
                PTS."BL No." := Rec."BL No.";
                PTS."Expeditions" := Rec."Expeditions";
                PTS."SPPB No" := Rec."SPPB No";
                PTS.MODIFY;
                TSL.SetRange("Document No.", PTS."No.");
                iLoop := 0;
                if TSL.FindSet() then begin
                    repeat
                        iLoop := iLoop + 1;
                        TSL."Quantity Bag" := LinePenampung.Get(iLoop);
                        TotalBag := LinePenampung.Get(iLoop) + TotalBag;
                        TotalQty := TSL.Quantity + TotalQty;
                        TOL.Reset();
                        TOL.SetRange("Document No.", TSL."Transfer Order No.");
                        TOL.SetRange("Line No.", TSL."Trans. Order Line No.");
                        TOL.FindFirst();
                        TSL."No PO" := TOL."No PO";
                        TSL."No SO" := TOL."No SO";
                        // TSL."No SO Line" := TOL."No SO Line";
                        TSL.Modify();
                    // if SOLine.Get(SOLine."Document Type"::Order, TOL."No SO", TOL."No SO Line") then
                    //     GeneralCodeunitIT.CalculateRemainingGit(SOLine, false, '', 0, 0, 0);
                    until TSL.Next = 0;
                end;
                PTS."Total Bag" := TotalBag;
                PTS."Total Quantity" := TotalQty;
                PTS.MODIFY;
            end;
        end;
    end;
}