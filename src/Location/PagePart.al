page 50233 "Location Address Part"
{
    Caption = 'Location Address Part';
    PageType = ListPart;
    UsageCategory = Administration;
    SourceTable = "Location Address";
    AutoSplitKey = true;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    editable = false;
                }
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = All;
                    editable = false;
                }
                field("Location Address"; Rec."Location Address")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}