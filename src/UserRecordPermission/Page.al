page 50218 "User Record Permission IT"
{
    Caption = 'User Record Permission IT';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "user Record Permission IT";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(User; Rec.User)
                {
                    ApplicationArea = All;
                }
                field("Full name"; Rec."Full name")
                {
                    ApplicationArea = All;
                }
                field("Table Id"; Rec."Table Id")
                {
                    ApplicationArea = All;
                }
                field("Table Name"; Rec."Table Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnInit()
    begin
        if UserId <> 'ADMINBC' then begin
            Error('Hanya Admin IT yang memiliki akses');
        end;
    end;
}