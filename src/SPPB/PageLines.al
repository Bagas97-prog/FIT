page 50230 "SPPB Lines"
{
    Caption = 'Caption';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "SPPB Lines";
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("WS No"; Rec."WS No")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("WS Line No"; Rec."WS Line No")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Quantity Pick"; Rec."Quantity Pick")
                {
                    ApplicationArea = All;
                    editable = false;
                }
            }
        }
    }
}