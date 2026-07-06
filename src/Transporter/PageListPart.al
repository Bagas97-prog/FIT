page 50204 "Transporter List"
{
    Caption = 'Shipment Status';
    PageType = ListPart;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Transporter Status Line";
    AutoSplitKey = true;
    MultipleNewLines = true;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No"; Rec."Document No")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Line No"; Rec."Line No")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Status Line No"; Rec."Status Line No")
                {
                    Visible = false;
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Status Date"; Rec."Status Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}