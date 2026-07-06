page 50225 "Mapping Discounts"
{
    Caption = 'Mapping Discounts';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Mapping Discount";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Customer No"; Rec."Customer No")
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Item No"; Rec."Item No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                }
                field("Discount Lv.3"; Rec."Discount Lv.3")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}