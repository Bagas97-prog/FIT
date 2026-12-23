page 50230 "SPPB Lines"
{
    Caption = 'Caption';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "SPPB Lines";
    InsertAllowed = false;
    deleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("WS No"; Rec."WS No")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("WS Line No"; Rec."WS Line No")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        if not CheckWSRemaining(Rec."WS No", Rec."WS Line No", Rec."Source No.", Rec."Source Line No.") then
                            Error('Remaining Quantity tidak mencukupi.');
                    end;
                }
                field("Quantity Pick"; Rec."Quantity Pick")
                {
                    ApplicationArea = All;
                    editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Source Document"; Rec."Source Document")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(Delete)
            {
                ApplicationArea = All;
                Caption = 'Delete';
                Image = Delete;
                visible = AllowDelete;
                trigger OnAction()
                begin
                    Rec.Delete();
                    CurrPage.Update();
                end;
            }
        }
    }
    var
        AllowDelete: Boolean;

    trigger OnAfterGetCurrRecord()
    var
        SPPBHeader: Record "SPPB Header";
    begin
        SPPBHeader.Get(Rec."No.");
        if SPPBHeader."Already Picked" = true then
            AllowDelete := false
        else
            AllowDelete := true;
        // SPPBHeader.Get(Rec."No.");
        // if (SPPBHeader."Already Picked" = true) AND (Rec."Quantity Pick" = 0) then
        //     AllowDelete := true
        // else
        //     AllowDelete := false;
    end;

    local procedure CheckWSRemaining(WSNo: Code[30]; WSLineNo: Integer; WSSourceNo: Code[30]; WSSourceLineNo: Integer): Boolean
    var
        WSLine: Record "Warehouse Shipment Line";
        SPPBLine: Record "SPPB Lines";
        RemainingSPPB: Decimal;
        Selisih: Decimal;
    begin
        if not WSLine.Get(WSNo, WSLineNo) then
            exit(false);
        SPPBLine.Reset();
        SPPBLine.SetRange("WS No", WSNo);
        SPPBLine.SetRange("WS Line No", WSLineNo);
        // --------------
        SPPBLine.SetRange("Source No.", WSSourceNo);
        SPPBLine.SetRange("Source Line No.", WSSourceLineNo);
        // --------------
        Selisih := 0;
        if SPPBLine.FindSet() then
            repeat
                if (SPPBLine."Quantity Pick" > 0) and (SPPBLine.Quantity <> SPPBLine."Quantity Pick") then
                    Selisih += SPPBLine.Quantity - SPPBLine."Quantity Pick";
            until SPPBLine.Next() = 0;
        SPPBLine.Reset();
        SPPBLine.SetRange("WS No", WSNo);
        SPPBLine.SetRange("WS Line No", WSLineNo);
        // --------------
        SPPBLine.SetRange("Source No.", WSSourceNo);
        SPPBLine.SetRange("Source Line No.", WSSourceLineNo);
        // --------------
        SPPBLine.CalcSums(Quantity);
        RemainingSPPB := (WSLine.Quantity - SPPBLine.Quantity) + Selisih;
        exit(RemainingSPPB >= 0);
    end;
}