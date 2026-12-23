// report 50207 "Inval - By Location IT"
// {
//     DefaultLayout = RDLC;
//     RDLCLayout = './reports/Rep.50207.NewInVal.rdlc';
//     ApplicationArea = Basic, Suite;
//     Caption = 'Inventory Valuation - By Location';
//     EnableHyperlinks = true;
//     UsageCategory = ReportsAndAnalysis;
//     DataAccessIntent = ReadOnly;

//     dataset
//     {
//         dataitem(Item; Item)
//         {
//             DataItemTableView = sorting("No.") where(Blocked = const(false));
//             RequestFilterFields = "No.", "Location Filter";
//             column(DescStart; StrSubstNo(Txt005, StartDate)) { }
//             column(DescEnd; StrSubstNo(Txt005, EndDate)) { }
//             column(GroupColumn; GroupColumn) { }
//             column(Item_No_; Item."No.") { }
//             column(Description; Item.Description) { }
//             column(TotalGlobalQty; TotalGlobalQty) { }
//             column(Base_Unit_of_Measure; "Base Unit of Measure") { }
//             dataitem(location; Location)
//             {
//                 //DataItemTableView = sorting(Code) where("Use As In-Transit" = const(false));
//                 column(DimensionName; location.Name) { }
//                 column(StartQty; StartingExpectedQty) { }
//                 column(StartCost; StartingExpectedValue) { }
//                 column(CostIn; CostIn) { }
//                 column(QtyIn; QtyIn) { }
//                 column(CostOut; CostOut) { }
//                 column(QtyOut; QtyOut) { }
//                 column(EndQty; EndQty) { }
//                 column(EndCost; EndCost) { }
//                 column(SkipRow; SkipRow) { }
//                 dataitem(Bin; Bin)
//                 {
//                     DataItemLink = "Location Code" = field(Code);
//                     DataItemTableView = sorting(Code);
//                     column(BinCode; Code) { }
//                     column(EndQtyBin; EndQtyBin) { }
//                     column(StartQtyBin; StartQtyBin) { }
//                     column(InQtyBin; InQtyBin) { }
//                     column(OutQtyBin; OutQtyBin) { }
//                     trigger OnPreDataItem()
//                     begin
//                         if Item.GetFilter("Bin Filter") <> '' then
//                             SetFilter(Code, Item.GetFilter("Bin Filter"));
//                     end;

//                     trigger OnAfterGetRecord()
//                     var
//                         _WhEntry: Record "Warehouse Entry";
//                     begin
//                         _WhEntry.Reset();
//                         _WhEntry.SetRange("Item No.", Item."No.");
//                         _WhEntry.SetRange("Location Code", location.Code);
//                         _WhEntry.SetRange("Bin Code", Bin.Code);
//                         _WhEntry.SetRange("Registering Date", 0D, Calcdate('<-1D>', StartDate));
//                         _WhEntry.CalcSums(Quantity);
//                         StartQtyBin := _WhEntry.Quantity;
//                         _WhEntry.SetRange("Registering Date", StartDate, EndDate);
//                         _WhEntry.SetFilter(Quantity, '>0');
//                         _WhEntry.CalcSums(Quantity);
//                         InQtyBin := _WhEntry.Quantity;
//                         _WhEntry.SetFilter(Quantity, '<0');
//                         _WhEntry.CalcSums(Quantity);
//                         OutQtyBin := _WhEntry.Quantity;
//                         EndQtyBin := StartQtyBin + InQtyBin + OutQtyBin;
//                         if (EndQtyBin <= 0) and (StartQtyBin <= 0) and (InQtyBin <= 0) and (OutQtyBin = 0) Then
//                             CurrReport.Skip();
//                     end;
//                 }
//                 trigger OnPreDataItem()
//                 begin
//                     if Item.GetFilter("Location Filter") <> '' then
//                         SetFilter(Code, Item.GetFilter("Location Filter"));
//                 end;

