codeunit 50200 "Cal Age"
{
    Permissions = tabledata AgeTable = rmid;

    procedure CopyILE()
    begin
        AgingReport.DeleteAll();
        AgingReport.Reset();
        ILE.Reset();
        ILE.SetRange(Open, true);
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
                        if (FindLotDate."Posting Date" > DMY2Date(31, 12, 2022)) and (StrLen(FindLotDate."Lot No.") > 4) then begin
                            if (EVALUATE(Day, COPYSTR(FindLotDate."Lot No.", 1, 2))) and
                               (EVALUATE(Month, COPYSTR(FindLotDate."Lot No.", 3, 2))) and
                               (EVALUATE(Year, COPYSTR(FindLotDate."Lot No.", 5, 2))) then begin
                                Year := 2000 + Year;
                                if IsValidDate(Day, Month, Year) then begin
                                    AgingReport."Posting Date" := DMY2DATE(Day, Month, Year);
                                end
                                else begin
                                    AgingReport."Posting Date" := FindLotDate."Posting Date";
                                end;
                            end
                            else begin
                                AgingReport."Posting Date" := FindLotDate."Posting Date";
                            end;
                        end
                        else
                            AgingReport."Posting Date" := FindLotDate."Posting Date";
                        AgingReport.age := WorkDate() - AgingReport."Posting Date";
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

    var
        PK: Integer;
        ILE: Record "Item Ledger Entry";
        AgingReport: Record AgeTable;
        FindLotDate: Record "Item Ledger Entry";
        Day: Integer;
        Month: Integer;
        Year: Integer;

    procedure InputForm(var ItemCategory: Code[20]; var EndDate: Date): Boolean
    var
        InputDialog: Page "Input Dialog";
    begin
        InputDialog.SetItemCategory(ItemCategory);
        if InputDialog.RunModal = Action::OK then begin
            ItemCategory := InputDialog.GetItemCategory();
            EndDate := InputDialog.GetEndDate();
            exit(true);
        end;
        exit(false);
    end;

    procedure FilterAndInsertEntries(ItemCategory: Code[20]; EndDate: Date)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        AgeReportTable: Record AgeTable;
        PK: Integer;
        FindLotDate: Record "Item Ledger Entry";
    begin
        Clear(AgeReportTable);
        PK := 0;
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Item Category Code", ItemCategory);
        ItemLedgerEntry.SetRange("Posting Date", 0D, EndDate);
        if ItemLedgerEntry.FindSet() then begin
            AgeReportTable.Reset();
            AgeReportTable.DeleteAll();
            repeat
                AgeReportTable.Reset();
                AgeReportTable.SetRange("Item No.", ItemLedgerEntry."Item No.");
                AgeReportTable.SetRange("Location Code", ItemLedgerEntry."Location Code");
                AgeReportTable.SetRange("Lot No.", ItemLedgerEntry."Lot No.");
                if not AgeReportTable.FindFirst() then begin
                    AgeReportTable.Init();
                    AgeReportTable."Item No." := ItemLedgerEntry."Item No.";
                    AgeReportTable."Location Code" := ItemLedgerEntry."Location Code";
                    AgeReportTable."Lot No." := ItemLedgerEntry."Lot No.";
                    AgeReportTable.Quantity := ItemLedgerEntry.Quantity;
                    AgeReportTable.Description := ItemLedgerEntry.Description;
                    if AgeReportTable."Lot No." <> '' then begin
                        FindLotDate.Reset();
                        FindLotDate.SetRange("Item No.", AgeReportTable."Item No.");
                        FindLotDate.SetRange("Lot No.", AgeReportTable."Lot No.");
                        FindLotDate.FindFirst();
                        AgeReportTable."Posting Date" := FindLotDate."Posting Date";
                        AgeReportTable.Age := WorkDate() - FindLotDate."Posting Date";
                    end
                    else begin
                        AgeReportTable."Posting Date" := 0D;
                        AgeReportTable.Age := 0;
                    end;
                    if ((AgeReportTable.Age < 30) AND (AgeReportTable.Age > 0)) then
                        AgeReportTable."Age < 1 Month" := true
                    else if AgeReportTable.Age < 91 then
                        AgeReportTable."Age 1-3 Months" := true
                    else if AgeReportTable.Age < 181 then
                        AgeReportTable."Age 3-6 Months" := true
                    else if AgeReportTable.Age < 271 then
                        AgeReportTable."Age 6-9 Months" := true
                    else if AgeReportTable.Age > 270 then
                        AgeReportTable."Age >9 Months" := true
                    else begin
                        AgeReportTable."Age < 1 Month" := false;
                        AgeReportTable."Age 1-3 Months" := false;
                        AgeReportTable."Age 3-6 Months" := false;
                        AgeReportTable."Age 6-9 Months" := false;
                        AgeReportTable."Age >9 Months" := false;
                    end;
                    PK += 1;
                    AgeReportTable."Entry No." := PK;
                    AgeReportTable.Insert();
                end else begin
                    AgeReportTable.Quantity := AgeReportTable.Quantity + ItemLedgerEntry.Quantity;
                    AgeReportTable.Modify();
                end;
            until ItemLedgerEntry.Next() = 0;
        end;
        AgeReportTable.Reset();
    end;


    local procedure IsValidDate(Day: Integer; Month: Integer; Year: Integer): Boolean
    var
        DaysInMonth: Integer;
    begin
        case Month of
            1, 3, 5, 7, 8, 10, 12:
                DaysInMonth := 31;
            4, 6, 9, 11:
                DaysInMonth := 30;
            2:
                if ((Year MOD 4 = 0) and ((Year MOD 100 <> 0) or (Year MOD 400 = 0))) then
                    DaysInMonth := 29
                else
                    DaysInMonth := 28;
            else
                exit(false);
        end;
        exit((Day >= 1) and (Day <= DaysInMonth));
    end;

}