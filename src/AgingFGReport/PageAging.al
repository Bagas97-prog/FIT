page 50213 "Stock & Aging FG Report"
{
    Caption = 'Stock & Aging FG Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Stock & Aging FG Report";
    Permissions = tabledata AgeTable = rimd;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                }
                field("Item Category"; Rec."Item Category")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Lot Date';
                    ApplicationArea = All;
                }
                field(Age; Rec.Age)
                {
                    Caption = 'Age in Days';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Age < 1 Month"; Rec."Age < 1 Month")
                {
                    ApplicationArea = All;
                }
                field("Age 1-3 Months"; Rec."Age 1-3 Months")
                {
                    ApplicationArea = All;
                }
                field("Age 3-6 Months"; Rec."Age 3-6 Months")
                {
                    ApplicationArea = All;
                }
                field("Age 6-9 Months"; Rec."Age 6-9 Months")
                {
                    ApplicationArea = All;
                }
                field("Age >9 Months"; Rec."Age >9 Months")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        PK: Integer;
        ILE: Record "Item Ledger Entry";
        AgingReport: Record "Stock & Aging FG Report";
        FindLotDate: Record "Item Ledger Entry";
        Day: Text[2];
        Month: Text[2];
        Year: Text[4];
        ResultDate: Date;
    begin
        AgingReport.DeleteAll();
        AgingReport.Reset();
        ILE.Reset();
        ILE.SetRange(Open, true);
        ILE.SetFilter("Item Category Code", 'FM|PLT');
        PK := 0;
        if ILE.FindSet() then begin
            repeat
                AgingReport.Init();
                PK := PK + 1;
                AgingReport."Entry No." := PK;
                AgingReport."Item No." := ILE."Item No.";
                AgingReport.Description := ILE.Description;
                AgingReport."Location Code" := ILE."Location Code";
                AgingReport."Lot No." := ILE."Lot No.";
                AgingReport."Document Type" := ILE."Document Type";
                AgingReport.Quantity := ILE."Remaining Quantity";
                AgingReport."Posting Date" := 0D;
                if ILE."Lot No." <> '' then begin
                    FindLotDate.Reset();
                    FindLotDate.SetRange("Item No.", ILE."Item No.");
                    FindLotDate.SetRange("Lot No.", ILE."Lot No.");
                    if FindLotDate.FindFirst() then begin
                        Day := CopyStr(ILE."Lot No.", 1, 2);
                        Month := CopyStr(ILE."Lot No.", 3, 2);
                        Year := '20' + CopyStr(ILE."Lot No.", 5, 2);
                        if Evaluate(ResultDate, Day + '/' + Month + '/' + Year) then
                            AgingReport."Posting Date" := ResultDate
                        else
                            AgingReport."Posting Date" := 0D;
                        if ((AgingReport."Posting Date" <> 0D) OR (AgingReport."Posting Date" > WorkDate())) then
                            AgingReport.age := WorkDate() - AgingReport."Posting Date"
                        else
                            AgingReport.Age := 0;
                        if AgingReport.Age < 0 then begin
                            AgingReport.Age := 0;
                            AgingReport."Posting Date" := 0D;
                        end;
                        if AgingReport.Age < 30 then
                            AgingReport."Age < 1 Month" := true
                        else if AgingReport.Age < 91 then
                            AgingReport."Age 1-3 Months" := true
                        else if AgingReport.Age < 181 then
                            AgingReport."Age 3-6 Months" := true
                        else if AgingReport.Age < 271 then
                            AgingReport."Age 6-9 Months" := true
                        else if AgingReport.Age > 270 then
                            AgingReport."Age >9 Months" := true
                        else begin
                            AgingReport."Age < 1 Month" := false;
                            AgingReport."Age 1-3 Months" := false;
                            AgingReport."Age 3-6 Months" := false;
                            AgingReport."Age 6-9 Months" := false;
                            AgingReport."Age >9 Months" := false;
                        end;
                    end;
                end
                else begin
                    AgingReport."Posting Date" := ILE."Posting Date";
                    AgingReport.age := WorkDate() - ILE."Posting Date";
                    if AgingReport.Age < 30 then
                        AgingReport."Age < 1 Month" := true
                    else if AgingReport.Age < 91 then
                        AgingReport."Age 1-3 Months" := true
                    else if AgingReport.Age < 181 then
                        AgingReport."Age 3-6 Months" := true
                    else if AgingReport.Age < 271 then
                        AgingReport."Age 6-9 Months" := true
                    else if AgingReport.Age > 270 then
                        AgingReport."Age >9 Months" := true
                    else begin
                        AgingReport."Age < 1 Month" := false;
                        AgingReport."Age 1-3 Months" := false;
                        AgingReport."Age 3-6 Months" := false;
                        AgingReport."Age 6-9 Months" := false;
                        AgingReport."Age >9 Months" := false;
                    end;
                end;
                AgingReport.Insert();
            until ILE.Next() = 0;
        end;
    end;
}