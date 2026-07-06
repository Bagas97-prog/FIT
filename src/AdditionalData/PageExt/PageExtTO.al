pageextension 50201 "Additional data TO" extends "Transfer Order"
{
    layout
    {
        addafter(General)
        {
            group("Additional Data")
            {
                field("SO No"; Rec."SO No") { ApplicationArea = All; }
                // field("Customer Code"; Rec."Customer No.") { ApplicationArea = All; }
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
                field(Expedition_No; Rec."Expeditions No") { ApplicationArea = All; }
                // field(Expedition; Rec.Expeditions) { Editable = false; ApplicationArea = All; }
            }
        }
    }
    actions
    {
        modify(Post)
        {
            trigger OnBeforeAction()
            begin
                ClearAll();
                TOL.SetRange("Document No.", rec."No.");
                TOL.SetRange("Derived From Line No.", 0);
                if TOL.FindSet then begin
                    repeat
                        LinePenampung.Add(TOL."Quantity Per Bag");
                    until TOL.Next = 0
                end;
            end;

            trigger OnAfterAction()
            var
                iLoop: Integer;
                TotalQty: Decimal;
                TotalBag: Decimal;
            begin
                TS.SetRange("Transfer Order No.", Rec."No.");
                IF TS.FindLast THEN BEGIN
                    TS."Customer No." := Rec."Customer No.";
                    TS."Customer Name." := Rec."Customer Name.";
                    TS."Customer Address" := Rec."Customer Address";
                    TS."Customer Address 2" := Rec."Customer Address 2";
                    TS."No Kendaraan" := Rec."No Kendaraan";
                    TS."Vehicle Type" := Rec."Vehicle Type";
                    TS."Container No." := Rec."Container No.";
                    TS."Seal No." := Rec."Seal No.";
                    TS."Driver" := Rec."Driver";
                    TS."Memo No." := Rec."Memo No.";
                    TS."BL No." := Rec."BL No.";
                    TS."Expeditions" := Rec."Expeditions";
                    TS.MODIFY;
                    TSL.SetRange("Document No.", TS."No.");
                    iLoop := 0;
                    if TSL.FindSet() then begin
                        repeat
                            iLoop := iLoop + 1;
                            TSL."Quantity Bag" := LinePenampung.Get(iLoop);
                            TotalBag := LinePenampung.Get(iLoop) + TotalBag;
                            TotalQty := TSL.Quantity + TotalQty;
                            TOL.Reset();
                            TOL.SetRange("Document No.", rec."No.");
                            TOL.SetRange("Line No.", TSL."Trans. Order Line No.");
                            TOL.FindFirst();
                            TSL."No PO" := TOL."No PO";
                            TSL."No SO" := TOL."No SO";
                            TSL.Modify();
                        until TSL.Next = 0;
                    end;
                    TS."Total Bag" := TotalBag;
                    TS."Total Quantity" := TotalQty;
                    TS.MODIFY;
                END;
            end;
        }
        modify("Create Whse. S&hipment")
        {
            trigger OnAfterAction()
            begin
                WSL.SetRange("Source No.", Rec."No.");
                WSL.FindLast();
                WS.SetRange("No.", WSL."No.");
                WS.FindLast();
                WS."Customer No." := Rec."Customer No.";
                WS."Customer Name." := Rec."Customer Name.";
                WS."Customer Address" := Rec."Customer Address";
                WS."Customer Address 2" := Rec."Customer Address 2";
                WS."No Kendaraan" := Rec."No Kendaraan";
                WS."Vehicle Type" := Rec."Vehicle Type";
                WS."Container No." := Rec."Container No.";
                WS."Seal No." := Rec."Seal No.";
                WS."Driver" := Rec."Driver";
                WS."Memo No." := Rec."Memo No.";
                WS."BL No." := Rec."BL No.";
                WS."Expeditions" := Rec."Expeditions";
                WS.MODIFY;
            end;
        }
        modify(Category_Category8) { Visible = false; }
        modify("&Print") { Visible = false; }
        modify(PostAndPrint) { Visible = false; }
    }
    var
        TS: Record "Transfer Shipment Header";
        TSL: Record "Transfer Shipment Line";
        DT: Record "Direct Trans. Header";
        DTL: Record "Direct Trans. Line";
        IUOM: Record "Item Unit of Measure";
        TOL: Record "Transfer Line";
        // TTOL: Record "Temporary TO Line";
        id: Integer;
        WSL: Record "Warehouse Shipment Line";
        WS: Record "Warehouse Shipment Header";
        // Disini
        LinePenampung: List of [Decimal];
        i: Decimal;

    // local procedure PostTS()
    // var
    //     iLoop: Integer;
    //     TotalQty: Decimal;
    //     TotalBag: Decimal;
    // begin
    //     TS.SetRange("Transfer Order No.", Rec."No.");
    //     IF TS.FindLast THEN BEGIN
    //         TS."Customer No." := Rec."Customer No.";
    //         TS."Customer Name." := Rec."Customer Name.";
    //         TS."Customer Address" := Rec."Customer Address";
    //         TS."Customer Address 2" := Rec."Customer Address 2";
    //         TS."No Kendaraan" := Rec."No Kendaraan";
    //         TS."Vehicle Type" := Rec."Vehicle Type";
    //         TS."Container No." := Rec."Container No.";
    //         TS."Seal No." := Rec."Seal No.";
    //         TS."Driver" := Rec."Driver";
    //         TS."Memo No." := Rec."Memo No.";
    //         TS."BL No." := Rec."BL No.";
    //         TS."Expeditions" := Rec."Expeditions";
    //         TS.MODIFY;
    //         TSL.SetRange("Document No.", TS."No.");
    //         iLoop := 0;
    //         if TSL.FindSet() then begin
    //             repeat
    //                 iLoop := iLoop + 1;
    //                 TSL."Quantity Bag" := LinePenampung.Get(iLoop);
    //                 TotalBag := LinePenampung.Get(iLoop) + TotalBag;
    //                 TotalQty := TSL.Quantity + TotalQty;
    //                 TOL.Reset();
    //                 TOL.SetRange("Document No.", rec."No.");
    //                 TOL.SetRange("Line No.", TSL."Trans. Order Line No.");
    //                 TOL.FindFirst();
    //                 TSL."No PO" := TOL."No PO";
    //                 TSL."No SO" := TOL."No SO";
    //                 TSL.Modify();
    //             until TSL.Next = 0;
    //         end;
    //         TS."Total Bag" := TotalBag;
    //         TS."Total Quantity" := TotalQty;
    //         TS.MODIFY;
    //     END;
    // end;

    // local procedure PostDT()
    // var
    //     iLoop: Integer;
    //     TotalQty: Decimal;
    //     TotalBag: Decimal;
    // begin
    //     DT.SetRange("Transfer Order No.", Rec."No.");
    //     IF DT.FindLast THEN BEGIN
    //         DT."Customer No." := Rec."Customer No.";
    //         DT."Customer Name." := Rec."Customer Name.";
    //         DT."Customer Address" := Rec."Customer Address";
    //         DT."Customer Address 2" := Rec."Customer Address 2";
    //         DT."No Kendaraan" := Rec."No Kendaraan";
    //         DT."Vehicle Type" := Rec."Vehicle Type";
    //         DT."Container No." := Rec."Container No.";
    //         DT."Seal No." := Rec."Seal No.";
    //         DT."Driver" := Rec."Driver";
    //         DT."Memo No." := Rec."Memo No.";
    //         DT."BL No." := Rec."BL No.";
    //         DT."Expeditions" := Rec."Expeditions";
    //         DT.MODIFY;
    //         DTL.SetRange("Document No.", DT."No.");
    //         iLoop := 0;
    //         if DTL.FindSet() then begin
    //             repeat
    //                 iLoop := iLoop + 1;
    //                 DTL."Quantity Bag" := LinePenampung.Get(iLoop);
    //                 TotalBag := LinePenampung.Get(iLoop) + TotalBag;
    //                 TotalQty := DTL.Quantity + TotalQty;
    //                 TOL.Reset();
    //                 TOL.SetRange("Document No.", rec."No.");
    //                 TOL.SetRange("Line No.", DTL."Trans. Order Line No.");
    //                 TOL.FindFirst();
    //                 DTL."No PO" := TOL."No PO";
    //                 DTL."No SO" := TOL."No SO";
    //                 DTL.Modify();
    //             until DTL.Next = 0;
    //         end;
    //         DT."Total Bag" := TotalBag;
    //         DT."Total Quantity" := TotalQty;
    //         DT.MODIFY;
    //     END;
    // end;
}