//                 trigger OnAfterGetRecord()
//                 var
//                     _VE: Record "Value Entry";
//                     _ItemChild: Record item;
//                     _WhEntry: Record "Warehouse Entry";
//                 begin
//                     Clear(EndQtyBin);
//                     Clear(CostIn);
//                     Clear(QtyIn);
//                     Clear(CostOut);
//                     Clear(QtyOut);
//                     Clear(StartingExpectedQty);
//                     Clear(StartingExpectedValue);
//                     Clear(EndQty);
//                     Clear(EndCost);
//                     _Parent.Reset();
//                     _Parent.SetRange("No.", Item."No.");
//                     _Parent.SetRange("Global Dimension 1 Code", location.Code);
//                     if _Parent.FindFirst() then begin
//                         SkipRow := 0;
//                         ClearVar();
//                     end else begin
//                         SkipRow := 1;
//                         _Parent.Init();
//                         _Parent := Item;
//                         _Parent."Global Dimension 1 Code" := location.Code;
//                         if _Parent.Insert() then;
//                         _ItemChild.Reset();
//                         _ItemChild.SetRange("No.", Item."No.");
//                         if _ItemChild.Findset() then
//                             repeat
//                                 _VE.Reset();
//                                 _VE.SetCurrentKey("Item No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
//                                 _VE.SetRange("Item No.", _ItemChild."No.");
//                                 _VE.SetRange("Location Code", location.Code);
//                                 if Item.GetFilter("Global Dimension 1 Filter") <> '' then
//                                     _VE.SetRange("Global Dimension 1 Code", Item.GetFilter("Global Dimension 1 Filter"));
//                                 if Item.GetFilter("Global Dimension 2 Filter") <> '' then
//                                     _VE.SetRange("Global Dimension 2 Code", Item.GetFilter("Global Dimension 2 Filter"));
//                                 _VE.SetRange("Posting Date", StartDate, EndDate);
//                                 if _VE.FindSet() then
//                                     repeat
//                                         if _VE."Global Dimension 2 Code" <> 'OTHER' then begin
//                                             _Parent."Global Dimension 2 Code" := _VE."Global Dimension 2 Code";
//                                             _Parent.Modify();
//                                         end;
//                                         case _VE."Item Ledger Entry Type" of
//                                             "Item Ledger Entry Type"::" ", "Item Ledger Entry Type"::"Assembly Output", "Item Ledger Entry Type"::Output, "Item Ledger Entry Type"::"Positive Adjmt.",
//                                             "Item Ledger Entry Type"::Purchase:
//                                                 begin
//                                                     QtyIn += _VE."Item Ledger Entry Quantity";
//                                                     CostIn += _VE."Cost Amount (Actual)" + _VE."Cost Amount (Expected)";
//                                                 end;
//                                             "Item Ledger Entry Type"::Transfer:
//                                                 if (_VE."Valued Quantity" < 0) and not GetOutboundItemEntry(_VE."Item Ledger Entry No.") then begin
//                                                     QtyOut += _VE."Item Ledger Entry Quantity";
//                                                     CostOut += _VE."Cost Amount (Actual)" + _VE."Cost Amount (Expected)";
//                                                 end else begin
//                                                     QtyIn += _VE."Item Ledger Entry Quantity";
//                                                     CostIn += _VE."Cost Amount (Actual)";
//                                                 end;
//                                             else begin
//                                                 QtyOut += _VE."Item Ledger Entry Quantity";
//                                                 CostOut += _VE."Cost Amount (Actual)" + _VE."Cost Amount (Expected)";
//                                             end;
//                                         end;
//                                     //end;
//                                     until _VE.Next() = 0;
//                                 _VE.Reset();
//                                 _VE.SetCurrentKey("Item No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
//                                 _VE.SetRange("Item No.", _ItemChild."No.");
//                                 _VE.SetRange("Location Code", location.Code);
//                                 if Item.GetFilter("Global Dimension 1 Filter") <> '' then
//                                     _VE.SetRange("Global Dimension 1 Code", Item.GetFilter("Global Dimension 1 Filter"));
//                                 if Item.GetFilter("Global Dimension 2 Filter") <> '' then
//                                     _VE.SetRange("Global Dimension 2 Code", Item.GetFilter("Global Dimension 2 Filter"));
//                                 _VE.SetRange("Posting Date", 0D, Calcdate('<-1D>', StartDate));
//                                 _VE.CalcSums("Item Ledger Entry Quantity", "Cost Amount (Actual)", "Cost Amount (Expected)");
//                                 StartingExpectedQty += _VE."Item Ledger Entry Quantity";
//                                 StartingExpectedValue += _VE."Cost Amount (Actual)" + _VE."Cost Amount (Expected)";
//                             until _ItemChild.Next() = 0;
//                     end;

//                     EndQty := StartingExpectedQty + QtyIn + QtyOut/* - Diff*/;
//                     EndCost := StartingExpectedValue + CostIn + CostOut;
//                     TotalGlobalQty += EndQty;

//                     if (EndQty = 0) then begin
//                         CurrReport.Skip;
//                         SkipRow := 0;
//                         ClearVar();
//                     end else
//                         SkipRow := 1;
//                 end;
//             }
//             trigger OnPreDataItem()
//             begin
//                 SetFilter("Date Filter", '..%1', EndDate);
//             end;

