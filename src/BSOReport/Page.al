page 50219 "BSO Report"
{
    Caption = 'BSO Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Sales Line";
    SourceTableView = where("Document Type" = const("Blanket Order"));
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; PostingDate)
                {
                    ApplicationArea = All;
                }
                field("SEGMENTATION Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("DEPARTMENT Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Assigned User ID"; AssignUserID)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("BSO Date"; BSODate)
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Quantity"; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("BSO Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("No SO"; NoSO)
                {
                    ApplicationArea = All;
                }
                field("SO Date"; SODate)
                {
                    ApplicationArea = All;
                }
                field("SO Quantity"; SOQuantity)
                {
                    ApplicationArea = All;
                }
                field("SO Price"; SOPrice)
                {
                    ApplicationArea = All;
                }
                field("No DO"; NoDO)
                {
                    ApplicationArea = All;
                }
                field("No SI"; NoSI)
                {
                    ApplicationArea = All;
                }
                field("Shipment Type"; ShipmentType)
                {
                    ApplicationArea = All;
                }
                field("Shipment Date"; ShipmentDate)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        AssignUserID: Code[50];
        BSODate: Date;
        NoSO: Text[2048];
        SODate: Text[2048];
        SOPrice: Text[2048];
        NoDO: Text[2048];
        NoSI: Text[2048];
        ShipmentType: Text[2048];
        ShipmentDate: Text[2048];
        SOQuantity: Decimal;
        PostingDate: Date;

    trigger OnAfterGetRecord()
    var
        SalesHead: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShptLine: Record "Sales Shipment Line";
        SalesInvLine: Record "Sales Invoice Line";
    begin
        SalesHead.Get(Rec."Document Type", Rec."Document No.");
        AssignUserID := SalesHead."Assigned User ID";
        BSODate := SalesHead."Document Date";
        PostingDate := SalesHead."Posting Date";
        NoSO := '';
        SODate := '';
        SOQuantity := 0;
        SOPrice := '';
        ShipmentType := '';
        SalesLine.Reset();
        SalesLine.SetRange("Blanket Order No.", Rec."Document No.");
        SalesLine.SetRange("Blanket Order Line No.", Rec."Line No.");
        if SalesLine.FindSet() then begin
            repeat
                if StrLen(NoSO) + StrLen(SalesLine."Document No.") + 2 <= MaxStrLen(NoSO) then begin
                    if SalesLine."Document No." <> '' then
                        NoSO += ', ' + SalesLine."Document No.";
                end;
                if StrLen(SOPrice) + StrLen(Format(SalesLine."Unit Price")) + 2 <= MaxStrLen(SOPrice) then begin
                    SOPrice += ', ' + Format(SalesLine."Unit Price");
                end;
                SalesHead.Reset();
                If SalesHead.Get(SalesLine."Document Type", SalesLine."Document No.") then begin
                    if StrLen(ShipmentType) + StrLen(SalesHead."Payment Terms Code") + 2 <= MaxStrLen(ShipmentType) then begin
                        if SalesHead."Payment Terms Code" <> '' then
                            ShipmentType += ', ' + SalesHead."Payment Terms Code";
                    end;
                end;
                SOQuantity += SalesLine.Quantity;
            until SalesLine.Next() = 0;
            if StrLen(NoSO) > 0 then
                NoSO := CopyStr(NoSO, 3);
            if StrLen(SODate) > 0 then
                SODate := CopyStr(SODate, 3);
            if StrLen(SOPrice) > 0 then
                SOPrice := CopyStr(SOPrice, 3);
            if StrLen(ShipmentType) > 0 then
                ShipmentType := CopyStr(ShipmentType, 3);
        end;
        NoDO := '';
        ShipmentDate := '';
        SalesShptLine.Reset();
        SalesShptLine.SetRange("Blanket Order No.", Rec."Document No.");
        SalesShptLine.SetRange("Blanket Order Line No.", Rec."Line No.");
        if SalesShptLine.FindSet() then begin
            repeat
                if StrLen(NoDO) + StrLen(SalesShptLine."Document No.") + 2 <= MaxStrLen(NoDO) then begin
                    if SalesShptLine."Document No." <> '' then
                        NoDO += ', ' + SalesShptLine."Document No.";
                    if Format(SalesShptLine."Shipment Date") <> '' then
                        ShipmentDate += ', ' + Format(SalesShptLine."Shipment Date");
                end;
            until SalesShptLine.Next() = 0;
            if StrLen(NoDO) > 0 then
                NoDO := CopyStr(NoDO, 3);
            if StrLen(ShipmentDate) > 0 then
                ShipmentDate := CopyStr(ShipmentDate, 3);
        end;
        NoSI := '';
        SalesInvLine.Reset();
        SalesInvLine.SetRange("Blanket Order No.", Rec."Document No.");
        SalesInvLine.SetRange("Blanket Order Line No.", Rec."Line No.");
        if SalesInvLine.FindSet() then begin
            repeat
                if StrLen(NoSI) + StrLen(SalesInvLine."Document No.") + 2 <= MaxStrLen(NoSI) then begin
                    if SalesInvLine."Document No." <> '' then
                        NoSI += ', ' + SalesInvLine."Document No.";
                end;
            until SalesInvLine.Next() = 0;
            if StrLen(NoSI) > 0 then
                NoSI := CopyStr(NoSI, 3);
        end;
    end;
}