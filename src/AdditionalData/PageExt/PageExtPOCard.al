pageextension 50209 "Additional data PO Card" extends "Purchase Order"
{

    layout
    {
        addafter(Status)
        {
            field(RemarkIT; Rec.Remark) { Caption = 'Remark'; ApplicationArea = All; }
        }
    }
    actions
    {
        addafter(Post)
        {
            action(ReleaseIT)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Status := Enum::"Purchase Document Status"::Released;
                    Rec.Modify();
                end;
            }
        }
    }
}