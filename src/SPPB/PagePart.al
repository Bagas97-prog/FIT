page 50229 "WS SPPB Part"
{
    Caption = 'WS SPPB Part';
    PageType = ListPart;
    UsageCategory = Administration;
    SourceTable = "SPPB Header";
    // CardPageId = "SPPB Card";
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
                Image = New;

                trigger OnAction()
                var
                    SPPB: Record "SPPB Header";
                    NextRunNo: Integer;
                    NoSPPB: Code[50];
                begin
                    if CheckWSRemaining(GetWSNo) = false then Error('There is no remaining Warehouse Shipment Line to process');
                    SPPB.SetRange("WS No.", GetWSNo);
                    if SPPB.FindLast() then
                        NextRunNo := SPPB.RunNo + 1
                    else
                        NextRunNo := 1;

                    SPPB.Init();
                    SPPB.RunNo := NextRunNo;
                    SPPB."WS No." := GetWSNo;
                    NoSPPB :=
                        'SPPB/' +
                        CopyStr(GetWSNo, 3) +
                        PadStr('', 2 - StrLen(Format(NextRunNo)), '0') +
                        '-' +
                        Format(NextRunNo);
                    SPPB."SPPB No." := NoSPPB;
                    SPPB."Already Picked" := false;
                    SPPB.Insert();
                    CheckWSLine(NoSPPB)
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
                    SPPBLine.SetRange("No.", Rec."SPPB No.");
                    if SPPB.FindSet() then SPPBLine.DeleteAll();
                    Rec.Delete();
                    Message('Success');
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
        SPPBLine: Record "SPPB Lines";
        Runno: Integer;
        RemainigSPPB: Decimal;
    begin
        WSLine.SetRange("No.", GetWSNo);
        Runno := 0;
        RemainigSPPB := 0;
        if WSLine.FindSet() then begin
            repeat
                SPPBLine.Reset();
                SPPBLine.SetRange("WS No", GetWSNo);
                SPPBLine.SetRange("WS Line No", WSLine."Line No.");
                SPPBLine.CalcSums(Quantity);
                RemainigSPPB := WSLine.Quantity - SPPBLine.Quantity;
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
                    SPPBLine.Quantity := RemainigSPPB;
                    SPPBLine.Insert();
                end;
            until WSLine.Next() = 0;
        end;
        Message('Success create new SPPB');

    end;

    procedure CheckWSRemaining(SPPBNo: Code[30]): Boolean
    var
        WSLine: Record "Warehouse Shipment Line";
        SPPBLine: Record "SPPB Lines";
        RemainigSPPB: Decimal;
    begin
        WSLine.SetRange("No.", GetWSNo);
        if WSLine.FindSet() then begin
            repeat
                SPPBLine.Reset();
                SPPBLine.SetRange("WS No", GetWSNo);
                SPPBLine.SetRange("WS Line No", WSLine."Line No.");
                SPPBLine.CalcSums(Quantity);
                RemainigSPPB := WSLine.Quantity - SPPBLine.Quantity;
                if RemainigSPPB > 0 then exit(true)
            until WSLine.Next() = 0;
            exit(false);
        end;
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
}