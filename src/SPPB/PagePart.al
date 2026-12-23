page 50229 "WS SPPB Part"
{
    Caption = 'WS SPPB Part';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "SPPB Header";
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    layout
    {
        area(Content)
        {

            repeater(General)
            {
                field("SPPB No."; Rec."SPPB No.")
                {
                    ApplicationArea = All;
                    StyleExpr = Styled;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(New)
            {
                ApplicationArea = All;
                Image = CreateInventoryPickup;

                trigger OnAction()
                var
                    SPPB: Record "SPPB Header";
                    NextRunNo: Integer;
                    NoSPPB: Code[50];
                    Location: Record Location;
                    LocationAddress: Record "Location Address";
                    WSHead: Record "Warehouse Shipment Header";
                begin
                    if CheckWSRemaining(GetWSNo) = false then Error('There is no remaining Warehouse Shipment Line to process');
                    SPPB.Reset();
                    SPPB.SetCurrentKey("WS No.", RunNo);
                    SPPB.SetRange("WS No.", GetWSNo);
                    if SPPB.FindLast() then
                        NextRunNo := SPPB.RunNo + 1
                    else
                        NextRunNo := 1;

                    SPPB.Init();
                    SPPB.RunNo := NextRunNo;
                    SPPB."WS No." := GetWSNo;
                    NoSPPB :=
                        'DO/' +
                        CopyStr(GetWSNo, 3) +
                        '-' +
                        // PadStr('', 2 - StrLen(Format(NextRunNo)), '0') +
                        PadStr('', 3 - StrLen(Format(NextRunNo)), '0') +
                        Format(NextRunNo);
                    SPPB."SPPB No." := NoSPPB;
                    SPPB."Already Picked" := false;
                    WSHead.Get(GetWSNo);
                    Location.Get(WSHead."Location Code");
                    SPPB."Location Code" := Location.Code;
                    SPPB."Location Name" := Location.Name;
                    SPPB."Location Address" := '';
                    LocationAddress.Reset();
                    LocationAddress.SetRange("Location Code", Location.Code);
                    if LocationAddress.FindFirst() then SPPB."Location Address" := LocationAddress."Location Address";
                    SPPB.Insert();
                    CheckWSLine(NoSPPB);
                    UpdateData();
                end;
            }
            action(View)
            {
                ApplicationArea = All;
                Image = View;

                trigger OnAction()
                var
                    SPPB: Record "SPPB Header";
                begin
                    if SPPB.Get(Rec."SPPB No.") then Page.Run(Page::"SPPB Card", SPPB);
                end;
            }
            action(Delete)
            {
                ApplicationArea = All;
                Image = Delete;

                trigger OnAction()
                var
                    SPPB: Record "SPPB Header";
                    SPPBLine: Record "SPPB Lines";
                begin
                    if Rec."Already Picked" then Error('This SPPB already picked');
                    SPPBLine.SetRange("No.", Rec."SPPB No.");
                    if SPPB.FindSet() then SPPBLine.DeleteAll();
                    Rec.Delete();
                    Message('Success');
                    UpdateData();
                end;
            }
            action("Print")
            {
                ApplicationArea = Warehouse;
                Caption = '&Print';
                visible = True;
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';
                trigger OnAction()
                var
                    SPPB: Record "SPPB Header";
                begin
                    SPPB.SetRange("SPPB No.", Rec."SPPB No.");
                    SPPB.FindFirst();
                    Report.Run(50202, true, true, SPPB);
                end;
            }
        }
    }
    var
        GetWSNo: Code[20];
        Styled: Text[20];

    procedure SetGetWSNo(NewGetWSNo: Code[30])
    begin
        GetWSNo := NewGetWSNo;
    end;

    procedure CheckWSLine(SPPBNo: Code[30])
    var
        WSLine: Record "Warehouse Shipment Line";
        SPPBHeader: Record "SPPB Header";
        SPPBLine: Record "SPPB Lines";
        Runno: Integer;
        RemainigSPPB: Decimal;
        QtySPPB: Decimal;
        QtyPick: Decimal;
        Selisih: Decimal;
    begin
        WSLine.SetRange("No.", GetWSNo);
        Runno := 0;
        Selisih := 0;
        RemainigSPPB := 0;
        if WSLine.FindSet() then begin
            repeat
                SPPBLine.Reset();
                SPPBLine.SetRange("WS No", GetWSNo);
                SPPBLine.SetRange("WS Line No", WSLine."Line No.");
                SPPBLine.SetRange("Source No.", WSLine."Source No.");
                SPPBLine.SetRange("Source Line No.", WSLine."Source Line No.");
                if SPPBLine.FindSet() then begin
                    repeat
                        SPPBHeader.Get(SPPBLine."No.");
                        if SPPBHeader."Already Picked" = true then
                            if SPPBLine.Quantity <> SPPBLine."Quantity Pick" then Selisih := Selisih + (SPPBLine.Quantity - SPPBLine."Quantity Pick");
                    until SPPBLine.Next() = 0;
                end;
                SPPBLine.CalcSums(Quantity, "Quantity Pick");
                RemainigSPPB := WSLine.Quantity - SPPBLine.Quantity;
                RemainigSPPB := RemainigSPPB + Selisih;
                if RemainigSPPB > 0 then begin
                    SPPBLine.Reset();
                    SPPBLine.Init();
                    SPPBLine."No." := SPPBNo;
                    Runno := Runno + 10000;
                    SPPBLine."Line No." := Runno;
                    SPPBLine."WS No" := GetWSNo;
                    SPPBLine."WS Line No" := WSLine."Line No.";
                    SPPBLine."Item No." := WSLine."Item No.";
                    SPPBLine.Description := WSLine.Description;
                    SPPBLine."Description 2" := WSLine."Description 2";
                    SPPBLine.Quantity := RemainigSPPB;
                    SPPBLine."Unit of Measure Code" := WSLine."Unit of Measure Code";
                    SPPBLine."Source Document" := WSLine."Source Document";
                    SPPBLine."Source No." := WSLine."Source No.";
                    SPPBLine."Source Line No." := WSLine."Source Line No.";
                    SPPBLine.Insert();
                end;
            until WSLine.Next() = 0;
        end;
        Message('Success create new SPPB');
    end;

    procedure CheckWSRemaining(SPPBNo: Code[30]): Boolean
    var
        WSLine: Record "Warehouse Shipment Line";
        SPPBHeader: Record "SPPB Header";
        SPPBLine: Record "SPPB Lines";
        RemainigSPPB: Decimal;
        Selisih: Decimal;
    begin
        WSLine.SetRange("No.", GetWSNo);
        if WSLine.FindSet() then begin
            repeat
                SPPBLine.Reset();
                SPPBLine.SetRange("WS No", GetWSNo);
                SPPBLine.SetRange("WS Line No", WSLine."Line No.");
                SPPBLine.SetRange("Source No.", WSLine."Source No.");
                SPPBLine.SetRange("Source Line No.", WSLine."Source Line No.");
                if SPPBLine.FindSet() then begin
                    repeat
                        SPPBHeader.Get(SPPBLine."No.");
                        if SPPBHeader."Already Picked" = true then
                            if SPPBLine.Quantity <> SPPBLine."Quantity Pick" then Selisih := Selisih + (SPPBLine.Quantity - SPPBLine."Quantity Pick");
                    until SPPBLine.Next() = 0;
                end;
                SPPBLine.CalcSums(Quantity, "Quantity Pick");
                RemainigSPPB := WSLine.Quantity - SPPBLine.Quantity;
                RemainigSPPB := RemainigSPPB + Selisih;
                if RemainigSPPB > 0 then exit(true)
            until WSLine.Next() = 0;
        end;
        exit(false);
    end;

    trigger OnAfterGetRecord()
    begin
        if (Rec."Already Picked") And (Rec."Fullfilled") then begin
            Styled := 'Favorable';
        end
        else if Rec."Already Picked" then begin
            Styled := 'Ambiguous';
        end
        else
            Styled := 'Standard';
    end;

    procedure UpdateData()
    begin
        Rec.SetCurrentKey("WS No.", RunNo);
        Rec.Ascending(true);
        CurrPage.Update(false);
    end;

    trigger OnOpenPage()
    begin
        UpdateData();
    end;
}