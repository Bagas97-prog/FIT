pageextension 50210 "Additional data PO List" extends "Purchase Order List"
{
    layout
    {
        addafter(Status)
        {
            field(Remark; Rec.Remark) { Caption = 'Remark'; ApplicationArea = All; }
        }
    }
}