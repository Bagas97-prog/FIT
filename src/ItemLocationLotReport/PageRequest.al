page 50214 "Input Dialog"
{
    PageType = Card;
    ApplicationArea = All;
    Caption = 'Input Filter';

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("Item No."; ItemCategories)
                {
                    ApplicationArea = All;
                    Caption = 'Item Category';
                    TableRelation = "Item Category";
                }
                field("End Date"; EndDate)
                {
                    ApplicationArea = All;
                    Caption = 'End Date';
                }
            }
        }
    }

    var
        ItemCategories: Code[20];
        ItemCategory: Record "Item Category";
        EndDate: Date;

    procedure SetItemCategory(var ItemCategoriesParam: Code[20])
    begin
        ItemCategories := ItemCategoriesParam;
    end;

    procedure GetItemCategory(): Code[20]
    begin
        exit(ItemCategories);
    end;

    procedure GetEndDate(): Date
    begin
        exit(EndDate);
    end;
}
