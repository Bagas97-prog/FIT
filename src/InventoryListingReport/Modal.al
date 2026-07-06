page 50222 "Inventory Listing Dialog"
{
    PageType = StandardDialog;
    Caption = 'Inventory Listing Dialog';

    layout
    {
        area(Content)
        {
            group(General)
            {
                // field(StartDate; StartDate)
                // {
                //     Caption = 'Start Date';
                //     ApplicationArea = All;
                // }
                field(EndDate; EndDate)
                {
                    Caption = 'End Date';
                    ApplicationArea = All;
                }
                field(Item; Item)
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemRec: Record Item;
                        ItemPage: Page "Item List";
                    begin
                        ItemPage.SetTableView(ItemRec);
                        ItemPage.LookupMode(true);
                        if ItemPage.RunModal() = Action::LookupOK then begin
                            ItemPage.GetRecord(ItemRec);
                            Item := ItemRec."No.";
                            Text := ItemRec."No.";
                            exit(true);
                        end;
                        exit(false);
                    end;
                }
                field(ItemCategory; ItemCategory)
                {
                    Caption = 'Item Category';
                    ApplicationArea = All;
                    TableRelation = "Item Category"."Code";
                }
                field(LocationCode; LocationCode)
                {
                    Caption = 'Location';
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationRec: Record Location;
                        LocationPage: Page "Location List";
                    begin
                        LocationPage.SetTableView(LocationRec);
                        LocationPage.LookupMode(true);
                        if LocationPage.RunModal() = Action::LookupOK then begin
                            LocationPage.GetRecord(LocationRec);
                            LocationCode := LocationRec.Code;
                            Text := LocationRec.Code;
                            exit(true);
                        end;
                        exit(false);
                    end;
                }
            }
        }
    }

    var
        StartDate: Date;
        EndDate: Date;
        LocationCode: Text[100];
        Item: Text[100];
        ItemCategory: Text[100];

    procedure GetStartDate(): Date
    begin
        exit(StartDate);
    end;

    procedure GetEndDate(): Date
    begin
        exit(EndDate);
    end;

    procedure GetLocation(): Text[100]
    begin
        exit(LocationCode);
    end;

    procedure GetItem(): Text[100]
    begin
        exit(Item);
    end;

    procedure GetItemCategory(): Text[100]
    begin
        exit(ItemCategory);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = Action::OK then begin
            Message('Successfully generated data with the following filters: %1, %2, %3, %4, %5', StartDate, EndDate, LocationCode, Item, ItemCategory);
        end;

        exit(true);
    end;
}