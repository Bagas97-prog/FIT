// codeunit 50205 "ROP CodeUnit"
// {
//     procedure InputForm(var ItemCategory: Code[20]; var FromDate: Date): Boolean
//     var
//         InputDialog: Page "Reorder Point Report Request";
//     begin
//         InputDialog.SetItemCategory(ItemCategory);
//         if InputDialog.RunModal = Action::OK then begin
//             ItemCategory := InputDialog.GetItemCategory();
//             FromDate := InputDialog.GetFromDate();
//             exit(true);
//         end;
//         exit(false);
//     end;

//     procedure FilterAndInsertEntries(ItemCategory: Code[20]; FromDate: Date)
//     var
//         PK: Integer;
//         Item: Record Item;
//         ROP: Record "Reorder Poit Report";
//         ILE: Record "Item Ledger Entry";
//         GRLine: Record "Purch. Rcpt. Line";
//         SaveDays: Integer;
//         CountUsedTransac: Integer;
//     begin
//         if FromDate = 0D then Error('From Date Harus Di isi');
//         ROP.DeleteAll();
//         PK := 0;
//         Item.Reset();
//         if ItemCategory <> '' then Item.SetRange("Item Category Code", ItemCategory);
//         Item.SetRange(Blocked, false);
//         if Item.FindSet() then begin
//             repeat
//                 GRLine.Reset();
//                 GRLine.SetRange("No.", Item."No.");
//                 if GRLine.FindFirst() then begin
//                     ROP.Init();
//                     PK += 1;
//                     ROP.PK := PK;
//                     ROP."Item No" := Item."No.";
//                     ROP.Description := Item.Description;
//                     ILE.Reset();
//                     ILE.SetRange("Item No.", Item."No.");
//                     ILE.SetRange(Open, true);
//                     if ILE.FindSet() then begin
//                         repeat
//                             ROP."Stock Now" := ROP."Stock Now" + ILE."Remaining Quantity";
//                         until ILE.Next() = 0;
//                     end;
//                     ILE.Reset();
//                     ILE.SetRange("Item No.", Item."No.");
//                     ILE.SetFilter("Entry Type", 'Sale|Consumption|Negative Adjmt.|Assembly Consumption');
//                     ILE.SetRange("Posting Date", FromDate, WorkDate);
//                     ROP."Used Quantity" := 0;
//                     CountUsedTransac := 0;
//                     if ILE.FindSet() then begin
//                         repeat
//                             CountUsedTransac += 1;
//                             ROP."Used Quantity" += Abs(ILE.Quantity);
//                         until ILE.Next() = 0;
//                     end;
//                     ROP."Purchase Lead Time Average" := 0;
//                     GRLine.Reset();
//                     GRLine.SetRange("No.", Item."No.");
//                     GRLine.SetFilter("Order Date", '<> %1', 0D);
//                     GRLine.SetFilter("Posting Date", '<> %1', 0D);
//                     GRLine.SetFilter(Quantity, '>0');
//                     GRLine.SetRange("Posting Date", FromDate, WorkDate);
//                     if GRLine.FindSet() then begin
//                         repeat
//                             if (GRLine."Posting Date" - GRLine."Order Date") > 0 then begin
//                                 if (GRLine."Posting Date" - GRLine."Order Date") > ROP."Purchase Lead Time Average" then ROP."Purchase Lead Time Average" := Round(GRLine."Posting Date" - GRLine."Order Date") + 1;
//                             end;
//                         until GRLine.Next() = 0;
//                     end;
//                     if ROP."Used Quantity" <> 0 then
//                         ROP."Average Daily Used" := ROUND(ROP."Used Quantity" / CountUsedTransac, 1, '>')
//                     else
//                         ROP."Average Daily Used" := 0;
//                     ROP."Min Stock" := ROP."Purchase Lead Time Average" * ROP."Average Daily Used";
//                     ROP."Reorder Point" := ROP."Min Stock" * 2;
//                     ROP."Max Stock" := ROP."Reorder Point" * 2;
//                     if ROP."Stock Now" < ROP."Reorder Point" then
//                         ROP."Recommend qty to Purchase" := ROP."Max Stock" - (ROP."Stock Now")
//                     else
//                         ROP."Recommend qty to Purchase" := 0;
//                     // ROP."Recommend qty to Purchase" := ROUND(((ROP."Purchase Lead Time Average" * ROP."Average Daily Used") + ROP."Reorder Point") - ROP."Stock Now", 1, '>');
//                     ROP."Recommend time to purchase" := WorkDate();
//                     if ROP."Recommend qty to Purchase" <= 0 then begin
//                         if ROP."Average Daily Used" > 0 then
//                             SaveDays := Round((Abs(ROP."Recommend qty to Purchase") - ROP."Min Stock") / ROP."Average Daily Used", 1, '<')
//                         else
//                             SaveDays := 365;
//                         ROP."Recommend time to purchase" := WorkDate() + SaveDays;
//                         ROP."Recommend qty to Purchase" := 0;
//                     end;
//                     ROP."Use for PR" := false;
//                     ROP.Insert();
//                 end;
//             until Item.Next() = 0;
//         end;
//     end;


// }