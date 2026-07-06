page 50221 "Inventory Listing Report"
{
    Caption = 'Inventory Listing Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Inventory Listing Report";
    InsertAllowed = false;
    ModifyAllowed = false;
    deleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(SKU; Rec.SKU)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Location; Rec.Location)
                {
                    ApplicationArea = All;
                }
                field(Qty; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Caption = 'Quantity';
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                }
                field(Listing; Rec.Listing)
                {
                    ApplicationArea = All;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ApplicationArea = All;
                }
                field("Expected Price"; Rec."Expected Price")
                {
                    ApplicationArea = All;
                }
                field("Expected Listing"; Rec."Expected Listing")
                {
                    Caption = 'Expected Listing';
                    ApplicationArea = All;
                }
                field(Doc; Rec.Doc)
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(FilterInventory)
            {
                Caption = 'Generate New Data';
                ApplicationArea = All;
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    FilterDialog: Page "Inventory Listing Dialog";
                    ItemList: Record Item;
                    LocationRec: Record Location;
                    inventorylistingreport: Record "Inventory Listing Report";
                    PK: Integer;
                    StartDate: Date;
                    EndDate: Date;
                    Item: Text[100];
                    ItemCategory: Text[100];
                    Location: Text[100];
                    ValEnt: Record "Value Entry";
                    Qty: Decimal;
                    ExpectedQty: Decimal;
                    Listing: Decimal;
                    ExpectedListing: Decimal;
                    Price: Decimal;
                    ExpectedPrice: Decimal;
                    DocumentNo: Text[2048];
                begin
                    if FilterDialog.RunModal() <> Action::OK then
                        exit;
                    StartDate := FilterDialog.GetStartDate();
                    EndDate := FilterDialog.GetEndDate();
                    Location := FilterDialog.GetLocation();
                    Item := FilterDialog.GetItem();
                    ItemCategory := FilterDialog.GetItemCategory();
                    if EndDate = 0D then
                        EndDate := WorkDate();
                    inventorylistingreport.DeleteAll(true);
                    PK := 0;
                    ItemList.Reset();
                    ItemList.SetRange(Blocked, false);
                    if Item <> '' then
                        ItemList.SetFilter("No.", Item);
                    if ItemList.FindSet() then begin
                        repeat
                            ValEnt.Reset();
                            ValEnt.SetRange("Posting Date", StartDate, EndDate);
                            ValEnt.SetRange("Item No.", ItemList."No.");
                            ValEnt.CalcSums("Cost Amount (Actual)");
                            Listing := ValEnt."Cost Amount (Actual)";
                            ValEnt.CalcSums("Invoiced Quantity");
                            Qty := ValEnt."Invoiced Quantity";
                            if (Listing <> 0) AND (Qty <> 0) then
                                Price := Listing / Qty
                            else
                                Price := 0;
                            ValEnt.CalcSums("Cost Amount (Expected)");
                            ExpectedListing := Listing + ValEnt."Cost Amount (Expected)";
                            ValEnt.CalcSums("Item Ledger Entry Quantity");
                            ExpectedQty := ValEnt."Item Ledger Entry Quantity";
                            if (ExpectedListing <> 0) AND (ExpectedQty <> 0) then
                                ExpectedPrice := ExpectedListing / ExpectedQty
                            else
                                ExpectedPrice := 0;
                            Qty := 0;
                            ExpectedQty := 0;
                            Listing := 0;
                            ExpectedListing := 0;
                            LocationRec.Reset();
                            if Location <> '' then
                                LocationRec.SetFilter(Code, Location);
                            if LocationRec.FindSet() then begin
                                repeat
                                    ValEnt.Reset();
                                    ValEnt.SetRange("Posting Date", StartDate, EndDate);
                                    ValEnt.SetRange("Item No.", ItemList."No.");
                                    ValEnt.SetRange("Location Code", LocationRec.Code);
                                    ValEnt.CalcSums("Invoiced Quantity");
                                    Qty := ValEnt."Invoiced Quantity";
                                    ValEnt.CalcSums("Item Ledger Entry Quantity");
                                    ExpectedQty := ValEnt."Item Ledger Entry Quantity";
                                    Listing := Price * Qty;
                                    ExpectedListing := ExpectedPrice * ExpectedQty;
                                    ValEnt.SetRange("Document Type", ValEnt."Document Type"::"Purchase Invoice");
                                    DocumentNo := '';
                                    if ValEnt.FindLast() then
                                        DocumentNo := ValEnt."Document No.";
                                    if Qty > 0 then begin
                                        PK += 1;
                                        inventorylistingreport.Init();
                                        inventorylistingreport."Entry No." := PK;
                                        inventorylistingreport.Validate(SKU, ItemList."No.");
                                        inventorylistingreport.Location := LocationRec.Code;
                                        inventorylistingreport."Start Date" := StartDate;
                                        inventorylistingreport."End Date" := EndDate;
                                        inventorylistingreport.Quantity := Qty;
                                        inventorylistingreport."Expected Quantity" := ExpectedQty;
                                        inventorylistingreport.Listing := Listing;
                                        inventorylistingreport."Expected Listing" := ExpectedListing;
                                        inventorylistingreport.Price := Price;
                                        inventorylistingreport."Expected Price" := ExpectedPrice;
                                        inventorylistingreport.Doc := DocumentNo;
                                        inventorylistingreport.Insert();
                                    end;
                                until LocationRec.Next() = 0;
                            end;
                        until ItemList.Next() = 0;
                    end;
                end;
            }
        }
    }
}