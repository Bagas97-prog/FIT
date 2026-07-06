page 50217 "Request Add Sales Invoice"
{
    Caption = 'Request Add Sales Invoice';
    PageType = StandardDialog;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field("Surat jalan FIT"; SJFIT)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        SJFIT: Text[200];

    procedure GetSJFIT(): Text
    begin
        exit(SJFIT);
    end;
}