page 50210 "Shipment Plan"
{
    Caption = 'Shipment Plan';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Shipment Plan Head";
    CardPageId = "Shipment Plan Card";
    Editable = false;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Plan No."; Rec."Plan No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}