//             trigger OnAfterGetRecord()
//             begin
//                 VE.Reset();
//                 VE.SetCurrentKey("Item No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date");
//                 VE.SetRange("Item No.", Item."No.");
//                 if Item.GetFilter("Global Dimension 1 Filter") <> '' then
//                     VE.SetRange("Global Dimension 1 Code", Item.GetFilter("Global Dimension 1 Filter"));
//                 if Item.GetFilter("Global Dimension 2 Filter") <> '' then
//                     VE.SetRange("Global Dimension 2 Code", Item.GetFilter("Global Dimension 2 Filter"));
//                 if Item.GetFilter("Location Filter") <> '' then
//                     VE.SetRange("Location Code", Item.GetFilter("Location Filter"));
//                 VE.SetRange("Posting Date", 0D, EndDate);
//                 VE.CalcSums("Item Ledger Entry Quantity");
//                 EndQtyBin := VE."Item Ledger Entry Quantity";
//                 if (EndQtyBin = 0) then
//                     CurrReport.Skip();
//                 gItem.Get(Item."No.");
//                 if IUOM.Get(gItem."No.", gItem."Base Unit of Measure") then;
//             end;
//         }
//     }

//     requestpage
//     {
//         SaveValues = true;

//         layout
//         {
//             area(content)
//             {
//                 group(Options)
//                 {
//                     Caption = 'Options';
//                     field(StartingDate; StartDate)
//                     {
//                         ApplicationArea = Basic, Suite;
//                         Caption = 'Starting Date';
//                         ToolTip = 'Specifies the date from which the report or batch job processes information.';
//                     }
//                     field(EndingDate; EndDate)
//                     {
//                         ApplicationArea = Basic, Suite;
//                         Caption = 'Ending Date';
//                         ToolTip = 'Specifies the date to which the report or batch job processes information.';
//                     }
//                 }
//             }
//         }

//         actions
//         {
//         }
//         trigger OnInit()
//         begin
//             if _Parent.IsTemporary then
//                 _Parent.DeleteAll();
//         end;

//         trigger OnOpenPage()
//         begin
//             if (StartDate = 0D) and (EndDate = 0D) then
//                 EndDate := WorkDate;
//             TotalGlobalQty := 0;

//         end;
//     }

//     labels
//     {
//         Inventory_Posting_Group_NameCaption = 'Inventory Posting Group Name';
//     }

//     trigger OnPreReport()
//     begin
//         //if (UserId <> 'ADMINBC') and (UserId <> 'ANGGI') then
//         //Error('You don' + '''' + 't have permission to run this report');
//         if (StartDate = 0D) and (EndDate = 0D) then
//             EndDate := WorkDate;

//         if StartDate in [0D, 00000101D] then
//             StartDateText := ''
//         else
//             StartDateText := Format(StartDate - 1);
//     end;

//     var
//         Txt005: Label 'As of %1';
//         StartDate: Date;
//         EndDate: Date;
//         ShowExpected: Boolean;
//         ItemFilter: Text;
//         StartDateText: Text[10];
//         _Parent: Record Item temporary;
//         StartingInvoicedValue: Decimal;
//         StartingExpectedValue: Decimal;
//         StartingInvoicedQty: Decimal;
//         StartingExpectedQty: Decimal;
//         IncreaseInvoicedValue: Decimal;
//         IncreaseExpectedValue: Decimal;
//         IncreaseInvoicedQty: Decimal;
//         IncreaseExpectedQty: Decimal;
//         DecreaseInvoicedValue: Decimal;
//         DecreaseExpectedValue: Decimal;
//         DecreaseInvoicedQty: Decimal;
//         DecreaseExpectedQty: Decimal;
//         BoM_TextLbl: Label 'Base UoM';
//         Inventory_ValuationCaptionLbl: Label 'Inventory Valuation';
//         CurrReport_PAGENOCaptionLbl: Label 'Page';
//         This_report_includes_entries_that_have_been_posted_with_expected_costs_CaptionLbl: Label 'This report includes entries that have been posted with expected costs.';
//         IncreaseInvoicedQtyCaptionLbl: Label 'Increases (LCY)';
//         DecreaseInvoicedQtyCaptionLbl: Label 'Decreases (LCY)';
//         QuantityCaptionLbl: Label 'Quantity';
//         ValueCaptionLbl: Label 'Value';
//         QuantityCaption_Control31Lbl: Label 'Quantity';
//         QuantityCaption_Control40Lbl: Label 'Quantity';
//         InvCostPostedToGL_Control53CaptionLbl: Label 'Cost Posted to G/L';
//         QuantityCaption_Control58Lbl: Label 'Quantity';
//         TotalCaptionLbl: Label 'Total';
//         Expected_Cost_Included_TotalCaptionLbl: Label 'Expected Cost Included Total';
//         Expected_Cost_TotalCaptionLbl: Label 'Expected Cost Total';
//         Expected_Cost_IncludedCaptionLbl: Label 'Expected Cost Included';
//         InvCostPostedToGL: Decimal;
//         CostPostedToGL: Decimal;
//         ExpCostPostedToGL: Decimal;
//         IsEmptyLine: Boolean;
//         GroupColumn: Integer;
//         gItem: Record Item;
//         TempItem: Record Item temporary;
//         IUOM: Record "Item Unit of Measure";
//         CostOut, QtyOut, CostIn, QtyIn, EndCost, EndQty, StartQtyBin, InQtyBin, OutQtyBin, EndQtyBin, Diff, TotalGlobalQty : Decimal;
//         //LastCost, LastQty, StockLevel: Decimal;
//         VE: Record "Value Entry";
//         SkipRow: Integer;

