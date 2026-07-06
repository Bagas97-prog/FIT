pageextension 50200 "Item List Ext IT" extends "Item List"
{
    layout
    {
        addafter(Blocked)
        {

            field(getProductDimension; getProductDimension())
            {
                Caption = 'CATEGORY PRODUCT';
                ApplicationArea = All;
            }
        }
    }
    local procedure getProductDimension(): Code[20]
    var
        Dimension: Record "Default Dimension";
    begin
        Dimension.Reset();
        Dimension.SetRange("No.", Rec."No.");
        Dimension.SetFilter("Dimension Code", 'CATEGORY PRODUCT');
        if Dimension.FindFirst() then exit(Dimension."Dimension Value Code") else exit('');
    end;
}