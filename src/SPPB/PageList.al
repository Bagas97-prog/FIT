page 50231 "SPPB List"
{
    Caption = 'SPPB List';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "SPPB Header";
    CardPageId = "SPPB Card";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {

            }
        }
    }
}