//     local procedure AssignAmounts(ValueEntry: Record "Value Entry"; var InvoicedValue: Decimal; var InvoicedQty: Decimal; var ExpectedValue: Decimal; var ExpectedQty: Decimal; Sign: Decimal)
//     begin
//         InvoicedValue += ValueEntry."Cost Amount (Actual)" * Sign;
//         InvoicedQty += ValueEntry."Invoiced Quantity" * Sign;
//         ExpectedValue += ValueEntry."Cost Amount (Expected)" * Sign;
//         ExpectedQty += ValueEntry."Item Ledger Entry Quantity" * Sign;
//     end;

//     local procedure GetOutboundItemEntry(ItemLedgerEntryNo: Integer): Boolean
//     var
//         ItemApplnEntry: Record "Item Application Entry";
//         ItemLedgEntry: Record "Item Ledger Entry";
//     begin
//         ItemApplnEntry.SetCurrentKey("Item Ledger Entry No.");
//         ItemApplnEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntryNo);
//         if not ItemApplnEntry.FindFirst() then
//             exit(true);

//         ItemLedgEntry.SetRange("Item No.", Item."No.");
//         ItemLedgEntry.SetFilter("Variant Code", Item.GetFilter("Variant Filter"));
//         ItemLedgEntry.SetFilter("Location Code", Item.GetFilter("Location Filter"));
//         ItemLedgEntry.SetFilter("Global Dimension 1 Code", Item.GetFilter("Global Dimension 1 Filter"));
//         ItemLedgEntry.SetFilter("Global Dimension 2 Code", Item.GetFilter("Global Dimension 2 Filter"));
//         ItemLedgEntry.SetRange("Entry No.", ItemApplnEntry."Outbound Item Entry No.");
//         exit(ItemLedgEntry.IsEmpty());
//     end;

//     procedure SetStartDate(DateValue: Date)
//     begin
//         StartDate := DateValue;
//     end;

//     procedure SetEndDate(DateValue: Date)
//     begin
//         EndDate := DateValue;
//     end;

//     local procedure ClearVar()
//     begin
//         Clear(StartingExpectedQty);
//         Clear(StartingExpectedValue);
//         Clear(CostIn);
//         Clear(QtyIn);
//         Clear(EndQty);
//         Clear(EndCost);
//     end;

//     procedure InitializeRequest(NewStartDate: Date; NewEndDate: Date; NewShowExpected: Boolean)
//     begin
//         StartDate := NewStartDate;
//         EndDate := NewEndDate;
//         ShowExpected := NewShowExpected;
//     end;

//     local procedure GetUrlForReportDrilldown(ItemNumber: Code[20]): Text
//     var
//         ClientTypeManagement: Codeunit "Client Type Management";
//     begin
//         // Generates a URL to the report which sets tab "Item" and field "Field1" on the request page, such as
//         // dynamicsnav://hostname:port/instance/company/runreport?report=5801<&Tenant=tenantId>&filter=gItem.Field1:1100.
//         // TODO
//         // Eventually leverage parameters 5 and 6 of GETURL by adding ",Item,TRUE)" and
//         // use filter gItem.SETFILTER("No.",'=%1',ItemNumber);.
//         exit(GetUrl(ClientTypeManagement.GetCurrentClientType, CompanyName, OBJECTTYPE::Report, REPORT::"Invt. Valuation - Cost Spec.") +
//           StrSubstNo('&filter=gItem.Field1:%1', ItemNumber));
//     end;

//     var
//         Rep: Report "Inventory Valuation";
// }

