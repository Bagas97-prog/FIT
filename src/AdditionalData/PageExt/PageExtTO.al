pageextension 50201 "Additional data TO" extends "Transfer Order"
{
    layout
    {
        addafter(General)
        {
            group("Additional Data")
            {
                field("SO No"; Rec."SO No") { ApplicationArea = All; }
                field("Customer Address"; Rec."Customer Address") { ApplicationArea = All; }
                field("Customer Address 2"; Rec."Customer Address 2") { ApplicationArea = All; }
                field("No Kendaraan"; Rec."No Kendaraan") { ApplicationArea = All; }
                field("Container No."; Rec."Container No.") { ApplicationArea = All; }
                field("Seal No."; Rec."Seal No.") { ApplicationArea = All; }
                field(Driver; Rec.Driver) { ApplicationArea = All; }
                field("Memo No."; Rec."Memo No.") { ApplicationArea = All; }
                field("BL No."; Rec."BL No.") { ApplicationArea = All; }
                field(Expedition_No; Rec."Expeditions No") { ApplicationArea = All; }
            }
        }
    }
    actions
    {
        addafter(Post)
        {
            action(BPrint)
            {
                Caption = 'Print';
                ApplicationArea = All;
                Image = Print;
                trigger OnAction()
                var
                    TOH: Record "Transfer Header";
                begin
                    TOH.SetRange("No.", Rec."No.");
                    TOH.FindFirst();
                    Report.Run(50206, true, true, TOH);
                end;
            }
        }
        addafter(Category_Category5)
        {
            actionref(PrintB; BPrint) { }
        }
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
                GeneralCodeunitIT: Codeunit "General Codeunit IT";
                SOLine: Record "Sales Line";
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
                            // TSL."No SO Line" := TOL."No SO Line";
                            TSL.Modify();
                        // if SOLine.Get(SOLine."Document Type"::Order, TSL."No SO", TSL."No SO Line") then
                        //     GeneralCodeunitIT.CalculateRemainingGit(SOLine);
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
}