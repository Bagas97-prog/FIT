page 50228 "SPPB Card"
{
    Caption = 'Caption';
    PageType = Card;
    // ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "SPPB Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("SPPB No."; Rec."SPPB No.") { ApplicationArea = All; }
                field("WS No."; Rec."WS No.") { ApplicationArea = All; }
                field("Registered Pick No."; Rec."Registered Pick No.") { ApplicationArea = All; }
                field("Location Code"; Rec."Location Code") { ApplicationArea = All; }
                field("Location Name"; Rec."Location Name") { ApplicationArea = All; }
                field("Location Address"; Rec."Location Address") { ApplicationArea = All; }
            }
            part(Lines; "SPPB Lines")
            {
                SubPageLink = "No." = field("SPPB No.");
                ApplicationArea = Warehouse;
            }
        }
    }
}